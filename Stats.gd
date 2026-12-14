@tool
class_name Stats extends Component

@export var structure: StatStructure

func _get_configuration_requirements() -> Array[Variant]: return []

func _ready() -> void:
	if !structure:
		push_error("Stats component on '%s' has no StatStructure." % E().name)

func get_value(definition: Stat) -> Variant:
	var stat := get_pipe(definition)
	return stat.value if stat else null

func set_base(definition: Stat, value: Variant) -> bool:
	var stat := get_pipe(definition)
	if !stat or !(value is float or value is int):
		return false
	stat.base = value
	return true

func _clear() -> void:
	for c in get_children():
		remove_child(c)
		c.queue_free()

func get_pipe(definition: Stat) -> Stat:
	if !structure: return null
	return structure.get_stat(definition)

func serialize_stat(stat: Stat) -> Dictionary:
	return {"type": stat.type, "base": stat.base, "source": stat.source}

func deserialize_stat(_data: Dictionary) -> Stat:
	# TODO: Restore a Stat instance from the definition-based format.
	return null
