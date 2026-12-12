extends CodeEdit
class_name MainTextEditor

@export var touch_scroll_speed: float = 0.05
var translate_menu_id = MENU_MAX + 1

func _ready() -> void:
	var menu := get_menu()
	menu.add_item("translate", translate_menu_id)
	menu.id_pressed.connect(_on_id_pressed)

func _gui_input(event: InputEvent) -> void:
	if event is InputEventScreenDrag:
		scroll_vertical -= event.relative.y * touch_scroll_speed
		accept_event()
	
func _on_id_pressed(id : int) -> void:
	if id == translate_menu_id:
		print_debug(translate_menu_id)
