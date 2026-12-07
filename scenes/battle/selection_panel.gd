extends PanelContainer


func _on_battle_state_state_recieved(new_state: Variant) -> void:
	var char = new_state["new-state"]["p1-heroes"][0]
	set_char_data(char)

func set_char_data(char):
	$HBoxContainer/PanelContainer/VBoxContainer/CharName.text = char.name
	$HBoxContainer/PanelContainer/VBoxContainer/HBoxContainer/VBoxContainer/FrayLabel.text = "Fray: %d" % char.fray
	$HBoxContainer/PanelContainer/VBoxContainer/HBoxContainer/VBoxContainer/HpLabel.text = "HP: %d/%d" % [char["current-hp"], char["hp-max"]]
																					
