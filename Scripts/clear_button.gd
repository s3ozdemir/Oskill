extends Button

@export var main_text: MainText 
@export var translated_text: TranslatedText

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	main_text.text = ""
	translated_text.text = ""
