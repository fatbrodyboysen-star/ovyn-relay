extends Node
## The relay never plays: this node only exists so the relay accepts the game's broadcast messages
## (same /root/Net node and same message names as the game's Net script) and passes them on.
## Regenerate with make_stub.py if the game's Net script gets new @rpc functions.

@rpc("any_peer", "reliable")
func _hello(nm: String, scene: String, wants_reply: bool) -> void:
	pass


@rpc("any_peer", "unreliable_ordered")
func _pose(scene: String, head: Transform3D, lh: Transform3D, rh: Transform3D, lt: Vector3, rt: Vector3,
		lt_on: bool, rt_on: bool, vel: Vector3, is_talking: bool) -> void:
	pass


@rpc("any_peer", "reliable")
func _caught(kind: String) -> void:
	pass


@rpc("any_peer", "unreliable_ordered")
func _strand_fx(key: String, alarming: bool, dist: float, running: bool) -> void:
	pass


@rpc("any_peer", "reliable")
func _noise(key: String, pos: Vector3, loud: float, forced: bool) -> void:
	pass


@rpc("any_peer", "reliable")
func _heard() -> void:
	pass


@rpc("any_peer", "unreliable_ordered")
func _monsters_rpc(scene: String, data: Array) -> void:
	pass


@rpc("any_peer", "reliable")
func _spawned(scene: String, index: int, nm: String, xf: Transform3D) -> void:
	pass


@rpc("any_peer", "reliable")
func _cleared(scene: String) -> void:
	pass


@rpc("any_peer", "reliable")
func _request_event() -> void:
	pass


@rpc("any_peer", "reliable")
func _event_rpc(active: bool, elapsed: float, next_in: float) -> void:
	pass


@rpc("any_peer", "unreliable_ordered")
func _voice_rpc(bytes: PackedByteArray) -> void:
	pass
