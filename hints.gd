class_name Hints
extends Resource

@export_group("Movement")
@export_range(0.0, 1000.0, 10.0, "suffix:px/s") var speed := 200.0
@export_enum("Calm", "Lively", "Frantic") var mood := 0
@export_group("Look")
@export_color_no_alpha var tint := Color.WHITE
@export_multiline var note := ""
@export_file("*.tres") var style_path := ""
