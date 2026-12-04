class_name Brick extends StaticBody2D

signal destroyed(points: int)

@export var maxHealth: int = 1
@export var points: int = 10
@export var baseColor: Color
@onready var visual: ColorRect = $Visual
@export var particles_scene: PackedScene

var health: int:
	set(value):
		health = clamp(value, 0, maxHealth)
		if health <= 0:
			_destroy()
		else:
			_update_visual()
	get: return health

func _ready() -> void:
	health = maxHealth
	visual.color = baseColor

func take_hit(damage: int = 1) -> void:
	if not is_queued_for_deletion():
		health -= damage

func _update_visual() -> void:
	visual.color = baseColor

func _destroy() -> void:
	var particles: CPUParticles2D = particles_scene.instantiate()
	particles.emitting = true
	particles.position = position
	particles.color = baseColor
	get_parent().add_child(particles)
	get_tree().create_timer(1.0).timeout.connect(particles.queue_free)
	destroyed.emit(points)
	queue_free()
