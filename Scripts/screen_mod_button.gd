extends OptionButton
class_name ScreenModButton

@onready var h_split_container: HSplitContainer = $"../../HSplitContainer"
@export var main_text: CodeEdit
@export var translated_text: TranslatedTextEditor

func _ready() -> void:
	match selected:
		0: # Sadece soldaki
			main_text.visible = true
			translated_text.visible = false
		1: # Sadece sağdaki
			main_text.visible = false
			translated_text.visible = true
		2: # Her ikisi de (sabit, ortada)
	
			main_text.visible = true
			translated_text.visible = true
			h_split_container.dragger_visibility = SplitContainer.DRAGGER_HIDDEN
			h_split_container.dragging_enabled = false
			h_split_container.split_offset = 0
		3: # Kullanıcı belirleyebilir (sürüklenebilir)
			main_text.visible = true
			translated_text.visible = true
			h_split_container.dragger_visibility = SplitContainer.DRAGGER_VISIBLE
			h_split_container.dragging_enabled = true

func _on_item_selected(index: int) -> void:
	match index:
		0: # Sadece soldaki
			main_text.visible = true
			translated_text.visible = false
		1: # Sadece sağdaki
			main_text.visible = false
			translated_text.visible = true
		2: # Her ikisi de (sabit, ortada)
	
			main_text.visible = true
			translated_text.visible = true
			h_split_container.dragger_visibility = SplitContainer.DRAGGER_HIDDEN
			h_split_container.dragging_enabled = false
			h_split_container.split_offset = 0
		3: # Kullanıcı belirleyebilir (sürüklenebilir)
			main_text.visible = true
			translated_text.visible = true
			h_split_container.dragger_visibility = SplitContainer.DRAGGER_VISIBLE
			h_split_container.dragging_enabled = true
