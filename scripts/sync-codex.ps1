[CmdletBinding()]
param(
    [string]$HandbookRoot = "",
    [string]$CodexHome = (Join-Path $HOME ".codex"),
    [string[]]$Skill,
    [string[]]$Project,
    [switch]$Global,
    [switch]$Apply
)

if (-not $HandbookRoot) {
    $HandbookRoot = Split-Path -Parent $PSScriptRoot
}

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# Build and validate the whole plan before the first backup or write.
$plan = [ordered]@{}
function Assert-NoLink([string]$Path) {
    if ((Get-Item -Force -LiteralPath $Path).Attributes -band [IO.FileAttributes]::ReparsePoint) {
        throw "Refusing to synchronize through a link: $Path"
    }
}

function Get-Children([string]$Path) {
    if (Test-Path -LiteralPath $Path) {
        Assert-NoLink $Path
        Get-ChildItem -LiteralPath $Path -Force
    }
}

function Test-Tree([string]$Path, [string]$MirrorSource) {
    foreach ($child in (Get-Children $Path)) {
        Assert-NoLink $child.FullName
        $match = ''
        if ($MirrorSource) {
            $match = Join-Path $MirrorSource $child.Name
            if (-not (Test-Path -LiteralPath $match)) {
                Write-Host "DELETE $($child.FullName)"
                $match = ''
            }
        }
        if ($child.PSIsContainer) { Test-Tree $child.FullName $match }
    }
}

function Add-Change([string]$Target, [string]$Source, [switch]$Directory) {
    if ((Split-Path -Leaf $Target).StartsWith('.')) { throw "Reserved destination: $Target" }
    if ($plan.Contains($Target)) {
        throw "Multiple sources for managed destination: $Target"
    }
    $parent = Split-Path -Parent $Target
    if (Test-Path -LiteralPath $parent) { Assert-NoLink $parent }
    if ($Source) {
        Assert-NoLink $Source
        if ($Directory) { Test-Tree $Source }
    }
    if (Test-Path -LiteralPath $Target) {
        Assert-NoLink $Target
        if (Test-Path -LiteralPath $Target -PathType Container) {
            if (-not $Directory) { throw "Expected a file at $Target" }
            Test-Tree $Target $Source
        }
    } elseif (-not $Source) { return }

    $action = if (-not $Source) { 'DELETE' } elseif ($Directory) { 'DIR' } else { 'FILE' }
    Write-Host "$action $Target"
    $plan[$Target] = [pscustomobject]@{ Source = $Source; Directory = $Directory.IsPresent }
}

function Add-Instructions([string]$Source, [string]$Destination) {
    foreach ($name in @('AGENTS.md', 'AGENTS.override.md')) {
        $target = Join-Path $Destination $name
        $file = Join-Path (Split-Path -Parent $Source) $name
        if (Test-Path -LiteralPath $file) {
            Assert-RequiredSource $file Leaf
            Add-Change $target $file
        } else {
            Add-Change $target
        }
    }
}

function Assert-RequiredSource {
    param([string]$Path, [ValidateSet('Leaf', 'Container')][string]$PathType)

    if (-not (Test-Path -LiteralPath $Path -PathType $PathType)) {
        throw "Required $PathType source is missing or has the wrong type: $Path"
    }
}

