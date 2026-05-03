extends KinematicBody2D

var vel=Vector2.ZERO
var speed=50
var flip=false setget set_flip

onready var tween = $Tween
onready var sprite = $Sprite

puppet var puppet_pos = Vector2(0,0) setget set_puppet_pos
puppet var puppet_vel = Vector2.ZERO
puppet var puppet_flip = false

func _process(delta):
	if is_network_master():
		var dir = Input.get_axis("left", "right")
		vel.x=dir
		if not is_on_floor():
			vel.y+=50 * delta
		else:
			if Input.is_action_just_pressed("up"):
				vel.y=-10
		if vel.x != 0:
			flip = vel.x < 0
		sprite.flip_h = flip
		move_and_slide(vel*speed, Vector2.UP)
	else:
		if not tween.is_active():		
			vel.y=puppet_pos.y
			sprite.flip_h = puppet_flip
			move_and_slide(puppet_vel* speed,Vector2.UP)

func set_puppet_pos(new_pos):
	puppet_pos= new_pos
	tween.interpolate_property(self, "global_position", global_position, puppet_pos, 0.1)
	tween.start()
	sprite.flip_h = puppet_flip

func set_flip(value):
	flip = value 
	sprite.flip_h = flip

func _on_network_tick_speed_timeout():
	if is_network_master():
		rset_unreliable("puppet_pos", global_position)
		rset_unreliable("puppet_vel", vel)
		rset_unreliable("puppet_flip", flip)
