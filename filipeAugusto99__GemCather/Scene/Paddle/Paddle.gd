extends Area2D

class_name Paddle

const SPEED: float = 360.0

func _ready() -> void:
	pass
	
func _process(delta: float) -> void:
	#if Input.is_action_pressed('move_left') == true:
	#	position.x -= SPEED * delta
	#elif Input.is_action_pressed('move_right') == true:
	#	position.x += SPEED * delta
	
	var movement: float = Input.get_axis('move_left', 'move_right')
	position.x += SPEED * delta * movement
		
	position.x = clampf(
		position.x,
		Game.get_vpr().position.x + 34,
		Game.get_vpr().end.x - 34
	)

func _on_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	print('collision', body)
