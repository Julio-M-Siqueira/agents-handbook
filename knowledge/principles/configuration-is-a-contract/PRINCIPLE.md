# Configuration Is a Contract

Configuration is an external interface. Parse, validate, normalize, and version it at the boundary before the application depends on it.

## Why

Configuration controls behavior without compiler feedback. When validation is deferred or values are scattered through code, failures arrive late and operators cannot reliably discover supported behavior. A validated configuration contract turns raw settings into trusted application input.

## Recognition signals

- Several modules read the same environment variable or dictionary key and supply different defaults.
- An operator must edit source code to change a deployment-specific timeout, path or threshold.
- Consumers repeatedly parse strings into enums or normalize aliases after loading settings.
- An invalid combination of settings first fails during processing or after an external write.
- Consecutive stages serialize and reload already validated settings, potentially changing types or precision.

## Use when

Runtime settings influence behavior, whether they come from a file, environment variable, command line or remote source.

## Avoid when

An intrinsic algorithmic constant has no operational reason to vary. If a framework already validates settings, reuse its result.

## Tradeoffs

Central validation catches misconfiguration early. Maintaining a schema requires tracking defaults, overrides and compatibility across deployments.

## Solution

Load settings once into a typed object and pass it to the subsystem that owns the behavior.

- Keep environment-specific or tunable behavior outside source code.
- Define defaults, ranges, required combinations, and deprecations in one schema or loader.
- Normalize aliases and raw string values once; core logic should receive typed, validated settings.
- Pass trusted settings directly between in-process stages. Serializing and reloading them requires a concrete consumer, trust boundary, or operational constraint; recording effective configuration for provenance does not itself require a reload.
- Reuse an existing validated representation when it expresses the required contract. A second schema or adapter must protect a distinct boundary, not preserve an accidental handoff.
- Fail at startup or configuration load for invalid required settings.
- Keep configuration ownership close to the subsystem it controls.
- Validate dynamic changes when they arrive and record the effective revision. Check required secrets without logging their values.
- Preserve effective defaults, overrides, normalized types and precision when removing a serialization round trip.

## Examples

- [Validated Configuration Loader](validated-configuration-loader.md) — Apply defaults only to missing settings and reject invalid retry counts and cache lifetimes.

## Related

- [Boundary Validated State](../boundary-validated-state/PRINCIPLE.md)
- [Explicit Operational Contracts](../explicit-operational-contracts/PRINCIPLE.md)
