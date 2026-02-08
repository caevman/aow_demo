extends RayCast2D

const LEFT_UNIT_LAYER = 2
const RIGHT_UNIT_LAYER = 3

signal friendly_unit_detected()
var was_colliding := false
@export var friendly_unit_layer = 2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var now_colliding = is_colliding()
	
	if now_colliding and not was_colliding:
		var collider = get_collider()
		print('CONTACT');
		friendly_unit_detected.emit()
		if collider.collision_layer == friendly_unit_layer:
			print('HIT FRIEND')
		else: 
			print('HIT ENEMY')
		
	was_colliding = now_colliding
