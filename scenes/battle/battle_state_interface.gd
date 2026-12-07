extends Node

signal state_recieved(new_state)

var state_cache

func _ready() -> void:
	if OS.get_cmdline_args().has("--battletest"):
		get_state()
		#rpc_id(1,"get_state")

func get_state():
	$HTTPRequest.request("http://localhost:3000/base")


func _on_http_request_request_completed(result: int, response_code: int, headers: PackedStringArray, body: PackedByteArray) -> void:
	state_cache = JSON.parse_string(body.get_string_from_utf8())
	state_recieved.emit(state_cache)
