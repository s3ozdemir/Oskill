extends CodeEdit
class_name TranslatedTextEditor

@export var touch_scroll_speed: float = 0.05

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _gui_input(event: InputEvent) -> void:
	if event is InputEventScreenDrag:
		scroll_vertical -= event.relative.y * touch_scroll_speed
		accept_event()
		move_to_front()
