@tool
class_name Stats extends Component

@export var structure: StatStructure

func _get_configuration_requirements() -> Array[Variant]: return []

func _ready() -> void:
	if !structure:
		push_error("Stats component on '%s' has no StatStructure." % E().name)
		return
	structure.bind_limits()

func get_value(definition: Stat) -> Variant:
	return get_pipe(definition).value

func set_base(definition: Stat, value: Variant) -> bool:
	if !(value is float or value is int):
		return false
	get_pipe(definition).base = value
	return true

func _clear() -> void:
	for c in get_children():
		remove_child(c)
		c.queue_free()

func get_pipe(definition: Stat) -> Stat:
	assert(structure != null, "Stats component on '%s' has no StatStructure." % E().name)
	var stat := structure.get_stat(definition)
	assert(stat != null, "Entity '%s' is missing required stat '%s'." % [E().name, definition.key])
	return stat

func serialize_stat(stat: Stat) -> Dictionary:
	return {"type": stat.type, "base": stat.base, "source": stat.source}

func deserialize_stat(_data: Dictionary) -> Stat:
	# TODO: Restore a Stat instance from the definition-based format.
	return null
