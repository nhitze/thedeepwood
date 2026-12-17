extends Node2D

const ORB_SCENE := preload("res://scenes/orb.tscn")
const ORB_SCRIPT := preload("res://scripts/orb.gd")
const BURST_SCENE := preload("res://scenes/burst.tscn")

const CRYSTAL_TINT := Color(1.0, 0.82, 0.35)
const BOMB_TINT := Color(1.0, 0.33, 0.44)

@export var start_spawn_interval: float = 0.85
@export var min_spawn_interval: float = 0.30
@export var interval_step: float = 0.025
@export var start_lives: int = 3
@export var bomb_chance_start: float = 0.15
@export var bomb_chance_max: float = 0.45

@onready var _world: Node2D = $World
@onready var _orbs: Node2D = $World/Orbs
@onready var _effects: Node2D = $World/Effects
@onready var _player: CharacterBody2D = $World/Player
@onready var _spawner: Timer = $SpawnTimer
@onready var _score_label: Label = $HUD/Root/Score
@onready var _lives_label: Label = $HUD/Root/Lives
@onready var _overlay: Control = $HUD/Root/Overlay
@onready var _final_score: Label = $HUD/Root/Overlay/Panel/FinalScore

var _score := 0
var _lives := 0
var _playing := true


func _ready() -> void:
	_lives = start_lives
	_refresh_hud()
	_spawner.timeout.connect(_spawn_orb)
	_spawner.start(start_spawn_interval)


func _unhandled_input(event: InputEvent) -> void:
	if not _playing and event.is_action_pressed("restart"):
		get_tree().reload_current_scene()


func _spawn_orb() -> void:
	if not _playing:
		return

	var orb := ORB_SCENE.instantiate()
	orb.kind = ORB_SCRIPT.Kind.BOMB if randf() < _bomb_chance() else ORB_SCRIPT.Kind.CRYSTAL
	orb.fall_speed = randf_range(160.0, 230.0) + _score * 2.0

	var rect := get_viewport_rect()
	var margin := 70.0
	orb.position = Vector2(
		randf_range(rect.position.x + margin, rect.end.x - margin),
		rect.position.y - 50.0
	)

	orb.picked_up.connect(_on_orb_picked_up)
	_orbs.add_child(orb)
	_spawner.start(_spawn_interval())


func _spawn_interval() -> float:
	return maxf(min_spawn_interval, start_spawn_interval - _score * interval_step)


func _bomb_chance() -> float:
	return minf(bomb_chance_max, bomb_chance_start + _score * 0.01)


func _on_orb_picked_up(orb) -> void:
	if _playing:
		if orb.is_bomb():
			_hit(orb.global_position)
		else:
			_score += 1
			_burst(orb.global_position, CRYSTAL_TINT)
			_bump(_score_label)
			_refresh_hud()
	orb.queue_free()


func _hit(at: Vector2) -> void:
	_lives -= 1
	_burst(at, BOMB_TINT)
	_shake()
	_refresh_hud()
	if _lives <= 0:
		_game_over()


func _game_over() -> void:
	_playing = false
	_spawner.stop()

	for orb in _orbs.get_children():
		orb.queue_free()

	_player.set_physics_process(false)
	_player.velocity = Vector2.ZERO

	_final_score.text = "Score: %d" % _score
	_overlay.modulate.a = 0.0
	_overlay.visible = true
	create_tween().tween_property(_overlay, "modulate:a", 1.0, 0.35)


func _refresh_hud() -> void:
	_score_label.text = "SCORE  %d" % _score
	var pips := ""
	for i in range(start_lives):
		pips += "• " if i < _lives else "· "
	_lives_label.text = pips.strip_edges()


func _burst(at: Vector2, tint: Color) -> void:
	var burst := BURST_SCENE.instantiate()
	burst.position = at
	burst.color = tint
	_effects.add_child(burst)


func _bump(node: Control) -> void:
	node.scale = Vector2(1.18, 1.18)
	create_tween().tween_property(node, "scale", Vector2.ONE, 0.28) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func _shake() -> void:
	var t := create_tween()
	t.tween_property(_world, "position", Vector2(9, -4), 0.03)
	t.tween_property(_world, "position", Vector2(-7, 3), 0.04)
	t.tween_property(_world, "position", Vector2(4, 2), 0.04)
	t.tween_property(_world, "position", Vector2.ZERO, 0.06)
