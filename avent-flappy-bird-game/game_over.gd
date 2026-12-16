extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_button_button_down() -> void:
	get_tree().create_tween().tween_property($Button, "scale", Vector2(.9,.9), .15)


func _on_button_button_up() -> void:
	Global.gameStarted = false
	Global.timeSinceSpike = 0
	Global.spikeWait = 3
	Global.spikeSpeed = 2
	Global.died = false
	Global.justStarted = false
	get_tree().change_scene_to_file("res://MainScene.tscn")


func _on_button_mouse_entered() -> void:
	$Button.modulate = Color(.8,.8,.8, 1)


func _on_button_mouse_exited() -> void:
	$Button.modulate = Color(1,1,1, 1)
