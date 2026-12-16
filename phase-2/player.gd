extends Area2D


@onready var window_size: Vector2 = get_viewport().get_visible_rect().size
@onready var size: Vector2 = $Image.get_rect().size
@onready var laser_scene: PackedScene = preload("res://Scenes/player_laser.tscn")
@onready var laser_container: Node2D = $"../Player Lasers"

var player_speed: float = 500.0
var offsetX: float = 30.0 + size.x / 2
var cool_time: float = 0.0
var cool_down: float = 0.25
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var x: float = window_size.x / 2
	var y: float = window_size.y / 2 + 200
	global_position = Vector2(x, y)
	print(size)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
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
	#print(global_position)
	
	
	
	
