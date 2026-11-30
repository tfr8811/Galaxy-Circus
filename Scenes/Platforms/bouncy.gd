extends Node2D
var default_pos
@export var speed = 10
var crashed = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	default_pos = self.get_position()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if !crashed:
		position = lerp(position, Vector2.ZERO, delta)
		if (position.distance_to(Vector2.ZERO) < 11.0):
			crashed = true
	else:
		position.x = move_toward(position.x, default_pos.x, speed * delta)
		position.y = move_toward(position.y, default_pos.y, speed * delta)
		if (position.distance_to(default_pos) < 0.1):
			crashed = false
