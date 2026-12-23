# Type Object

Subclasses exist only to supply different category settings. Each new product, document kind, or plan creates another class even though instances use the same operations. Replacing the classes with scattered mappings can leave each category's related fields inconsistent.

## Use when

- Subclasses differ mainly in cohesive field values and use the same behavior.
- A category contains more meaning than a label, and related rules should travel with its data.
- Multiple instances should refer to one definition while their own identity, usage, or lifecycle remains independent.

## Avoid when

- An enum or simple value fully expresses the category.
- Variants implement fundamentally different algorithms; use a strategy or a sound subtype contract for that axis. A Type Object may still hold that collaborator.
- The object would merely collect unrelated settings or dependencies to shorten signatures.

## Tradeoffs

The pattern makes category definitions explicit and can reduce subclasses and duplicated settings. It also introduces shared domain data whose identity and change policy must be understood.

When definitions change only with code deployments, static immutable values can be sufficient. Runtime-editable database definitions add loading, validation, lookup cost, and update semantics. Decide whether existing instances follow current definitions or retain a selected version/snapshot; changing where data is stored does not answer that contract. Avoid copying shared settings into every instance unless snapshots are an explicit requirement.

Verify valid and invalid definition boundaries, supported and unsupported values, capacity edges, and independent instance state under a shared definition. These checks establish the domain contract; they do not prove persistence consistency or update behavior for a database-backed implementation.

## Solution

Group the category's cohesive definition in one immutable value. Let each instance refer to that value while retaining its own state. Keep behavior that derives from the definition with it; compose genuinely different algorithms separately through [Strategy Injection](strategy-injection.md).

For example, two albums can share a collection definition that specifies capacity and accepted file extensions. Validate capacity and counts at construction. An adapter receiving JSON or database rows must parse their types and normalize extension strings before construction; annotations alone do not validate raw input. An unsupported, normalized extension is a valid denial rather than a parser error.

Both albums share the same definition but have independent counts. A workflow can construct a new snapshot for a changed count without changing the shared definition or another album. If capacity drops below the existing count, decide whether to preserve existing items while blocking additions.

The definition's construction establishes its invariants once. Core operations do not repeat its validation. `frozen=True` does not freeze arbitrary nested values, so the extension set is a `frozenset`. Per-instance input and transitions remain owned by the instance boundary; a category object must not become a container for unrelated runtime dependencies.

## Example

The two albums point to one immutable definition. Moving the count onto that definition would let filling one album prevent additions to the other.

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class CollectionKind:
    name: str
    max_items: int
    extensions: frozenset[str]

    def __post_init__(self) -> None:
        if not self.name.strip():
            raise ValueError("Collection kind name is required")
        if self.max_items < 1:
            raise ValueError("Collection capacity must be at least 1")
        if not self.extensions:
            raise ValueError("At least one supported extension is required")

    def accepts(self, extension: str) -> bool:
        return extension in self.extensions


@dataclass(frozen=True)
class Collection:
    kind: CollectionKind
    item_count: int = 0

    def __post_init__(self) -> None:
        if self.item_count < 0:
            raise ValueError("Item count cannot be negative")

    def can_add(self, extension: str) -> bool:
        return self.item_count < self.kind.max_items and self.kind.accepts(extension)


IMAGES = CollectionKind("images", 2, frozenset({".png", ".jpg"}))
empty_album = Collection(IMAGES)
full_album = Collection(IMAGES, item_count=2)
assert empty_album.can_add(".png")
assert not full_album.can_add(".png")
assert not empty_album.can_add(".txt")
```

## Principle

[Composition Defines Variation](PRINCIPLE.md)
