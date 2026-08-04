# Solidity Storage Layout Best Practices

## Variable Packing

- Storage slots are 32 bytes. Solidity packs consecutive state variables
  into the same slot if their combined size fits within 32 bytes.
- Order state variables from largest to smallest (or group same-size types
  together) to minimize wasted slots. Example: declaring a `uint128`, then
  a `bool`, then a `uint128` wastes a slot vs. grouping both `uint128`s
  together with the `bool`.
- `uint8`, `bool`, and `address` (20 bytes) are common packing candidates.

## Mappings and Dynamic Arrays

- Mappings and dynamic arrays always occupy their own storage slot for the
  base pointer; actual data is stored at a computed hash-based location,
  not sequentially after the declaration.
- Because of this, packing rules don't apply across a mapping/array boundary
  — don't expect a `bool` after a mapping to pack with anything.

## Structs

- Struct fields follow the same packing rules as top-level state variables,
  but each struct instance starts at a new slot boundary.
- Order struct fields for packing the same way as contract-level variables.

## Gas Implications

- Every distinct storage slot read/write costs gas (cold SLOAD/SSTORE is
  expensive; warm access is cheaper within the same transaction).
- Tightly packed variables that fit in one slot are read/written together
  in a single SLOAD/SSTORE when accessed in the same operation — this is
  the main gas-saving reason to care about packing at design time.

## Design-Time Checklist (for the Architecture Agent to apply)

1. List all state variables with their types before writing code.
2. Group same-size or packable types adjacently.
3. Flag any mapping/array declared between packable scalar variables —
   it breaks packing and should usually be moved to the end.
4. For structs used in mappings/arrays, apply the same packing check
   internally.
