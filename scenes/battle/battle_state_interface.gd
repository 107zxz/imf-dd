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
	state_cache = JSON.parse_string(body.get_string_from_utf8())["new-state"]
	print("Recieved gamestate ", state_cache)
	state_recieved.emit(state_cache)
	


func _hero_selected(hero_index, hero_data):
	$HTTPRequest.request("http://localhost:3000", PackedStringArray(["Content-Type: application/json"]), HTTPClient.METHOD_POST, JSON.stringify({
		"new-state": state_cache,
		"new-operations": [
			{"type": "select-hero", "index": hero_index},
		]
	}))
