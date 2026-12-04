class_name StrongBrick extends Brick

@export var health_colors: Array[Color]

func _ready() -> void:
	super()

func _update_visual() -> void:
	match health:
		3: visual.color = health_colors[0]
		2: visual.color = health_colors[1]
		1: visual.color = health_colors[2]
