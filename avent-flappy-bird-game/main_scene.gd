extends Node2D
var paralaxSpeed : int = 20

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.died = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("jump") and Global.gameStarted == false:
		Global.gameStarted = true
		Global.justStarted = true
	if Global.gameStarted == true:
		$parralaxCity.position.x -= paralaxSpeed * delta
		$parralaxCity2.position.x -= paralaxSpeed * delta
		$parralaxCity3.position.x -= paralaxSpeed * delta
		
		if $parralaxCity.position.x <= -288:
			$parralaxCity.position.x = $parralaxCity3.position.x + 576
		elif $parralaxCity2.position.x <= -288:
			$parralaxCity2.position.x = $parralaxCity.position.x + 576
		elif $parralaxCity3.position.x <= -288:
			$parralaxCity3.position.x = $parralaxCity2.position.x + 576
		
		if Global.timeSinceSpike > Global.spikeWait:
			spawnSpikes()
			Global.timeSinceSpike = 0
		#spike stuff
		Global.timeSinceSpike += delta
		
	if Global.died == true:
		await get_tree().create_timer(1.5).timeout
		#get_tree().change_scene_to_file("res://gameOver.tscn")
		get_tree().call_deferred("change_scene_to_file", "res://gameOver.tscn")
	pass
	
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
