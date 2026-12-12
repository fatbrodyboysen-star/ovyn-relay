extends Node
## Ovyn's Terror relay: players connect to this over the internet (WebSocket) and it passes their messages along.
## It is not a player and holds no game state. Port: the PORT environment variable (hosting sites set it), or
## --port=NNNN, default 8910.

const MAX_PLAYERS := 10

var _peer := WebSocketMultiplayerPeer.new()
var _count := 0


func _ready() -> void:
	var port := 8910
	if OS.get_environment("PORT") != "":
		port = int(OS.get_environment("PORT"))
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--port="):
			port = int(a.substr(7))
	_peer.inbound_buffer_size = 1 << 20
	_peer.outbound_buffer_size = 1 << 20
	_peer.max_queued_packets = 4096
	var err := _peer.create_server(port)
	if err != OK:
		printerr("RELAY could not listen on port %d (error %d)" % [port, err])
		get_tree().quit(1)
		return
	multiplayer.multiplayer_peer = _peer
	multiplayer.peer_connected.connect(_joined)
	multiplayer.peer_disconnected.connect(_left)
	print("RELAY listening on port %d" % port)


func _joined(id: int) -> void:
	_count += 1
	print("RELAY player %d joined (%d online)" % [id, _count])
	if _count > MAX_PLAYERS:
		print("RELAY server full, dropping %d" % id)
		_peer.disconnect_peer(id)


func _left(id: int) -> void:
	_count = maxi(_count - 1, 0)
	print("RELAY player %d left (%d online)" % [id, _count])
