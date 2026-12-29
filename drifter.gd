extends Sprite2D

@export var spin_speed := 200.0
@export var speed := 200.0
@onready var speedo: Label = $Speedo

var direction := Vector2(randf_range(-1.0,1.0),randf_range(-1.0,1.0)).normalized()

func _process(delta: float) -> void:
	position += direction * speed * delta
	rotation += 2.0 * delta * spin_speed
	var screen := get_viewport_rect().size
	if position.x < 0.0 or position.x > screen.x:
		direction.x = -direction.x
		position.x = clampf(position.x, 0.0, screen.x)
	if position.y < 0.0 or position.y > screen.y:
		direction.y = -direction.y
		position.y = clampf(position.y, 0.0, screen.y)
	
	speedo.text = "%d px/s" % speed
	
