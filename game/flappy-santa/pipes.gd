extends Sprite2D

var speed = 100.0
var spawn_timer = 0.0
var spawn_interval = 2.0
var is_original = true

func _ready() -> void:
	add_to_group("pipes")

func _process(delta: float) -> void:
	if is_original:
		spawn_timer += delta
		if spawn_timer >= spawn_interval:
			spawn_timer = 0.0
			var clone = duplicate()
			clone.is_original = false
			clone.position.x = 340.0
			clone.position.y = randf_range(-450.0, -190.0)
			get_parent().add_child(clone)
	else:
		position.x -= speed * delta
		if position.x <= -300.0:
			queue_free()

func stop_moving() -> void:
	set_process(false)
