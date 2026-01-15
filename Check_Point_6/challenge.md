# Car struct

## Design decisions
- model and seats: constants (let) — they don't change after initialization.  
- gear: variable (var) — changes as the car shifts gears. Expose it read-only externally using `private(set)` so callers can observe but not mutate directly.  
- Gear validation: yes — prevent invalid gears (e.g., below neutral or above top gear). Provide safe shifting methods rather than allowing arbitrary external writes.
