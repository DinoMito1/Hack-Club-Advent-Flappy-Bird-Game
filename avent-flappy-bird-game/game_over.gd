extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.score > Global.bestScore:
		Global.bestScore = Global.score
	$GameOverAdvent/scoreLabel.text = " " + str(Global.score)
	$GameOverAdvent/bestScoreLabel.text = " " + str(Global.bestScore)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_button_button_down() -> void:
	get_tree().create_tween().tween_property($Button, "scale", Vector2(.9,.9), .15)


func _on_button_button_up() -> void:
	Global.gameStarted = false
	Global.timeSinceSpike = 0
	Global.spikeWait = 3
	Global.timeSincepresent = 1.5
	Global.presentWait = 3
	Global.spikeSpeed = 2
	Global.died = false
	Global.justStarted = false
	Global.score = 0
	await get_tree().create_timer(.05).timeout
	get_tree().change_scene_to_file("res://MainScene.tscn")


func _on_button_mouse_entered() -> void:
	$Button.modulate = Color(.8,.8,.8, 1)


func _on_button_mouse_exited() -> void:
	$Button.modulate = Color(1,1,1, 1)
