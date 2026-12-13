extends CharacterBody3D

func _ready() -> void:
	print("Hello")
	
func _process(_delta: float) -> void:
	print(Global.mouse_click_position)
	position = Global.mouse_click_position
	pass
