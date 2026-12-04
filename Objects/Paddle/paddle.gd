class_name Paddle extends CharacterBody2D

@export var speed: float = 600.0
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
var startPosition: Vector2 

func _ready() -> void:
	startPosition = position

func _physics_process(delta: float) -> void:
	var dir: float = Input.get_axis("left","right")
	position.x += dir * speed * delta
	_clamp_to_screen()

func _clamp_to_screen() -> void:
	var view: Rect2 = get_canvas_transform().affine_inverse() * get_viewport_rect()
	var half_width: float = getHalfWidth()
	global_position.x = clamp(global_position.x, view.position.x + half_width, view.end.x - half_width)
	
func getHalfWidth() -> float:
	return collision_shape_2d.shape.size.x / 2.0

func reset() -> void:
	position = startPosition

func animation():
	var tween: Tween = create_tween()
	tween.tween_property($Visual, "scale", Vector2(1.2, 0.7), 0.08)
	tween.tween_property($Visual, "scale", Vector2.ONE, 0.15)
