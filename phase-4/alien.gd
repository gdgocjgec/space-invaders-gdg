extends Area2D

@onready var explosion_sound: AudioStreamPlayer2D = $"Explosion Sound"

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
	
	


func _on_area_entered(area: Area2D) -> void:
	explosion_sound.stream = preload("res://Space Invaders assets/Sounds/explosion.ogg")
	explosion_sound.volume_db = -5.0
	explosion_sound.reparent(get_tree().current_scene)
	explosion_sound.play()
	area.queue_free()
	queue_free()
	
	
