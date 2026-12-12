extends Button
class_name AddTabButton

@export var tab_manager : TabManager
@export var packed_scene : PackedScene

func _ready() -> void:
	pressed.connect(_on_pressed)	

func _on_pressed():
	tab_manager.add_tab(packed_scene,StaticVariables.text_editor_name)
