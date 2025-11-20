extends CharacterBody2D

@export var player = null

const SPEED = 300.0


func _physics_process(delta: float) -> void:
	
	move_and_slide()
