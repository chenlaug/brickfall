class_name Hud extends CanvasLayer

@onready var score_label: Label = $Control/VBoxContainer/score_label
@onready var lives_label: Label = $Control/VBoxContainer/lives_label
@onready var bricks_left_label: Label = $Control/VBoxContainer/bricks_left_label
@onready var message_label: Label = $Control/message_label
@onready var v_box_container: VBoxContainer = $Control/VBoxContainer

func update_score(value: int):
	score_label.text = "Score : %d" % value

func update_lives(value: int):
	lives_label.text = "Vies : %d" % value

func update_bricks(value: int):
	bricks_left_label.text = "Bricks left : %d" % value

func update_message(txt: String):
	message_label.text = txt

func show_message():
	message_label.visible = true

func show_container():
	v_box_container.visible = true

func hide_Message():
	message_label.visible = false

func hide_container():
	v_box_container.visible = false
