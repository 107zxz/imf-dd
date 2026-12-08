extends PanelContainer


func _on_battle_state_state_recieved(new_state: Variant) -> void:
	
	var char = new_state["p1-heroes"][0]
	
	if get_node("../BattleState").state_cache["hero-select"] >= 0:
		char = new_state["p1-heroes"][get_node("../BattleState").state_cache["hero-select"]]
		
	set_char_data(char)

func set_char_data(char):
	$HBoxContainer/PanelContainer/VBoxContainer/CharName.text = char.name
	$HBoxContainer/PanelContainer/VBoxContainer/HBoxContainer/VBoxContainer/FrayLabel.text = "Fray: %d" % char.fray
	$HBoxContainer/PanelContainer/VBoxContainer/HBoxContainer/VBoxContainer/HpLabel.text = "HP: %d/%d" % [char["current-hp"], char["hp-max"]]
																					
func _hero_hovered(char):
	if get_node("../BattleState").state_cache["hero-select"] < 0:
		set_char_data(char)
