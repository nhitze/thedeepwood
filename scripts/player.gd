class_name Player
extends CharacterBody2D

@export var speed: float = 430.0
@export var acceleration: float = 2600.0
@export var friction: float = 2000.0
@export var tilt: float = 0.20
@export var padding: float = 26.0


func _physics_process(delta: float) -> void:
	var wish := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var rate := acceleration if wish != Vector2.ZERO else friction

	velocity = velocity.move_toward(wish * speed, rate * delta)
	move_and_slide()
	_keep_on_screen()

	# Bank into the movement direction. Cheap "juice" for one extra line.
	rotation = lerp_angle(rotation, wish.x * tilt, 1.0 - exp(-10.0 * delta))


func _keep_on_screen() -> void:
	var rect := get_viewport_rect()
	var min_corner := rect.position + Vector2(padding, padding)
	var max_corner := rect.end - Vector2(padding, padding)
	global_position = global_position.clamp(min_corner, max_corner)
