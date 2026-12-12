extends CheckBox
class_name LineNumbersCheckBox

@export var main_text: MainTextEditor 
@export var translated_text: TranslatedTextEditor

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	pass

func _on_toggled(toggled_on: bool) -> void:
	main_text.gutters_draw_line_numbers = toggled_on
	translated_text.gutters_draw_line_numbers = toggled_on
