extends Node2D

const STARTING_POS_LEFT = 100
const STARTING_POS_RIGHT = 1000

var unit_scene := preload("res://unit/unit.tscn")
#const RightUnitScene := preload("res://unit/unit.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_left_unit()
	spawn_right_unit()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func spawn_left_unit():
	var left_unit := unit_scene.instantiate()
	left_unit.global_position = Vector2(300,600)
	left_unit.unit_type = GameConstants.UnitType.LEFT
	add_child(left_unit)
	
func spawn_right_unit():
	var right_unit := unit_scene.instantiate()
	right_unit.global_position = Vector2(1000,600)
	right_unit.unit_type = GameConstants.UnitType.RIGHT
	add_child(right_unit)
	
	var right_unit2 := unit_scene.instantiate()
	right_unit2.global_position = Vector2(1000,600)
	right_unit2.unit_type = GameConstants.UnitType.RIGHT
	await get_tree().create_timer(2.0).timeout
	add_child(right_unit2)
