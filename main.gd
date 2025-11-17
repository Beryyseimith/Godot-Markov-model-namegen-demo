extends Node2D
@export var data: NameDatabase

func _ready() -> void:
	NameGen.initialize()
	for i in range(30):
		print(NameGen.generate_name(NameGen.NATURE))
