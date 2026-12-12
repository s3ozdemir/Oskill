extends Button
class_name AlignButton

@export var main_text: MainTextEditor
@export var translated_text: TranslatedTextEditor 
#@export var screen_mod_button: OptionButton 

func _ready() -> void:
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	var text1 := main_text.text
	var text2 := translated_text.text
	print_debug(text1)
	print_debug(text2)
	main_text.text = split_sentences_to_lines(text1)
	translated_text.text = split_sentences_to_lines(text2)

# İlk boş satırın indeksini döndürür (0 tabanlı), yoksa -1
func split_sentences_to_lines(metin: String) -> String:
	# 1) Araçların eklediği satır sonlarını temizle, sonra baştan böleceğiz
	metin = metin.replace("\r", "").replace("\n", " ")

	var re := RegEx.new()
	# Nokta (+ varsa kapanış tırnağı) + boşluk. Şu durumlarda BÖLME:
	#  - noktadan önce Sr / Dr / Mr / vs varsa (kısaltma)
	#  - boşluktan sonra "[" geliyorsa (ör. Sr. [ 2 ])
	re.compile("(?<!Sr)(?<!Dr)(?<!Mr)(?<!vs)(\\.[\"”']?)[ \\t]+(?!\\[)")
	return re.sub(metin, "$1\n", true).strip_edges()
