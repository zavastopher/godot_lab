extends Sprite2D

@export var speed := 400.0

func _process(delta: float) -> void:
	position = position.lerp(get_global_mouse_position(), 10.0 * delta)
	#var direction := Input.get_vector("move_left","move_right","move_up","move_down")
	#position += direction * speed * delta
	#if Input.is_action_just_pressed("dash"):
		#position += direction * 120.0


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("restart"):
		position = get_viewport_rect().size / 2
	elif event is InputEventMouseButton and event.pressed:
		position = event.position
