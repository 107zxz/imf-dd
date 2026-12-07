extends PanelContainer


func setup(pid: int, pname: String):
	$HBoxContainer/Label.text = pname
	
	$HBoxContainer/Button.pressed.connect(func(): LobbyInfo.issue_challenge(pid))
