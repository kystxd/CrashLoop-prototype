extends CanvasLayer

onready var player_bar: ProgressBar = $Control/hp

func update_player_bar(current_value: float, max_value: float) -> void:
	player_bar.max_value = max_value
	player_bar.value = current_value
