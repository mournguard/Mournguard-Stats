# Mournguard-Stats

Composable stat structures built on prioritized `Mournguard-Pipe` operations.

Addon stat contracts declare canonical `Stat` objects. A stat contains both
its definition metadata and Pipe behavior, so accessors such as
`CombatStats.HEALTH` are the definitions directly. Entity stat structures
create independent mutable pipes with `Stat.new(CombatStats.HEALTH)`.

## Dependencies

- [Mournguard-ECS](https://github.com/mournguard/Mournguard-ECS)
- [Mournguard-Pipe](https://github.com/mournguard/Mournguard-Pipe)
