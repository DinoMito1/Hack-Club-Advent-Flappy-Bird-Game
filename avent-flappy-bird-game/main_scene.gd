extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.died = false
	$controlIndicator/AnimationPlayer.play("idle text thingy")
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	$scoreLabel.text = " " + str(Global.score)
	if Input.is_action_just_pressed("jump") and Global.gameStarted == false:
		Global.gameStarted = true
		Global.justStarted = true
		Global.spikeSpeed = 2 # after dying and restarting things are weird and move super slowly so i 
		Global.timeSinceSpike = 0
		Global.spikeWait = 3
		Global.timeSincepresent = 1.5
		Global.presentWait = 3 
		get_tree().create_tween().tween_property($controlIndicator,"modulate", Color(1,1,1,0), .4)
		
	if Global.gameStarted == true:
		$parralaxCity.position.x -= Global.spikeSpeed * 10 * delta
		$parralaxCity2.position.x -= Global.spikeSpeed * 10 * delta
		$parralaxCity3.position.x -= Global.spikeSpeed * 10 * delta
		
		if $parralaxCity.position.x <= -288:
			$parralaxCity.position.x = $parralaxCity3.position.x + 576
		elif $parralaxCity2.position.x <= -288:
			$parralaxCity2.position.x = $parralaxCity.position.x + 576
		elif $parralaxCity3.position.x <= -288:
			$parralaxCity3.position.x = $parralaxCity2.position.x + 576
		
		if Global.timeSinceSpike > Global.spikeWait:
			spawnSpikes()
			Global.timeSinceSpike = 0
			
		if Global.timeSincepresent > Global.presentWait:
			spawnPresent()
			Global.timeSincepresent = 0
			
		Global.timeSinceSpike += delta
		Global.timeSincepresent += delta
		Global.spikeSpeed += .05 * delta
		Global.presentWait *= 0.99 ** delta
		Global.spikeWait *= 0.99 ** delta
		
	if Global.died == true:
		get_tree().create_tween().tween_property(Global, "spikeSpeed", 0, 1.2)
		await get_tree().create_timer(2).timeout
		#get_tree().change_scene_to_file("res://gameOver.tscn")
		get_tree().call_deferred("change_scene_to_file", "res://gameOver.tscn")
	
func spawnSpikes():
	var lowerSpike = $spike.duplicate()
	var upperSpike = $spike.duplicate()
	
	lowerSpike.position.x = 630
	upperSpike.position.x = 630
	lowerSpike.position.y = randi_range(230,450)
	upperSpike.position.y = lowerSpike.position.y - 400
	upperSpike.rotation_degrees = 180
	
	add_child(lowerSpike)
	add_child(upperSpike)
	
	while lowerSpike.position.x > -800:
		if get_tree():
			await get_tree().create_timer(.01).timeout
			lowerSpike.position.x -= Global.spikeSpeed
			upperSpike.position.x -= Global.spikeSpeed
		
	upperSpike.queue_free()
	lowerSpike.queue_free()
	
func spawnPresent():
	var present = $scoreLabel/present.duplicate()
	
	present.position.x = 630
	present.position.y = randi_range(50,280)
	
	add_child(present)
