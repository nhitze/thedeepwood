extends Node2D

@onready var player: CharacterBody2D = $Player
@onready var spawn: Marker2D = $Spawn
@onready var prompt: Label = $HUD/Prompt
@onready var map_overlay: ColorRect = $HUD/MapOverlay
@onready var em_glow: Polygon2D = $EmGlow
@onready var em_glow_outer: Polygon2D = $EmGlowOuter
@onready var em_body: Polygon2D = $Em
@onready var interact_zone: Area2D = $InteractZone

var near_interact: bool = false
var found_em: bool = false
var t: float = 0.0


func _ready() -> void:
	player.global_position = spawn.global_position
	interact_zone.body_entered.connect(func(b): if b == player: near_interact = true)
	interact_zone.body_exited.connect(func(b): if b == player: near_interact = false)
	_update_prompt()


func _physics_process(delta: float) -> void:
	t += delta
	# Em pulses brighter as the player approaches the right side of the intro.
	var dist: float = absf(player.global_position.x - em_body.global_position.x)
	var closeness: float = clampf(1.0 - dist / 520.0, 0.0, 1.0)
	var pulse: float = 0.75 + 0.25 * sin(t * 3.0)
	var glow_alpha: float = (0.06 + closeness * 0.28) * pulse
	em_glow.modulate = Color(1.0, 0.92, 0.62, glow_alpha)
	var s: float = 0.6 + closeness * 1.1 + (pulse - 0.75) * 0.2
	em_glow.scale = Vector2(s, s)
	em_glow_outer.modulate = Color(1.0, 0.88, 0.55, glow_alpha * 0.55)
	em_glow_outer.scale = Vector2(s * 1.15, s * 1.15)
	em_body.modulate.a = 0.35 + closeness * 0.65
	em_body.position.y = 520.0 + sin(t * 2.4) * 4.0
	em_glow.position = em_body.position
	em_glow_outer.position = em_body.position

	if Input.is_action_just_pressed("restart"):
		_reset()
	if Input.is_action_just_pressed("map"):
		map_overlay.visible = not map_overlay.visible
	if Input.is_action_just_pressed("interact") and near_interact and not found_em:
		found_em = true
		_update_prompt()

	_update_prompt()


func _update_prompt() -> void:
	if found_em:
		prompt.text = "Em: found. (prototype)  ·  R reset"
	elif near_interact:
		prompt.text = "E: reach toward the light"
	else:
		prompt.text = ""


func _reset() -> void:
	player.global_position = spawn.global_position
	player.velocity = Vector2.ZERO
	found_em = false
	map_overlay.visible = false
	_update_prompt()
