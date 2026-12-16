extends Area2D


@onready var window_size: Vector2 = get_viewport().get_visible_rect().size
@onready var size: Vector2 = $Image.get_rect().size
@onready var laser_scene: PackedScene = preload("res://Scenes/player_laser.tscn")
@onready var laser_container: Node2D = $"../Player Lasers"
@onready var lives_label: Label = $"../../Lives"
@onready var bgm: AudioStreamPlayer2D = $"../../Background Music"
@onready var laser_sound: AudioStreamPlayer2D = $"../../Player Laser Sound"
@onready var explosion_sound: AudioStreamPlayer2D = $"../../Explosion Sound"


var lives_count:int = 3
var player_speed: float = 500.0
var offsetX: float = 30.0 + size.x / 2
var cool_time: float = 0.0
var cool_down: float = 0.25
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var x: float = window_size.x / 2
	var y: float = window_size.y / 2 + 200
	global_position = Vector2(x, y)
	bgm.stream = preload("res://Space Invaders assets/Sounds/music.ogg")
	bgm.volume_db = -6.0
	bgm.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	lives_label.text = "LIVES: {n}".format({"n": lives_count})
	if lives_count == 0:
		get_tree().paused = true
	var directionX: float = Input.get_axis("ui_left", "ui_right")
	global_position.x += delta * player_speed * directionX
	global_position.x = max(offsetX, global_position.x)
	global_position.x = min(window_size.x - offsetX, global_position.x)
	
		
	cool_time += delta
	if Input.is_action_pressed("ui_accept") and cool_time >= cool_down:
		var laser: Area2D = laser_scene.instantiate()
		laser.global_position = global_position
		laser_container.add_child(laser)
		cool_time = 0.0
		laser_sound.stream = preload("res://Space Invaders assets/Sounds/laser.ogg")
		laser_sound.volume_db = -2.0
		laser_sound.play()
	
	
	
	


func _on_area_entered(area: Area2D) -> void:
	explosion_sound.stream = preload("res://Space Invaders assets/Sounds/explosion.ogg")
	explosion_sound.volume_db = -5.0
	explosion_sound.play()
	if area.type == "Alien":
		lives_count = 0
	elif area.type == "ALaser":
		lives_count -= 1
		area.queue_free()
