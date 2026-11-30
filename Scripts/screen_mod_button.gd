extends OptionButton
class_name ScreenModButton

@onready var h_split_container: HSplitContainer = $"../../HSplitContainer"


func _on_item_selected(index: int) -> void:
	var left: Control = h_split_container.get_child(0)
	var right: Control = h_split_container.get_child(1)

	match index:
		0: # Sadece soldaki
			left.visible = true
			right.visible = false
		1: # Sadece sağdaki
			left.visible = false
			right.visible = true
		2: # Her ikisi de (sabit, ortada)
	
			left.visible = true
			right.visible = true
			h_split_container.dragger_visibility = SplitContainer.DRAGGER_HIDDEN
			h_split_container.dragging_enabled = false
			h_split_container.split_offset = 0
		3: # Kullanıcı belirleyebilir (sürüklenebilir)
			left.visible = true
			right.visible = true
			h_split_container.dragger_visibility = SplitContainer.DRAGGER_VISIBLE
			h_split_container.dragging_enabled = true
