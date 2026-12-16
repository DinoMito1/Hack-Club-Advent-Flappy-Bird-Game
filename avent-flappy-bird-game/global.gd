extends Node2D
@onready var gameStarted : bool = false
@onready var timeSinceSpike : float = 0
@onready var spikeWait : float = 3
@onready var spikeSpeed : float = 2
@onready var died : bool = false
@onready var justStarted : bool = false #used for that little hop when you first start
@onready var score : int = 0
@onready var bestScore : int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
