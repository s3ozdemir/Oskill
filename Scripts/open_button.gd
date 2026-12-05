extends Button

@export var file_dialog: FileDialog 

func _ready() -> void:
	if file_dialog:
		file_dialog.file_selected.connect(_on_file_dialog_file_selected)

func _on_pressed() -> void:
	file_dialog.popup_file_dialog()

func _on_file_dialog_file_selected(path: String):
	var data := load_text(path)

func load_text(path: String) -> String:
	if not FileAccess.file_exists(path):
		return ""
	var file := FileAccess.open(path, FileAccess.READ)
	
	if file == null:
		push_error("Dosya okunamadı. Hata: %s" % FileAccess.get_open_error())
		return ""
	
	var content := file.get_as_text()
	file.close()
	return content
