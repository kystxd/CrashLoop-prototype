extends Node

var move_dir = Vector2.ZERO
var jump_pressed = false
var m1_pressed = false
var e_pressed = false 

func _process(delta):
	move_dir.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	move_dir.y = Input.get_action_strength("ui_down")- Input.get_action_strength("ui_up")
	move_dir = move_dir.normalized()
	
	jump_pressed = Input.is_action_just_pressed("jump")
	m1_pressed = Input.is_action_just_pressed("attack")
	e_pressed = Input.is_action_just_pressed("ability_e")
