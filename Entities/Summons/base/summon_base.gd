extends CharacterBody2D
class_name SummonBase

@export var move_speed: float = 200.0
@export var orbit_distance: float = 48.0
@export var orbit_speed: float = 0.0   # radians/sec

var player: Node2D
var orbit_index: int = 0   # SummonManager will assign this (0,1,2,...)
var num_summons: int = 1

var target_position: Vector2

enum State {
	IDLE,
	ATTACK,
	DEFEND,
	RETURN
}

func _ready() -> void:
	#if not player:
		#player = get_tree().get_first_node_in_group("player")
	pass

func _physics_process(delta: float) -> void:
	if not player:
		return
	
	_update_position(delta)
	
	# Smoothly move toward target_position
	var dir = target_position - global_position
	var distance = dir.length()
	
	if distance < 5.0:
		global_position = target_position  # snap when close
	else:
		global_position += dir.normalized() * move_speed * delta

func set_orbit_index(i: int) -> void:
	orbit_index = i

func set_num_summons(count: int) -> void:
	num_summons = max(count, 1)


func _update_position(delta: float) -> void:
	if not player:
		return

	var angle = orbit_index * (TAU / num_summons)
	target_position = player.global_position + Vector2(cos(angle), sin(angle)) * orbit_distance

func _orbit_player(delta: float) -> void:
	# Calculate the angle for this summon in the orbit.
	# Each summon gets evenly spaced around the player.
	var base_angle = Time.get_ticks_msec() / 1000.0 * orbit_speed
	var offset_angle = orbit_index * (TAU / num_summons)   # assuming max 10 summons; adjust as needed

	var angle = base_angle + offset_angle

	# Where the summon *should* be
	var target_pos = player.global_position + Vector2(cos(angle), sin(angle)) * orbit_distance

	# Move toward the target orbit position
	var dir = (target_pos - global_position).normalized()
	velocity = dir * move_speed

	move_and_slide()
