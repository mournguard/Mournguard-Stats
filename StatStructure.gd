@tool
class_name StatStructure extends Resource

func _init() -> void:
	resource_local_to_scene = true

func get_stats() -> Array[Stat]:
	var result: Array[Stat] = []
	for property: Dictionary in get_property_list():
		var value: Variant = get(property.name)
		if value is Stat:
			result.append(value)
	return result

func get_stat(definition: Stat) -> Stat:
	for stat in get_stats():
		if stat.definition == definition:
			return stat
	return null

func bind_limits() -> void:
	for stat in get_stats():
		if !stat.limit_definition:
			continue
		var limit_stat := get_stat(stat.limit_definition)
		assert(limit_stat != null, "Stat '%s' requires missing limit stat '%s'." % [stat.key, stat.limit_definition.key])
		stat.limit = limit_stat
