extends Control

func _ready() -> void:
	print(Global.score)
	$Label2.text = 'Current Score: ' + str(Global.c_score)
	$Label3.text = 'High Score: ' + str(Global.score)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("confirm"):
		get_tree().change_scene_to_file("res://scenes/game.tscn")
	
