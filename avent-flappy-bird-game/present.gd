extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimationPlayer.play("spinny")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#print( get_parent().get_class() )
	if get_parent() is Node2D:
		position.x -= Global.spikeSpeed *65 * delta
	if position.x < -800:
		queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		print('hi')
		Global.score += 1
		queue_free()
