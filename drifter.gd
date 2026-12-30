extends Sprite2D

signal bounced(count: int)

var bounces := 0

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
		bounce()
	if position.y < 0.0 or position.y > screen.y:
		direction.y = -direction.y
		position.y = clampf(position.y, 0.0, screen.y)
		bounce()
	
	speedo.text = "%d px/s" % speed
	
func bounce() -> void:
	bounces += 1
	bounced.emit(bounces)

func freeze() -> void:
	speed = 0.0
	spin_speed = 0.0
