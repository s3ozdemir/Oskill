extends Button
class_name LoadTextButton

@export var file_dialog : FileDialog
@export var code_edit : CodeEdit
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_on_pressed)
	file_dialog.file_selected.connect(_on_file_dialog_file_selected)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_pressed() -> void:
	file_dialog.show()


func _on_file_dialog_file_selected(path: String) -> void:
	var text :String = Global.load_txt(path)
	code_edit.text = text
