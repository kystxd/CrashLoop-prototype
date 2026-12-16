extends Spatial

var mouse_sensitivity = 0.002

onready var spring_arm = get_node_or_null("SpringArm")
onready var player = get_parent()

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	if spring_arm and player.has_method("get_rid"):
		spring_arm.add_excluded_object(player.get_rid())

func _input(event):
	if event is InputEventMouseMotion and spring_arm:
		player.rotate_y(-event.relative.x * mouse_sensitivity)
		spring_arm.rotate_x(-event.relative.y * mouse_sensitivity)
		spring_arm.rotation_degrees.x = clamp(spring_arm.rotation_degrees.x, -70, 70)
