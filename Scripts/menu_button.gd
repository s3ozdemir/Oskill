extends Button
class_name HamburgerMenuButton

@export var drawer: VBoxContainer 
@export var drawer_visible := false
@export var drawer_width := 250.0
@export var anim_duration := 0.25

func _ready() -> void:
	drawer.clip_contents = true  # küçülürken içerik taşmasın
	drawer.visible = drawer_visible
	drawer.custom_minimum_size.x = drawer_width if drawer_visible else 0.0
	text = "←" if drawer_visible else "☰"

func _on_pressed() -> void:
	drawer_visible = not drawer_visible
	_animate_drawer()

func _animate_drawer() -> void:
	var target := drawer_width if drawer_visible else 0.0
	if drawer_visible:
		drawer.visible = true  # açılırken önce görünür yap
	text = "←" if drawer_visible else "☰"
	if not drawer_visible:
		drawer.visible = false
		
