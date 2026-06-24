extends Area2D

var direction = Vector2.LEFT
var speed = 100
var colors = [
	preload("res://graphics/cars/green.png"),
	preload("res://graphics/cars/red.png"),
	preload("res://graphics/cars/yellow.png")]


func _ready() -> void:
	if position.x < 0:
		direction = Vector2.RIGHT
		$Sprite2D.flip_h = true
	$Sprite2D.texture = colors.pick_random()
	Global.totalcars += 1
	print(Global.totalcars)


func _process(delta: float) -> void:
	position += direction*speed * delta
	if position.x >200 or position.x < -200:
		Global.totalcars -= 1
		print(Global.totalcars)
		queue_free() # Replace with function body.


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	pass	
	
