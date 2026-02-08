extends CharacterBody2D

@onready var raycast = $RayCast2D
@onready var friendly_ray_cast = $FriendlyRC

@export var unit_type: GameConstants.UnitType

var SPEED = 100


func _ready():
	raycast.detectedTest.connect(_on_raycast_detectedTest)
	friendly_ray_cast.friendly_unit_detected.connect(_on_raycast_detectedTest())
	
	# change direction of movement to right -> left if starting on right
	# flip raycast detection
	if unit_type == GameConstants.UnitType.RIGHT:
		setup_right()
		
func _physics_process(delta: float) -> void:
	position.x += SPEED * delta

# stop on signal
func _on_raycast_detectedTest():
	SPEED = 0

func setup_right():
	$ColorRect.color = Color(1.0, 1.0, 1.0, 1.0)
	collision_layer = 3 # default 2
	SPEED *= -1 # default 1
	raycast.target_position = Vector2(-50, 0) # default +50
	raycast.collision_mask = 2 # detect enemies
	raycast.friendly_unit_layer = 3 # right unit collision layer (default 2)
	
	friendly_ray_cast.target_position = Vector2(-10, 0) # default +50
	friendly_ray_cast.collision_mask = 2 # detect enemies
	friendly_ray_cast.friendly_unit_layer = 3 
