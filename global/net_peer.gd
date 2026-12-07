extends Node

var peer: WebSocketMultiplayerPeer

func start_client():
	print("Booting as client...")
	peer.create_client(NetConfig.master_url)
	multiplayer.multiplayer_peer = peer
	if not multiplayer.connected_to_server.is_connected(connected_to_server):
		multiplayer.connected_to_server.connect(connected_to_server)
		multiplayer.connection_failed.connect(connection_failed)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	peer = WebSocketMultiplayerPeer.new()
	
	if DisplayServer.get_name() == "headless":
		print("Running in server mode...")
		peer.create_server(3000)
		multiplayer.multiplayer_peer = peer
	
	multiplayer.peer_connected.connect(peer_connected)
	multiplayer.peer_disconnected.connect(peer_disconnected)

func peer_connected(id: int):
	print("Peer connected to master with id: %d" % id)
	
func peer_disconnected(id: int):
	print("Peer disconnected from master with id: %d" % id)
	LobbyInfo.player_left(id)

func connected_to_server():
	print("Connected to master server!")
	
func connection_failed():
	print("Connection to master server failed!")
