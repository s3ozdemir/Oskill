extends Button
class_name OpenButton
@onready var tab_container: TabContainer = $"../../../.."

const FILE_MANAGER = preload("uid://cijgr2aklgv1n")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	if Global.exist_file_manager == false:
		var file_manager_tab = FILE_MANAGER.instantiate()
		tab_container.add_child(file_manager_tab)
		Global.exist_file_manager = true
