extends CharacterBody2D

const JUMP_VELOCITY = -225.0


func _physics_process(delta: float) -> void:
	if Global.gameStarted == true:
		if Global.justStarted == true:
			velocity.y = -250
			Global.justStarted = false
		# Add the gravity.
		if not is_on_floor():
			velocity += get_gravity() * delta

			# Handle jump.
		if Global.died == false:
			if Input.is_action_just_pressed("jump"): 
				velocity.y = JUMP_VELOCITY
		
			if position.y < -50:
				position.y = -50
				
			if is_on_wall() or is_on_ceiling():
				Global.died = true
				velocity.y = -270
			if is_on_floor():
				Global.died = true
				velocity.y = -90
				
		if not is_on_floor():
			get_tree().create_tween().tween_property($Sprite2D, "rotation", velocity.y * .002, .1)
			if $Sprite2D.rotation > 0.8:
				$Sprite2D.rotation = 0.8
		
		if velocity.y > 450:
			velocity.y = 450
		
		if Global.died == true:
			$Sprite2D.texture = load("res://flappyBirdHurtAdvent.png")
			collision_mask = 2
			
		move_and_slide()
