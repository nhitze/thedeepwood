extends Node2D

# Headless bot playtest: chase crystals, dodge bombs, report the run.
#   godot --headless --path . tools/play.tscn
# Not a "good" player — just enough to prove the game is playable and to get
# balance numbers (score curve, how long until the third hit).

const MAIN := preload("res://scenes/main.tscn")
const BOMB_RADIUS := 180.0
const MAX_SECONDS := 120.0

var _game: Node
var _player: Node2D
var _elapsed := 0.0
var _next_report := 5.0
var _last_lives := 3
var _hits := 0


func _ready() -> void:
	# PLAY_SPEED=6 runs the simulation at 6x wall clock (handy for balance runs).
	var speed := float(OS.get_environment("PLAY_SPEED"))
	if speed > 1.0:
		Engine.time_scale = minf(speed, 20.0)
	_game = MAIN.instantiate()
	add_child(_game)
	_player = _game.get_node("World/Player")
	_last_lives = _game._lives


func _physics_process(delta: float) -> void:
	_elapsed += delta
	_steer()

	if _game._lives != _last_lives:
		_last_lives = _game._lives
		_hits += 1
		print("[bot] hit t=%.1fs score=%d lives=%d" % [_elapsed, _game._score, _game._lives])

	if _elapsed >= _next_report:
		_next_report += 5.0
		print("[bot] t=%3.0fs score=%2d lives=%d orbs=%d" % [
			_elapsed, _game._score, _game._lives, _game.get_node("World/Orbs").get_child_count()
		])

	if not _game._playing or _elapsed >= MAX_SECONDS:
		_finish()


func _steer() -> void:
	var pos := _player.global_position
	var pull := Vector2.ZERO
	var push := Vector2.ZERO
	var nearest := INF

	for orb in _game.get_node("World/Orbs").get_children():
		if not is_instance_valid(orb):
			continue
		var to_orb: Vector2 = orb.global_position - pos
		var distance := to_orb.length()
		if orb.is_bomb():
			if distance < BOMB_RADIUS:
				push += -to_orb.normalized() * (1.0 - distance / BOMB_RADIUS) * 3.0
		elif distance < nearest:
			nearest = distance
			pull = to_orb.normalized()

	_apply(pull + push)


func _apply(direction: Vector2) -> void:
	_hold("move_right", direction.x > 0.15)
	_hold("move_left", direction.x < -0.15)
	_hold("move_down", direction.y > 0.15)
	_hold("move_up", direction.y < -0.15)


func _hold(action: StringName, pressed: bool) -> void:
	if pressed and not Input.is_action_pressed(action):
		Input.action_press(action)
	elif not pressed and Input.is_action_pressed(action):
		Input.action_release(action)


func _finish() -> void:
	for action in ["move_left", "move_right", "move_up", "move_down"]:
		Input.action_release(action)

	var reason := "game over" if not _game._playing else "time limit"
	print("[bot] done (%s) t=%.1fs score=%d lives=%d hits=%d" % [
		reason, _elapsed, _game._score, _game._lives, _hits
	])
	get_tree().quit()
