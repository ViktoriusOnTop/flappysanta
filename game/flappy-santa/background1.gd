extends Sprite2D

var speed = 10.0
var start_x = 0.0

func _ready():
	start_x = position.x

func _process(delta):
	position.x -= speed * delta
	if position.x <= start_x - 576.0:
		position.x += 1152.0

func stop_scrolling():
	set_process(false)
