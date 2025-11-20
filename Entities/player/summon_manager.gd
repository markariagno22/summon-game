extends Node

@onready var character: CharacterBody2D = $".."

@export var summon_scenes: Array[PackedScene] = []   # multiple types
@export var max_summons: int = 5
var num_summons = 0
var player: Node2D
var active_summons: Array = []

func _ready():
	player = get_parent()
	#character.connect("summon_ally", Callable(self, "_on_summon_ally"))

func update_orbit_indices():
	var count = active_summons.size()

	for i in range(count):
		active_summons[i].set_orbit_index(i)
		active_summons[i].set_num_summons(count)

func spawn_summon(type_index: int):
	if (num_summons >= max_summons) :
		return
	if type_index < 0 or type_index >= summon_scenes.size():
		push_error("Invalid summon type.")
		return

	var scene = summon_scenes[type_index]
	var summon = scene.instantiate()
	
	summon.set_orbit_index(num_summons)
	num_summons += 1
	summon.set_num_summons(num_summons)
	
	add_child(summon)
	active_summons.append(summon)
	update_orbit_indices()
	summon.player = player     # sends player to the summon
	summon.position = player.global_position

func _on_summon_ally(type_index: int):
	spawn_summon(type_index)
	print("signal to summon sent")
