extends TabContainer
class_name TabManager

@onready var open_button: Button = $Home/HBoxContainer/OpenButton

const TEXT_SCENE = preload("uid://bnc3ljqenysh4")

func _ready() -> void:
	get_tab_bar().tab_close_display_policy = TabBar.CLOSE_BUTTON_SHOW_ALWAYS
	get_tab_bar().tab_close_pressed.connect(_on_tab_close_pressed)

func _on_tab_close_pressed(tab: int):
	var scene = get_child(tab)
	scene.queue_free()



func _on_add_parallel_text_button_pressed() -> void:
	pass # Replace with function body.
	
func load_text_scene(path :String):
	pass
