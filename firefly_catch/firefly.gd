extends Sprite2D

signal caught

@export var speed := 120.0

var direction := Vector2.RIGHT.rotated(randf() * TAU)

func _ready() -> void:
	add_to_group("fireflies")


func _process(delta: float) -> void:
	position += direction * speed * delta
	var screen := get_viewport_rect().size
	if position.x < 0.0  or position.x > screen.x:
		direction.x = -direction.x
	if position.y < 0.0 or position.y > screen.y:
		direction.y = -direction.y
	position = position.clamp(Vector2.ZERO, screen)


func catch() -> void:
	caught.emit()
	queue_free()
