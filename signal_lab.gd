extends Node2D

const DRIFTER_SCENE := preload("res://drifter/drifter.tscn")

var clicks := 0
var seconds := 0

@onready var counter: Label = $HBoxContainer/Counter
@onready var ticker: Timer = $Ticker
@onready var status: Label = %Status
@export var wait_time := 2.0
@export var styles : Array[DrifterStyle] = []

func _ready() -> void:
	shuffle_styles()
	ticker.timeout.connect(_on_ticker_timeout)
	var drifter_count := 0
	for drifter in get_tree().get_nodes_in_group("drifters"):
		drifter_count += 1
		drifter.bounced.connect(_on_drifter_bounced.bind(drifter_count))
		drifter.stopped.connect(_on_drifter_stopped)
	counter.text = "Get Ready..."
	await get_tree().create_timer(wait_time).timeout
	counter.text = "Go! Clicks: %d" % clicks

func _on_drifter_bounced(count: int, drifter_count: int) -> void:
	print("bounced, drifter no. %d" % drifter_count)
	status.text = "A drifter has bounced %d times" % count

func _on_drifter_stopped() -> void:
	if get_tree().get_nodes_in_group("drifters").all(_is_frozen):
		counter.text = "All Frozen!"

func _is_frozen(drifter: Object) -> bool:
	return drifter.speed <= 0.0

func _on_ticker_timeout() -> void:
	seconds += 1
	status.text = "Running for %d s" % seconds

func _on_click_me_pressed() -> void:
	clicks += 1
	counter.text = "Clicks: %d" % clicks

func _on_freeze_all_pressed() -> void:
	get_tree().call_group("drifters","freeze")


func _on_thaw_all_pressed() -> void:
	get_tree().call_group("drifters","thaw")
	counter.text = "Clixks: %d" % clicks


func _on_add_drifter_pressed() -> void:
	spawn_drifter(get_viewport_rect().size / 2)

func spawn_drifter(at: Vector2) -> void:
	var drifter := DRIFTER_SCENE.instantiate()
	drifter.position = at
	var picked : DrifterStyle= styles.pick_random()
	drifter.modulate = picked.color
	drifter.speed = picked.speed
	add_child(drifter)
	drifter.bounced.connect(_on_drifter_bounced)

func shuffle_styles() -> void:
	if styles.is_empty():
		return
	for drifter in get_tree().get_nodes_in_group("drifters"):
		var picked : DrifterStyle = styles.pick_random()
		drifter.modulate = picked.color
		drifter.speed = picked.speed
		#print(drifter.style.describe())
		print(picked.describe())
