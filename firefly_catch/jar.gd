extends Sprite2D


@export var speed := 400.0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var direction := Input.get_vector("move_left","move_right","move_up","move_down")
	position += direction * speed * delta
	position = position.clamp(Vector2.ZERO, get_viewport_rect().size)
