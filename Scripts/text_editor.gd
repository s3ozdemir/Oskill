extends MarginContainer
class_name TextEditor

@export var main_text: MainTextEditor
@export var translated_text: TranslatedTextEditor

func _ready() -> void:
	Global.data_loaded.connect(on_data_loaded)

func on_data_loaded(json :JSON):
	var data = json.data
	print_debug(json, data)
	var text1 = data.get("main_text")
	var text2 = data.get("translated_text")
	if text1 and text2:
		main_text.text = data.get("main_text")
		translated_text.text = data.get("translated_text")
		
	Global.data_loaded.disconnect(on_data_loaded)
