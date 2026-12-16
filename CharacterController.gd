extends KinematicBody

onready var input = $Inputhandler
onready var attack_area = $AttackArea
var can_attack = true


var move_speed = 8.0
var jump_force = 9.0
var gravity = 24.0
var abilities = []

var velocity = Vector3.ZERO

func _ready():
	load_character_data("res://GayMe/json/player.json")

func load_character_data(path):
	var file = File.new()
	if not file.file_exists(path):
		print("ERROR: file not exist")
		return
	file.open(path, File.READ)
	var data = JSON.parse(file.get_as_text()).result
	file.close()
	
	if typeof(data) == TYPE_DICTIONARY:
		move_speed = data["stats"]["move_speed"]
		jump_force = data["stats"]["jump_force"]
		abilities = data["ability"]
		print("character loaded: ", data["name"], " | speed: ", move_speed)

func _physics_process(delta):
	var direction = (transform.basis * Vector3(input.move_dir.x, 0, input.move_dir.y)).normalized()

	velocity.x = direction.x * move_speed
	velocity.z = direction.z * move_speed

	if is_on_floor():
		if input.jump_pressed:
			velocity.y = jump_force
	else:
		velocity.y -= gravity * delta

	velocity = move_and_slide(velocity, Vector3.UP)
	if input.m1_pressed and can_attack:
		use_m1()

func use_m1():
	if abilities.empty():
		return
	can_attack = false
	var m1 = abilities[0]
	print("Attack: ", m1["name"], "| damage: ", m1["damage"])
	
	for body in attack_area.get_overlapping_bodies():
		if body != self and body.has_method("take_damage"):
			body.take_damage(m1["damage"])
	yield(get_tree().create_timer(m1["cooldown"]), "timeout")
	can_attack = true
