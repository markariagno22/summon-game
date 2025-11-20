extends Camera2D
class_name CameraController2D

@export var target: Node2D
@export var smooth_speed := 7

func _process(delta):
	if not target:
		return
	# Smooth follow
	global_position = global_position.lerp(target.global_position, delta * smooth_speed)
