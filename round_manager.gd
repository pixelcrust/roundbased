extends Node3D

@export var number_players : int = 0
var array_of_players : Array[int] = []
var current_player_turn : int = 0
var turn_state : int = 0
"""
0.. round start
1.. round in progress
2.. round ending
"""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
