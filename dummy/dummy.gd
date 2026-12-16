extends KinematicBody

var hp = 100

func on_hurtbox_area_entered(area):
	if "damage" in area:
		hp -= area.damage
		print("FUCK BRO, IT HURT...")


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
