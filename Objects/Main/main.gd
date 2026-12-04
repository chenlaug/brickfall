class_name Main extends Node2D

@onready var paddle: Paddle = $Paddle
@onready var ball: Ball = $Ball
@onready var bricks: Node2D = $Bricks
@onready var death_zone: Area2D = $DeathZone
@onready var hud: Hud = $Hud
@onready var main: Main = $"."
@onready var camera_2d: ShakeCamera = $Camera2D

@export var brickScene: PackedScene
@export var strong_brick_scene: PackedScene
@export var columns: int = 10
@export var rows: int = 6
@export var strong_rows: int = 2
@export var brickSize: Vector2 = Vector2(100, 50)
@export var spacing: float = 8.0
@export var grid_origin: Vector2 = Vector2(104, 80)
@export var start_lives: int = 3


var score: int = 0:
	set(value):
		score = value
		hud.update_score(score)

var lives: int:
	set(value):
		lives = clamp(value, 0, start_lives)
		hud.update_lives(lives)

var bricksLeft: int = 0:
	set(value):
		bricksLeft = value
		hud.update_bricks(bricksLeft)

var state: State = State.READY

enum State {
	READY,
	PLAYING,
	GAME_OVER,
	VICTORY
}

func _ready() -> void:
	startGame()
	hud.hide_container()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("action"):
		if state == State.READY:
			state = State.PLAYING
			ball.launch()
			hud.show_container()
			hud.hide_Message()
		elif state == State.VICTORY or state == State.GAME_OVER:
			startGame()

func startGame():
	score = 0
	lives = start_lives
	_build_level()
	_reset_round()
	hud.update_score(score)
	hud.update_lives(lives)
	hud.update_bricks(bricksLeft)

func _build_level() -> void:
	for brick in bricks.get_children():
		brick.queue_free()
	bricksLeft = 0
	for x in columns:
		for y in rows:
			_create_brick(y, x)

func _create_brick(row: int, col: int) -> Brick:
	var brick: Brick
	if row < strong_rows:
		brick = strong_brick_scene.instantiate()
	else:
		brick = brickScene.instantiate()
	brick.position = grid_origin + Vector2(
			col * (brickSize.x + spacing) + brickSize.x / 2.0,
			row * (brickSize.y + spacing) + brickSize.y / 2.0)
	brick.destroyed.connect(_on_brick_destroyed)
	bricks.add_child(brick)
	bricksLeft += 1

	return brick

func _reset_round():
	paddle.set_physics_process(true)
	paddle.reset()
	ball.attach_to(paddle)
	state = State.READY
	hud.update_message("Space to launch !!")

func _on_brick_destroyed(points: int) -> void:
	camera_2d.shake(5.0)
	score += points
	bricksLeft -= 1
	if bricksLeft == 0:
		_win()

func _on_death_zone_body_entered(body: Node2D) -> void:
	if body is Ball and state == State.PLAYING:
		lives -= 1
		if lives == 0:
			_lose()
		else:
			_reset_round()

func _win():
	paddle.set_physics_process(false)
	state = State.VICTORY
	ball.attach_to(paddle)
	hud.show_message()
	hud.hide_container()
	hud.update_message("You won! Press space to play again")

func _lose():
	paddle.set_physics_process(false)
	state = State.GAME_OVER
	ball.attach_to(paddle)
	hud.show_message()
	hud.hide_container()
	hud.update_message("lost… Space to play again")
