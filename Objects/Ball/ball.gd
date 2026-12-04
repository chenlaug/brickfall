class_name Ball extends CharacterBody2D

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var line_2d: Line2D = $Line2D

@export var startSpeed: float = 400.0
@export var maxSpeed: float = 800.0
@export var speedStep: float = 15.0
@export var damage: int = 1

var speed: float:
	set(value):
		speed = clamp(value, startSpeed, maxSpeed)
	get:
		return speed

var direction: Vector2 = Vector2.UP
var isLaunched: bool = false
var paddle: Paddle = null

const PADDLE_OFFSET: Vector2 = Vector2(0, -20)
const MIN_VERTICAL: float = 0.3

func _physics_process(delta: float) -> void:
	if not isLaunched:
		global_position = paddle.global_position + PADDLE_OFFSET
	_move(delta)

func _move(delta: float):
	var collision: = move_and_collide(direction * speed * delta)
	if collision:
		_on_collision(collision)

func _on_collision(collision: KinematicCollision2D) -> void:
	var object := collision.get_collider()
	if object is Paddle and collision.get_normal().y < 0:
		_bounce_on_paddle(object)
		object.animation()
	else:
		direction = direction.bounce(collision.get_normal())
		if object is Brick:
			object.take_hit(damage)
			speed += speedStep
	_fix_direction()


func _bounce_on_paddle(target: Paddle) -> void:
	var offset := (global_position.x - target.global_position.x) / target.getHalfWidth()
	offset = clamp(offset, -1.0, 1.0)
	direction = Vector2(offset, -1.0).normalized()

func _fix_direction() -> void:
	if abs(direction.y) < MIN_VERTICAL:
		if direction.y > 0:
			direction.y = MIN_VERTICAL
		else:
			direction.y = -MIN_VERTICAL
		direction = direction.normalized()

func launch():
	line_2d.visible = true
	isLaunched = true
	speed = startSpeed
	direction = Vector2(randf_range(-0.5, 0.5), -1.0).normalized()

func attach_to(target: Paddle):
	paddle = target
	line_2d.visible = false
	isLaunched = false

func _draw() -> void:
	draw_circle(Vector2.ZERO, collision_shape_2d.shape.radius, Color.CADET_BLUE)
