extends Button
class_name AddTabButton

@export var tab_container :TabContainer
@export var packed_scene : PackedScene

func _ready() -> void:
	pressed.connect(_on_pressed)	

func _on_pressed():
	if tab_container:
		var scene = packed_scene.instantiate()
		var base_name = "TextScene"
		var index = 1
		
		while tab_container.has_node(base_name if index == 1 else base_name + "(%d)" % index):
			index += 1
		scene.name = base_name if index == 1 else base_name + "(%d)" % index
		tab_container.add_child(scene)
