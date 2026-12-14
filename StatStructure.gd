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
