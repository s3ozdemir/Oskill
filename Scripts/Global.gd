extends Node

signal data_loaded(data :String)

#func _ready() -> void:
	#pass # Replace with function body.
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
##Returns json or null

func load_txt(path :String) -> String:
	if not FileAccess.file_exists(path):
		return ""
	var file := FileAccess.open(path, FileAccess.READ)
	
	if file == null:
		push_error("Dosya okunamadı. Hata: %s" % FileAccess.get_open_error())
		return ""
	var text := file.get_as_text()
	return text

func load_json(path: String) -> JSON:
	if not FileAccess.file_exists(path):
		return null
	var file := FileAccess.open(path, FileAccess.READ)
	
	if file == null:
		push_error("Dosya okunamadı. Hata: %s" % FileAccess.get_open_error())
		return null
		
	var content := file.get_as_text()
	file.close()
	var json := JSON.new()
	var error := json.parse(content)
	if error != OK:
		push_error("Json cant parse")
		return null
	return json
