extends Sprite2D

const ICON := preload("res://drifter/180px-Normal_Drifter.png")

signal bounced(count: int)
signal speed_changed(new_speed: float)
signal stopped()

var bounces := 0

@export var style: DrifterStyle
@export var spin_speed := 200.0
@export var speed := 200.0:
	set(value):
		speed = value
		speed_changed.emit(value)
		if speed <= 0.0:
			stopped.emit()
@onready var speedo: Label = $Speedo

var direction := Vector2(randf_range(-1.0,1.0),randf_range(-1.0,1.0)).normalized()

func _ready() -> void:
	if style:
		modulate = style.color
		scale = Vector2.ONE * style.size
		speed = style.speed
	speed_changed.connect(_on_speed_changed)
	_on_speed_changed(speed)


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

func bounce() -> void:
	bounces += 1
	bounced.emit(bounces)

func freeze() -> void:
	speed = 0.0
	spin_speed = 0.0

func thaw() -> void:
	speed = randf_range(1.0,1000.0)
	spin_speed = randf_range(1.0,10.0)

func _on_speed_changed(new_speed: float) -> void:
	speedo.text = "%d px/s" % new_speed

func swap_texture(path: String) -> void:
	texture = load(path)
