extends Node2D


func _on_battle_state_state_recieved(res: Variant) -> void:
	print("State recieved")
	
	for cIdx in range(get_child_count()-1, -1,-1):
		remove_child(get_child(cIdx))
	
	var x = 0
	for char in res["new-state"]["p1-heroes"]:
		var spr = preload("res://scenes/battle/prefabs/hero.tscn").instantiate()
		spr.position.x = x
		spr.scale = Vector2(1.25, 1.25)
		spr.texture = load("res://gfx/" + char.sprite + ".png")
		spr.hero_data = char
		add_child(spr)
		spr.char_hovered.connect(get_node("../PanelContainer").set_char_data)
		spr.char_selected.connect(get_node("../BattleNet").char_selected)
		x += 140
