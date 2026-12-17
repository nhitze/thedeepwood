extends Node2D

# Throwaway smoke test: run with `godot --headless res://tests/smoke.tscn`.


func _ready() -> void:
	var ok := await _test_area_hit()
	ok = await _test_game_over() and ok
	print("SMOKE ", "PASS" if ok else "FAIL")
	get_tree().quit(0 if ok else 1)


func _test_area_hit() -> bool:
	var player: Node2D = preload("res://scenes/player.tscn").instantiate()
	add_child(player)
	player.global_position = Vector2(400, 300)

	var orb: Area2D = preload("res://scenes/orb.tscn").instantiate()
	orb.fall_speed = 0.0
	add_child(orb)
	orb.global_position = Vector2(400, 300)

	var hits := [0]
	orb.picked_up.connect(func(_o): hits[0] += 1)

	await get_tree().physics_frame
	await get_tree().physics_frame
	await get_tree().physics_frame

	var ok: bool = hits[0] == 1
	ok = ok and orb.is_bomb() == false

	var bomb: Area2D = preload("res://scenes/orb.tscn").instantiate()
	bomb.kind = preload("res://scripts/orb.gd").Kind.BOMB
	ok = ok and bomb.is_bomb() == true
	bomb.queue_free()

	print("area/body hit fired once: ", hits[0] == 1, " | crystal.is_bomb()==false: ", orb.is_bomb() == false, " | bomb.is_bomb()==true: ", bomb.is_bomb())
	return ok


func _test_game_over() -> bool:
	var game: Node = preload("res://scenes/main.tscn").instantiate()
	add_child(game)
	await get_tree().process_frame

	for i in 3:
		game._hit(Vector2(576, 400))

	var overlay: Control = game.get_node("HUD/Root/Overlay")
	var ok: bool = overlay.visible and game._playing == false
	print("game over after 3 hits: ", ok, " | lives: ", game._lives)
	return ok
