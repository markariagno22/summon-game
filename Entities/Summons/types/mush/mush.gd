extends SummonBase
@onready var anim_mush: AnimatedSprite2D = $AnimatedSprite2D

var lastLeft: bool = false

enum Dir {
	RIGHT,
	LEFT,
	UP
}

var idleDir: Dir = Dir.RIGHT

func _ready() -> void:
	super._ready()
	print("mush ready")

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if (Input.is_action_pressed("down")) :
		if (lastLeft) :
			anim_mush.play("run_left")
		else :
			anim_mush.play("run_right")
	elif Input.is_action_pressed("right") :
		anim_mush.play("run_right")
		lastLeft = false
	elif Input.is_action_pressed("left") :
		anim_mush.play("run_left")
		lastLeft = true
	elif Input.is_action_pressed("up") :
		if abs(velocity.x) < .3 :
			anim_mush.play("run_up")
	else :
		anim_mush.play("idle_right")
