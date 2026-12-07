extends PanelContainer

signal connected()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if DisplayServer.get_name() == "headless":
		$Timer.queue_free()
		return
	
	multiplayer.connected_to_server.connect(connected_to_server)
	
	_on_timer_timeout()

func connected_to_server():
	$Timer.stop()
	hide()
	connected.emit()

func _on_timer_timeout() -> void:
	NetPeer.start_client()
