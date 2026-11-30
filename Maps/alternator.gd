extends Node2D
@export var speed = -0.2
var range = PI/4

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	self.rotate(speed * delta)
	if abs(self.rotation) > range:
		speed *= -1
		self.rotate(speed * delta)
