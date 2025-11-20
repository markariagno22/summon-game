extends CharacterBody2D

@export var speed = 300

#signal summon_ally(summon_type: int)

func _physics_process(delta: float) -> void:
	
	if (Input.is_action_just_pressed("summon")) :
		$SummonManager.spawn_summon(randi() & 1)
		
		
	
	var dir = Input.get_vector("left", "right", "up", "down")
	
	if dir :
		velocity = dir * speed
	else :
		velocity.x = 0
		velocity.y = 0 
	move_and_slide()
