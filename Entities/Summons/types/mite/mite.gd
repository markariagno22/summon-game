extends SummonBase
@onready var anim_mite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	super._ready()
	print("mite ready")
	
func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if (Input.is_action_pressed("down") || Input.is_action_pressed("right") || Input.is_action_pressed("left") || Input.is_action_pressed("up")) :
		anim_mite.play("run")
	else :
		anim_mite.play("idle")
