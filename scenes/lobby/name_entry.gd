extends PanelContainer

signal name_entered(user_name: String)

func lobby_updated(nld):
	visible=false
	name_entered.emit(nld[multiplayer.get_unique_id()])

func _on_button_pressed() -> void:
	LobbyInfo.register_name.rpc_id(1, $VBoxContainer/LineEdit.text)
	LobbyInfo.lobby_updated.connect(lobby_updated)


func _on_connecting_connected() -> void:
	show()
