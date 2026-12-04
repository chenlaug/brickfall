class_name ShakeCamera extends Camera2D

@export var decay: float = 40.0

var strength: float = 0.0

func shake(amount: float):
	strength = amount

func _process(delta: float) -> void:
	strength = move_toward(strength, 0.0, decay * delta)
	offset = Vector2(randf_range(-1, 1), randf_range(-1, 1)) * strength
