extends Node

var player_names={}
var challenges={}

signal lobby_updated(new_lobby_data)

@rpc("authority")
func update_lobby(new_lobby_data):
	player_names=new_lobby_data
	print("Lobby Contents: ", player_names)
	lobby_updated.emit(new_lobby_data)

@rpc("any_peer")
func register_name(p_name: String):
	print("Peer %d registered name as %s" % [multiplayer.get_remote_sender_id(), p_name])
	player_names[multiplayer.get_remote_sender_id()] = p_name
	print("Lobby Contents: ", player_names)
	update_lobby.rpc(player_names)
	
func player_left(id: int):
	player_names.erase(id)
	print("Lobby Contents: ", player_names)
	update_lobby.rpc(player_names)
