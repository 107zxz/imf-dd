extends Node2D

@export var party_key: String = "p1-heroes"

func _on_battle_state_state_recieved(res: Variant) -> void:
	for cIdx in range(get_child_count()-1, -1,-1):
		remove_child(get_child(cIdx))
	
	var x = 0
	for char in res[party_key]:
		var spr = preload("res://scenes/battle/prefabs/hero.tscn").instantiate()
		spr.position.x = x * 140
		spr.scale = Vector2(1.25, 1.25)
		spr.texture = load("res://gfx/" + char.sprite + ".png")
		spr.hero_data = char
		add_child(spr)
		
		# State-Visible data
		spr.get_node("HealthBar").value = char["current-hp"]
		spr.get_node("HealthBar").max_value = char["hp-max"]
		
		if party_key == "p1-heroes":
			if res["hero-select"] == x:
				spr.get_node("Arrow").show()
			spr.char_hovered.connect(get_node("../PanelContainer")._hero_hovered)
			spr.char_selected.connect(get_node("../BattleState")._hero_selected)
		x += 1
