extends CheckButton
class_name EditableCheckButton

@onready var main_text: CodeEdit = $"../../HSplitContainer/MainText"
@onready var translated_text: CodeEdit = $"../../HSplitContainer/TranslatedText"

#func _ready() -> void:
	#pass # Replace with function body.
#
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass


func _on_toggled(toggled_on: bool) -> void:
	if toggled_on:
		main_text.editable = true
		main_text.selecting_enabled = true
		translated_text.editable = true
		translated_text.selecting_enabled = true
	else:
		main_text.editable = false
		main_text.selecting_enabled = false
		translated_text.editable = false
		translated_text.selecting_enabled = false
		
