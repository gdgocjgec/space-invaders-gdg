extends Area2D

var type: String = "Alien"
var is_fire: bool = false
var cool_time: float = 0.0
var cool_down: float = randf_range(2.0, 20.0)
var alien_sprite_type


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	cool_time += delta
	is_fire = false
	if cool_time >= cool_down:
		is_fire = true
		cool_time = 0.0
	
	
