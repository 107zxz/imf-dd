extends Sprite2D

signal char_hovered(hero_data)
signal char_selected(hero_index, hero_data)

var hero_data

func _on_area_2d_mouse_entered() -> void:
	char_hovered.emit(hero_data)
	$ColorRect.show()


func _on_area_2d_mouse_exited() -> void:
	$ColorRect.hide()


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		char_selected.emit(get_index(),hero_data)
