class_name DrifterStyle
extends Resource

@export var color := Color.WHITE
@export_range(0.0, 1000.0, 10.0) var speed := 200.0
@export_range(0.25, 3.0, 0.05) var size := 1.0
@export var texture : Texture2D

func describe() -> String:
	return "This drifter is a %s %s that is of size %.1f and goes %.1f px/s" % [str(color), resource_name, size, speed]
