extends TabContainer
class_name TabManager

@onready var open_button: Button = $Home/HBoxContainer/OpenButton

const TEXT_EDITOR = preload("uid://bnc3ljqenysh4")

func _ready() -> void:
	get_tab_bar().tab_close_display_policy = TabBar.CLOSE_BUTTON_SHOW_ALWAYS
	get_tab_bar().tab_close_pressed.connect(_on_tab_close_pressed)

func _on_tab_close_pressed(tab: int):
	var scene = get_child(tab)
	if scene.name == "Home":
		return
	scene.queue_free()

func add_tab(packed_scene :PackedScene, base_name :String):
		var scene = packed_scene.instantiate()
		var index = 1
		
		while self.has_node(base_name if index == 1 else base_name + "(%d)" % index):
			index += 1
		scene.name = base_name if index == 1 else base_name + "(%d)" % index
		add_child(scene)
		scene
