extends Node2D
@onready var gameStarted : bool = false
@onready var timeSincepresent : float = 1.5
@onready var presentWait : float = 4
@onready var timeSinceSpike : float = 0
@onready var spikeWait : float = 4
@onready var spikeSpeed : float = 1
@onready var died : bool = false
@onready var justStarted : bool = false #used for that little hop when you first start
@onready var score : int = 0
@onready var bestScore : int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print(spikeSpeed)
