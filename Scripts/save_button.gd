extends Button
class_name SaveButton

@onready var main_text: CodeEdit = $"../../HSplitContainer/MainText"
@onready var translated_text: CodeEdit = $"../../HSplitContainer/TranslatedText"

#func _ready() -> void:
	#pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass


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
		"eng_text": eng_text,
		"turkish_text": turkish_text,
	}
	var file := FileAccess.open(path, FileAccess.WRITE)  # örn. "user://kayit_1.json"
	if file == null:
		push_error("Dosya açılamadı: %s" % error_string(FileAccess.get_open_error()))
		return
	file.store_string(JSON.stringify(data, "\t"))

func load_texts(path: String) -> Dictionary:
	if not FileAccess.file_exists(path):
		return {}
	var parsed = JSON.parse_string(FileAccess.get_file_as_string(path))
	return parsed if parsed is Dictionary else {}
