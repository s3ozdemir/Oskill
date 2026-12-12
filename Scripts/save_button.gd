extends Button
class_name SaveButton

@export var main_text: CodeEdit
@export var translated_text: TranslatedTextEditor

func _on_pressed() -> void:
	var dialog := FileDialog.new()
	dialog.file_mode = FileDialog.FILE_MODE_SAVE_FILE
	dialog.access = FileDialog.ACCESS_FILESYSTEM
	dialog.use_native_dialog = true
	dialog.filters = ["*.json ; Kayıt dosyası"]
	dialog.file_selected.connect(func(path: String): save_texts(path, main_text.text, translated_text.text))
	add_child(dialog)
	dialog.popup_centered_ratio(0.6)

func save_texts(path: String, eng_text: String, turkish_text: String) -> void:
	var data := {
		"main_text": eng_text,
		"translated_text": turkish_text,
	}
	var file := FileAccess.open(path, FileAccess.WRITE)  # örn. "user://kayit_1.json"
	if file == null:
		push_error("Dosya açılamadı: %s" % error_string(FileAccess.get_open_error()))
		return
	file.store_string(JSON.stringify(data, "\t"))