$HandbookRoot = [System.IO.Path]::GetFullPath($HandbookRoot)
$CodexHome = [System.IO.Path]::GetFullPath($CodexHome)
function Test-Within([string]$Path, [string]$Root) {
    return ($Path.TrimEnd('\') + '\').StartsWith(
        $Root.TrimEnd('\') + '\', [StringComparison]::OrdinalIgnoreCase)
}
if ((Test-Within $CodexHome $HandbookRoot) -or (Test-Within $HandbookRoot $CodexHome) -or
    $CodexHome -eq [IO.Path]::GetPathRoot($CodexHome)) {
    throw "Unsafe Codex home: $CodexHome"
}
$skillRoot = Join-Path $HandbookRoot "skills"
$projectRoot = Join-Path $HandbookRoot "projects"
Assert-RequiredSource -Path $skillRoot -PathType Container
Assert-RequiredSource -Path $projectRoot -PathType Container
$availableSkillDirectories = @(Get-ChildItem -LiteralPath $skillRoot -Directory)
$availableProjectDirectories = @(Get-ChildItem -LiteralPath $projectRoot -Directory)
$Skill = @($Skill | ForEach-Object { $_ -split "," } | ForEach-Object { $_.Trim() } | Where-Object { $_ })
$Project = @($Project | ForEach-Object { $_ -split "," } | ForEach-Object { $_.Trim() } | Where-Object { $_ })
$hasSkillFilter = $null -ne $Skill -and $Skill.Count -gt 0
$hasProjectFilter = $null -ne $Project -and $Project.Count -gt 0
if (($PSBoundParameters.ContainsKey('Skill') -and -not $hasSkillFilter) -or
    ($PSBoundParameters.ContainsKey('Project') -and -not $hasProjectFilter)) {
    throw "Empty filters cannot select a full sync."
}

if ($hasSkillFilter) {
    $missingSkills = @($Skill | Where-Object { $_ -notin $availableSkillDirectories.Name } | Sort-Object -Unique)
    if ($missingSkills.Count -gt 0) {
        $availableSkills = $availableSkillDirectories.Name -join ", "
        throw "Unknown skill(s): $($missingSkills -join ', '). Available skills: $availableSkills"
    }
}

if ($hasProjectFilter) {
    $missingProjects = @($Project | Where-Object { $_ -notin $availableProjectDirectories.Name } | Sort-Object -Unique)
    if ($missingProjects.Count -gt 0) {
        $availableProjects = $availableProjectDirectories.Name -join ", "
        throw "Unknown project(s): $($missingProjects -join ', '). Available projects: $availableProjects"
    }
}

$includeGlobal = $Global.IsPresent -or (-not $hasSkillFilter -and -not $hasProjectFilter)
if ($includeGlobal) {
    $globalSource = Join-Path $HandbookRoot "global\AGENTS.md"
    Assert-RequiredSource (Join-Path $HandbookRoot 'global') Container
    $knowledgeSource = Join-Path $HandbookRoot "knowledge"
    Assert-RequiredSource -Path $knowledgeSource -PathType Container
    if (Test-Path -LiteralPath $globalSource -PathType Leaf) {
        $globalContent = [IO.File]::ReadAllText($globalSource).
            Replace("../skills/", "skills/").
            Replace("../knowledge/", "knowledge/")
    }
}

$skillDirectories = if ($hasSkillFilter) {
    @($availableSkillDirectories | Where-Object { $_.Name -in $Skill })
} elseif ($hasProjectFilter -or $Global.IsPresent) {
    @()
} else {
    $availableSkillDirectories
}

foreach ($skillDirectory in $skillDirectories) {
    Assert-RequiredSource -Path (Join-Path $skillDirectory.FullName 'SKILL.md') -PathType Leaf
}

$projectDirectories = if ($hasProjectFilter) {
    @($availableProjectDirectories | Where-Object { $_.Name -in $Project })
} elseif ($hasSkillFilter -or $Global.IsPresent) {
    @()
} else {
    $availableProjectDirectories
}

$areas = @('skills', 'agents', 'rules')
# Preflight the complete selected input set before copying or backing up any target.
# The executor below consumes these parsed and normalized project records directly.
$validatedProjects = @(foreach ($projectDirectory in $projectDirectories) {
    $manifestPath = Join-Path $projectDirectory.FullName "project.json"
    $projectInstructions = Join-Path $projectDirectory.FullName 'AGENTS.md'
    Assert-RequiredSource -Path $manifestPath -PathType Leaf
    $manifestJson = [string](Get-Content -LiteralPath $manifestPath -Raw)
    try {
        $manifest = ConvertFrom-Json -InputObject $manifestJson
    } catch {
        throw "Invalid project manifest JSON in ${manifestPath}: $($_.Exception.Message)"
    }
    # PowerShell 7 unwraps singleton JSON arrays. Check the original root token
    # so such an array cannot become an apparently valid project object.
    if (-not $manifestJson.TrimStart().StartsWith('{')) {
        throw "Project manifest must be a JSON object: $manifestPath"
    }
    if ($manifest.PSObject.Properties.Name -notcontains 'repositoryPath' -or
        $manifest.repositoryPath -isnot [string] -or
        [string]::IsNullOrWhiteSpace($manifest.repositoryPath)) {
        throw "Project manifest requires a configured repositoryPath: $manifestPath"
    }
    $repositoryPath = $manifest.repositoryPath.Trim()
    $repositoryRoot = [System.IO.Path]::GetPathRoot($repositoryPath)
    if ($repositoryPath -match '(^|[\\/])path[\\/]to([\\/]|$)|[<>]' -or
        -not [System.IO.Path]::IsPathRooted($repositoryPath) -or
        $repositoryRoot -eq '\' -or $repositoryRoot.EndsWith(':')) {
        throw "repositoryPath must be a fully qualified, configured path in ${manifestPath}: $repositoryPath"
    }
    $repositoryPath = [System.IO.Path]::GetFullPath($repositoryPath)
    if ((Test-Within $repositoryPath $HandbookRoot) -or (Test-Within $repositoryPath $CodexHome) -or
        $repositoryPath -eq [IO.Path]::GetPathRoot($repositoryPath)) {
        throw "Unsafe repositoryPath: $repositoryPath"
    }
    if (-not (Test-Path -LiteralPath $repositoryPath -PathType Container)) {
        throw "repositoryPath must identify an existing repository directory in ${manifestPath}: $repositoryPath"
    }
    $areaItems = @(foreach ($area in $areas) {
        $sourceArea = Join-Path $projectDirectory.FullName $area
        if (-not (Test-Path -LiteralPath $sourceArea)) { continue }
        Assert-RequiredSource -Path $sourceArea -PathType Container
        foreach ($sourceItem in (Get-ChildItem -LiteralPath $sourceArea -Force)) {
            if ($area -eq 'skills' -and $sourceItem.PSIsContainer) {
                Assert-RequiredSource -Path (Join-Path $sourceItem.FullName 'SKILL.md') -PathType Leaf
            }
            [pscustomobject]@{
                Source = $sourceItem.FullName
                Target = Join-Path $CodexHome ("$area\" + $sourceItem.Name)
                IsDirectory = $sourceItem.PSIsContainer
            }
        }
    })
    [pscustomobject]@{
        Source = $projectDirectory.FullName
        Target = Join-Path $CodexHome ("projects\" + $projectDirectory.Name)
        InstructionsSource = $projectInstructions
        InstructionsTarget = Join-Path $repositoryPath 'AGENTS.md'
        AreaItems = $areaItems
    }
})


if (Test-Path -LiteralPath $CodexHome) { Assert-NoLink $CodexHome }
if ($includeGlobal) {
    Add-Instructions $globalSource $CodexHome
    Add-Change (Join-Path $CodexHome 'knowledge') $knowledgeSource -Directory
}
foreach ($skillDirectory in $skillDirectories) {
    Add-Change (Join-Path $CodexHome "skills\$($skillDirectory.Name)") $skillDirectory.FullName -Directory
}
foreach ($projectInfo in $validatedProjects) {
    Add-Instructions $projectInfo.InstructionsSource (Split-Path -Parent $projectInfo.InstructionsTarget)
    foreach ($item in $projectInfo.AreaItems) {
        Add-Change $item.Target $item.Source -Directory:$item.IsDirectory
    }
}

# Full runs own all user entries in these namespaces. In a filtered project run,
# the previously installed bundle identifies its former exports in shared folders.
$fullSync = -not ($hasSkillFilter -or $hasProjectFilter -or $Global.IsPresent)
foreach ($area in $areas) {
    $destination = Join-Path $CodexHome $area
    if ($fullSync) {
        $candidates = @(Get-Children $destination)
    } elseif ($hasProjectFilter) {
        $candidates = @(foreach ($projectInfo in $validatedProjects) {
            Get-Children (Join-Path $projectInfo.Target $area)
        })
    } else { continue }
    foreach ($entry in $candidates) {
        if ($entry.Name.StartsWith('.')) { continue }
        $target = Join-Path $destination $entry.Name
        if ($plan.Contains($target)) { continue }
        if (-not $fullSync) {
            # A moved export can still belong to another project or shared skill.
            if ($area -eq 'skills' -and (Test-Path -LiteralPath (Join-Path $skillRoot $entry.Name))) { continue }
            $owners = @($availableProjectDirectories | Where-Object {
                Test-Path -LiteralPath (Join-Path $_.FullName "$area\$($entry.Name)")
            })
            if ($owners.Count) { continue }
        }
        Add-Change $target -Directory:$entry.PSIsContainer
    }
}

# Update the cached bundles last so an interrupted filtered run can retry cleanup.
foreach ($projectInfo in $validatedProjects) {
    Add-Change $projectInfo.Target $projectInfo.Source -Directory
}
if ($fullSync) {
    foreach ($bundle in (Get-Children (Join-Path $CodexHome 'projects'))) {
        if ($bundle.PSIsContainer -and -not $bundle.Name.StartsWith('.') -and
            -not $plan.Contains($bundle.FullName) -and
            (Test-Path -LiteralPath (Join-Path $bundle.FullName 'project.json') -PathType Leaf)) {
            Add-Change $bundle.FullName -Directory
        }
    }
}

if (-not $Apply) {
    Write-Host "DRY RUN ONLY: no files were changed."
    return
}

$backupName = (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [guid]::NewGuid().ToString('N')
$backupRoot = Join-Path $CodexHome ("backups\agents-handbook\" + $backupName)
foreach ($target in $plan.Keys) {
    if (Test-Path -LiteralPath $target) {
        $backup = Join-Path $backupRoot ($target.TrimStart('\').Replace(':', ''))
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $backup) | Out-Null
        Copy-Item -LiteralPath $target -Destination $backup -Recurse -Force
    }
}
foreach ($target in $plan.Keys) {
    $change = $plan[$target]
    if ((-not $change.Source -or $change.Directory) -and (Test-Path -LiteralPath $target)) {
        Remove-Item -LiteralPath $target -Recurse -Force
    }
    if (-not $change.Source) { continue }
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $target) | Out-Null
    if ($includeGlobal -and $change.Source -eq $globalSource) {
        [IO.File]::WriteAllText($target, $globalContent, [Text.UTF8Encoding]::new($false))
    } else {
        Copy-Item -LiteralPath $change.Source -Destination $target -Recurse -Force
    }
}
Write-Host "Sync complete. Backups: $backupRoot"
