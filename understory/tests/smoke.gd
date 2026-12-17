extends Node2D

@onready var proto: Node2D = $Proto


func _ready() -> void:
	await get_tree().process_frame
	await get_tree().process_frame
	var player := proto.get_node("Player")
	var start_x := player.global_position.x
	# simulate move right for some frames
	Input.action_press("move_right")
	for i in 30:
		await get_tree().physics_frame
	Input.action_release("move_right")
	var moved := player.global_position.x > start_x + 10.0

	# simulate jump
	var before_y := player.global_position.y
	Input.action_press("jump")
	await get_tree().physics_frame
	Input.action_release("jump")
	for i in 10:
		await get_tree().physics_frame
	var jumped := player.global_position.y < before_y - 5.0 or player.velocity.y < 0.0

	if moved and jumped:
		print("SMOKE PASS")
	else:
		print("SMOKE FAIL moved=%s jumped=%s vx=%.2f vy=%.2f" % [moved, jumped, player.velocity.x, player.velocity.y])
	get_tree().quit()
