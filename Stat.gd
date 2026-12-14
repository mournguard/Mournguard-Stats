@tool
class_name Stat extends Pipe

var key: StringName
var origin: StringName
var display_name: String
var default_value: Variant
var limit_definition: Stat
var definition: Stat
var type: String:
	get: return String(key)
var source: String
var limit: Stat:
	set(value):
		if limit == value:
			return
		if limit and limit.value_changed.is_connected(_on_limit_value_changed):
			limit.value_changed.disconnect(_on_limit_value_changed)
		limit = value
		if limit:
			limit.value_changed.connect(_on_limit_value_changed)
			_on_limit_value_changed(limit.value)

static func Construct(
	_key: StringName,
	_origin: StringName,
	_display_name: String,
	_default_value: Variant = 0.0,
	_min_zero: bool = true,
	_limit_definition: Stat = null
) -> Stat:
	var stat := Stat.new()
	stat.key = _key
	stat.origin = _origin
	stat.display_name = _display_name
	stat.default_value = _default_value
	stat.limit_definition = _limit_definition
	stat.definition = stat
	stat.min_zero = _min_zero
	stat.base = _default_value
	stat.flush()
	return stat

func _init(_definition: Stat = null) -> void:
	super()
	if !_definition:
		return
	key = _definition.key
	origin = _definition.origin
	display_name = _definition.display_name
	default_value = _definition.default_value
	limit_definition = _definition.limit_definition
	definition = _definition.definition if _definition.definition else _definition
	min_zero = _definition.min_zero
	base = default_value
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
	return super(coupling)
