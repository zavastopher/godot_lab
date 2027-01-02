extends Node2D

const FIREFLY_SCENE := preload("res://firefly_catch/firefly.tscn")
const CATCH_DISTANCE := 48.0

var score := 0

@onready var jar : Sprite2D = $Jar
@onready var spawn_timer : Timer = $SpawnTimer
@onready var round_timer : Timer = $RoundTimer
@onready var score_label : Label = %Score
@onready var time_label : Label = %TimeLeft

func _ready() -> void:
	spawn_timer.timeout.connect(_spawn_firefly)
	round_timer.timeout.connect(_on_round_over)

func _process(delta: float) -> void:
	time_label.text = "Time: %d" % ceili(round_timer.time_left)
	for firefly in get_tree().get_nodes_in_group("fireflies"):
		if jar.position.distance_to(firefly.position) < CATCH_DISTANCE:
			firefly.catch()


func _spawn_firefly() -> void:
	var firefly := FIREFLY_SCENE.instantiate()
	var screen := get_viewport_rect().size
	firefly.position = Vector2(randf_range(0.0, screen.x), randf_range(0.0, screen.y))
	firefly.caught.connect(_on_firefly_caught)
	add_child(firefly)


func _on_firefly_caught() -> void:
	score += 1
	score_label.text = "Fireflies: %d" % score


func _on_round_over() -> void:
	spawn_timer.stop()
	get_tree().call_group("fireflies", "queue_free")
	time_label.text = "Time's Up!"
	set_process(false)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("restart"):
		get_tree().reload_current_scene()
