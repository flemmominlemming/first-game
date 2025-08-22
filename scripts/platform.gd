extends AnimatableBody2D
const SPEED = 120.0
var direction = 1
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft






func _process(delta: float) -> void:
	if ray_cast_right.is_colliding():
		direction = -1
	elif ray_cast_left.is_colliding():
		direction = 1
		
	position.x += direction * SPEED * delta
	
		
		
