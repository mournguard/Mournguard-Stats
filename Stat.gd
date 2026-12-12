@tool
class_name Stat extends Pipe

var type: String
var source: String
var limit: Stat

func _init(_type: String, _base: Variant, _source: String, _limit: Stat = null, _min_zero: bool = true) -> void:
	type = _type
	base = _base
	source = _source
	limit = _limit
	if limit:
		limit.value_changed.connect(_on_limit_value_changed)
	min_zero = _min_zero
	flush()

func _on_limit_value_changed(new_value: float) -> void:
	base = min(base, new_value)

func _set(_property: StringName, _value: Variant) -> bool:
	if _property == "base" and limit:
		base = min(limit.value, _value)
		_dirty = true
		return true
	return false

func add(coupling: Pipe) -> bool:
	if not coupling is Stat: return false
	return super(coupling)

func remove(coupling: Pipe) -> bool:
	if not coupling is Stat: return false
	return remove(coupling)
