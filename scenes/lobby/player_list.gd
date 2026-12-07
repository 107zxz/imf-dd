extends PanelContainer

func _ready() -> void:
	LobbyInfo.lobby_updated.connect(lobby_updated)

func _on_name_entry_name_entered(_user_name: String) -> void:
	show()
	
func lobby_updated(newLobbyInfo):
	# Clear player listing
	for cIdx in range($VBoxContainer.get_child_count()-1, 1,-1):
		$VBoxContainer.remove_child($VBoxContainer.get_child(cIdx))
	
	for peer in newLobbyInfo:
		if peer == multiplayer.get_unique_id():
			continue
		
		var row = preload("res://scenes/lobby/prefab/player_listing.tscn").instantiate()
		$VBoxContainer.add_child(row)
		row.setup(peer, newLobbyInfo[peer])
