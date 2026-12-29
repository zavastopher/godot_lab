extends Node2D

var clicks := 0

@onready var counter: Label = $Counter

func _on_click_me_pressed() -> void:
	clicks += 1
	counter.text = "Clicks: %d" % clicks
