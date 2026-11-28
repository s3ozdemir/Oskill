extends Button
class_name FMQuitButton

@onready var file_manager: Control = $"../../.."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#@warning_ignore("unused_parameter")
#func _process(delta: float) -> void:
	#pass


func _on_pressed() -> void:
	file_manager.queue_free()
	Global.exist_file_manager = false
