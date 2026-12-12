extends Button
class_name OpenJsonButton

@export var file_dialog: FileDialog 
@export var tab_manager: TabManager
const TEXT_SCENE = preload("uid://bnc3ljqenysh4")

func _ready() -> void:
	if file_dialog:
		file_dialog.file_selected.connect(_on_file_dialog_file_selected)

func _on_pressed() -> void:
	file_dialog.popup_file_dialog()

func _on_file_dialog_file_selected(path: String):
	var data = Global.load_json(path)
	tab_manager.add_tab(TEXT_SCENE, StaticVariables.text_editor_name)
	Global.data_loaded.emit(data)
	
