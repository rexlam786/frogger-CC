extends CharacterBody2D

var direction: Vector2 = Vector2(1,1)
var speed: int = 200

func _physics_process(delta: float) -> void:
	direction = Input.get_vector("left","right","up","down")
	velocity = direction * speed
	animation()
	move_and_slide()
	#print(Input.is_action_pressed("right"))
	if Input.is_action_just_pressed("confirm"):
		print(true)

func animation():
	if direction:
		$AnimatedSprite2D.flip_h = direction.x > 0
		if direction.x != 0:
			$AnimatedSprite2D.animation = 'left'
		else: 
			$AnimatedSprite2D.animation = 'up' if direction.y < 0 else 'down'
		#if direction.y <0:
			#$AnimatedSprite2D.animation = 'up'
		#if direction.y >0:
			#$AnimatedSprite2D.animation = 'down'
	else:
		$AnimatedSprite2D.frame = 0
