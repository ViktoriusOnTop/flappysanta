extends CharacterBody2D

signal died

const ZOOMY_POWER = 0
const BOING_POWAH = -400.0
const DOWNFORCE = 1500.0
const straight = preload("res://assets/flappysantav1.png")
const up = preload("res://assets/flappysantalookup.png")
const down = preload("res://assets/flappysantalookdown.png")
const dead_straight = preload("res://assets/flappysantadead.png")
const dead_up = preload("res://assets/flappysantalookupdead.png")
const dead_down = preload("res://assets/flappysantalookdowndead.png")

var started = false
var alive = true

enum Pointing {UP, DOWN, FORWARD}
var pointing

func _ready() -> void:
	died.connect(get_parent().get_node("Background").stop_scrolling)
	died.connect(get_parent().get_node("Background2").stop_scrolling)

func _physics_process(delta: float) -> void:
	if not alive:
		draw_sprite()
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			get_tree().reload_current_scene()
		return
		
	if not started:
		if Input.is_action_just_pressed("Jump"):
			started = true
			velocity.y = BOING_POWAH
		else:
			pointing = Pointing.FORWARD
			draw_sprite()
			return
		
	if Input.is_action_just_pressed("Jump"):
		velocity.y = BOING_POWAH
		
	velocity.x = ZOOMY_POWER
	velocity.y += DOWNFORCE * delta
	move_and_slide()
	
	if velocity.y < 100:
		pointing = Pointing.UP
		draw_sprite()
	elif velocity.y > 100:
		pointing = Pointing.DOWN
		draw_sprite()
	elif 100 > velocity.y && velocity.y > -100:
		pointing = Pointing.FORWARD
		draw_sprite()
	
	if get_slide_collision_count() > 0:
		die()
	return

func die() -> void:
	alive = false
	died.emit()
	get_tree().call_group("pipes", "stop_moving")
	return

func draw_sprite() -> void:
	if pointing == Pointing.UP:
		if alive == true:
			$Sprite2D.texture = up
		else:
			$Sprite2D.texture = dead_up
	elif pointing == Pointing.DOWN:
		if alive == true:
			$Sprite2D.texture = down
		else:
			$Sprite2D.texture = dead_down
	elif pointing == Pointing.FORWARD:
		if alive == true:
			$Sprite2D.texture = straight
		else:
			$Sprite2D.texture = dead_straight
	return
