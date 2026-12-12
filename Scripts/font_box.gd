extends SpinBox
class_name FontBox

@export var ControlNode : MarginContainer 
@export var main_text: MainTextEditor
@export var translated_text: TranslatedTextEditor

func _ready() -> void:
	value_changed.connect(_on_value_changed)

func _on_value_changed(value: float) -> void:
	var font_size = int(value)
	ControlNode.theme.default_font_size = font_size
	main_text.add_theme_font_size_override("font_size",font_size)
	translated_text.add_theme_font_size_override("font_size",font_size)
