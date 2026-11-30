extends Node2D
@export var speed = -0.2

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	self.rotate(speed * delta)
