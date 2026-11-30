extends Button
class_name AlignButton

@onready var main_text: CodeEdit = $"../../HSplitContainer/MainText"
@onready var translated_text: CodeEdit = $"../../HSplitContainer/TranslatedText"

@onready var screen_mod_button: OptionButton = $"../ScreenModButton"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

#
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass

func _on_pressed() -> void:
	var text1 := main_text.text
	var text2 := translated_text.text
	main_text.text = split_sentences_to_lines(text1)
	translated_text.text = split_sentences_to_lines(text2)


# İlk boş satırın indeksini döndürür (0 tabanlı), yoksa -1
func split_sentences_to_lines(metin: String) -> String:
	# Regex nesnesi oluştur
	var re := RegEx.new()
	# Nokta + ardından gelen bir veya daha fazla boşluk/satır sonu
	re.compile("\\.[ \\t]+")
	# Bulunan her eşleşmeyi ".\n" ile değiştir (all = true: hepsini)
	return re.sub(metin, ".\n", true)
