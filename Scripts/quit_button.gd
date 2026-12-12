extends Button
class_name QuitButton

func _on_pressed() -> void:
	if owner.name == "Main":
		get_tree().quit()
	owner.queue_free()
	
