extends CharacterBody2D
## Movement-feel prototype. Numbers are tuning knobs, not spec-locked.

@export var walk_speed: float = 170.0
@export var run_speed: float = 290.0
@export var acceleration: float = 1900.0
@export var friction: float = 2400.0
@export var turn_boost: float = 3400.0
@export var air_acceleration: float = 1500.0
@export var air_friction: float = 420.0
@export var gravity: float = 1600.0
@export var apex_gravity_scale: float = 0.55
@export var apex_velocity_window: float = 90.0
@export var jump_velocity: float = -560.0
@export var terminal_fall: float = 920.0
@export var coyote_time: float = 0.12
@export var jump_buffer: float = 0.12
@export var glide_fall_speed: float = 150.0
@export var glide_drift_speed: float = 270.0
@export var glide_gravity_scale: float = 0.35

var coyote_left: float = 0.0
var buffer_left: float = 0.0
var jumping: bool = false
var crouching: bool = false
var gliding: bool = false
var was_on_floor: bool = false
var land_squash: float = 0.0
var bob_t: float = 0.0

@onready var stand_shape: CollisionShape2D = $StandShape
@onready var crouch_shape: CollisionShape2D = $CrouchShape
@onready var head_check: RayCast2D = $HeadCheck
@onready var body: Polygon2D = $Body
@onready var wing: Polygon2D = get_node_or_null("Body/Wing")
@onready var label: Label = get_node_or_null("../HUD/State")


func _physics_process(delta: float) -> void:
	var on_floor_now := is_on_floor()
	if on_floor_now and not was_on_floor:
		land_squash = 0.16
	if on_floor_now:
		coyote_left = coyote_time
		jumping = false
		gliding = false
	else:
		coyote_left = maxf(coyote_left - delta, 0.0)

	if Input.is_action_just_pressed("jump"):
		buffer_left = jump_buffer
	else:
		buffer_left = maxf(buffer_left - delta, 0.0)

	var want_crouch := Input.is_action_pressed("crouch") and on_floor_now
	_set_crouch(want_crouch)

	# Glide: hold Jump while airborne and moving downward/past apex. No glide while crouching.
	gliding = (
		not on_floor_now
		and not crouching
		and Input.is_action_pressed("jump")
		and velocity.y > -40.0
		and coyote_left <= 0.0
	)

	var dir := Input.get_axis("move_left", "move_right")
	var max_speed := walk_speed
	if Input.is_action_pressed("run") and not crouching:
		max_speed = run_speed
	if crouching:
		max_speed = walk_speed * 0.55
	if gliding:
		max_speed = maxf(max_speed, glide_drift_speed)

	var target := dir * max_speed
	var accel := acceleration if on_floor_now else air_acceleration
	var decel := friction if on_floor_now else air_friction
	var rate := accel if absf(target) > 0.01 else decel
	# Snappier turnaround.
	if on_floor_now and absf(target) > 0.01 and signf(target) != signf(velocity.x) and absf(velocity.x) > 10.0:
		rate = turn_boost
	velocity.x = move_toward(velocity.x, target, rate * delta)

	if not on_floor_now:
		var g := gravity
		if gliding:
			# Ease into glide so it feels like catching air, not hitting a brake.
			velocity.y = move_toward(velocity.y, glide_fall_speed, gravity * glide_gravity_scale * delta)
		else:
			if absf(velocity.y) < apex_velocity_window:
				g *= apex_gravity_scale
			velocity.y = minf(velocity.y + g * delta, terminal_fall)

	# Jump: consume buffer + coyote.
	if buffer_left > 0.0 and coyote_left > 0.0 and not crouching:
		velocity.y = jump_velocity
		jumping = true
		gliding = false
		buffer_left = 0.0
		coyote_left = 0.0
		land_squash = 0.0

	# Variable jump: release early cuts upward speed.
	if jumping and Input.is_action_just_released("jump") and velocity.y < 0.0:
		velocity.y *= 0.45
		jumping = false

	move_and_slide()
	land_squash = maxf(land_squash - delta * 1.2, 0.0)
	was_on_floor = on_floor_now
	_update_visual(dir, delta, on_floor_now)
	_update_label(dir, max_speed)


func _set_crouch(want: bool) -> void:
	if want:
		crouching = true
	elif crouching and not head_check.is_colliding():
		crouching = false
	stand_shape.disabled = crouching
	crouch_shape.disabled = not crouching


func _update_visual(dir: float, delta: float, on_floor_now: bool) -> void:
	if absf(dir) > 0.01:
		body.scale.x = -1.0 if dir < 0.0 else 1.0

	var moving := on_floor_now and absf(velocity.x) > 18.0 and not crouching
	if moving:
		bob_t += delta * (10.0 if absf(velocity.x) > walk_speed + 20.0 else 7.0)
	else:
		bob_t = lerpf(bob_t, 0.0, delta * 8.0)

	var bob := sin(bob_t) * (1.8 if moving else 0.0)
	var squash := land_squash
	var sy := (0.58 if crouching else 1.0) - squash * 0.35
	var sx := (1.0 if crouching else 1.0) + squash * 0.25
	body.scale.y = sy
	body.position.y = (10.0 if crouching else 0.0) + bob + squash * 5.0
	# preserve facing on x, apply squash
	var facing := -1.0 if body.scale.x < 0.0 else 1.0
	body.scale.x = facing * sx

	if wing != null:
		wing.visible = gliding
		wing.rotation = -0.18 + sin(Time.get_ticks_msec() * 0.012) * 0.04 if gliding else 0.0


func _update_label(dir: float, max_speed: float) -> void:
	if label == null:
		return
	var state := "air"
	if is_on_floor():
		if crouching:
			state = "crouch"
		elif absf(velocity.x) > 10.0:
			state = "run" if max_speed > walk_speed + 1.0 else "walk"
		else:
			state = "idle"
	elif gliding:
		state = "glide"
	label.text = "state: %s  vx: %.0f  vy: %.0f\nA/D move  Space jump (hold in air = glide)  Shift run  Ctrl crouch  E interact  R reset" % [state, velocity.x, velocity.y]
