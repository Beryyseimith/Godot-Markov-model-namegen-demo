class_name NameGen
static var _initialised: bool = false
static var current_order: int = 2

static var _nature_model : Array[String] = load("res://names_nature.tres").database
static var _nature_frequency_model_1: Dictionary[String, Array]

enum {
	NATURE = 0,
}

static func generate_name(model_index: int, length_max: int = 10, order: int = 2) -> String:
	var model: Dictionary
	match model_index:
		NATURE:
			model = _nature_frequency_model_1
	if not _initialised:
		initialize()
		_initialised = true
	current_order = order
	var name: String = ""
	var prefix: String = "_".repeat(current_order)
	var next_char: String = " "
	while true:
		if not model.has(prefix):
			break
		if name.length() >= length_max:
			break
		var chars = model[prefix]
		next_char = chars[randi_range(0, chars.size() - 1)]
		if next_char == "*":
			break
		name += next_char
		prefix = (prefix + next_char).substr(1, current_order)
	return name

static func initialize() -> void:
	if _initialised:
		return
	_build_model(_nature_frequency_model_1, _nature_model)

static func _build_model(frequency_model: Dictionary, database: Array) -> void:
	for n: String in database:
		var name:String = n.to_lower()
		var state_prefix: String = "_".repeat(current_order)
		name = state_prefix + name + "*"
		for i: int in range(0, name.length() - current_order):
			var prefix: String = name.substr(i, current_order)
			var next_char: String = name[i+current_order]
			if not frequency_model.has(prefix):
				frequency_model[prefix] = []
			frequency_model[prefix].append(next_char)
