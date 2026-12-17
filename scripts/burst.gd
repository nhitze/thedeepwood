extends CPUParticles2D

# One-shot puff, cleans itself up after the last particle dies.


func _ready() -> void:
	emitting = true
	await get_tree().create_timer(lifetime + 0.2).timeout
	queue_free()
