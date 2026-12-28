extends Sprite2D

@export var speed := 200.0
@onready var speedo: Label = $Speedo

var direction := Vector2(1,1).normalized()

func _process(delta: float) -> void:
	position += direction * speed * delta
	var screen := get_viewport_rect().size
	if position.x < 0.0 or position.x > screen.x:
		direction.x = -direction.x
		position.x = clampf(position.x, 0.0, screen.x)
	if position.y < 0.0 or position.y > screen.y:
		direction.y = -direction.y
		position.y = clampf(position.y, 0.0, screen.y)
	speedo.text = "%d px/s" % speed
	
