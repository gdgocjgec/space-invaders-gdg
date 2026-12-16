extends Node2D

@onready var window_size: Vector2 = get_viewport().get_visible_rect().size
@onready var alien_scene: PackedScene = preload("res://Scenes/alien.tscn")
@onready var alien_laser_scene: PackedScene = preload("res://Scenes/alien_laser.tscn")
@onready var alien_laser_container: Node2D = $"../Alien Lasers"
@onready var score_label: Label = $"../../Score"

var score_val: int = 0
var direction: int = -1
var alien_speed: float = 100.0
var offsetX: float = 30.0
var distanceY: float = 5.0
var points: int = 150
var alien_count: int = 90


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for row in range(5):
		var alien_type: int = 3
		if row == 0:
			alien_type = 1
		if row == 1 or row == 2:
			alien_type = 2
			
		for col in range(18):
			var alien: Area2D = alien_scene.instantiate()
			var x: float = 120 + col * 55
			var y: float = 100 + row * 55
			alien.global_position = Vector2(x, y)
			alien.alien_sprite_type = alien_type
			alien.get_node("Sprite2D").texture = load("res://Space Invaders assets/Graphics/alien_{n}.png".format({"n": alien_type}))
			self.add_child(alien)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if self.get_child_count() < alien_count:
		alien_count = self.get_child_count()
		score_val = (90 - alien_count) * points
	score_label.text = "SCORE: {n}".format({"n": score_val})
	
	for alien in self.get_children():
		alien.global_position.x += direction * alien_speed * delta
		check_alien_position(alien)
		
		if alien.is_fire == true:
			var alien_laser: Area2D = alien_laser_scene.instantiate()
			alien_laser.global_position = alien.global_position
			alien_laser_container.add_child(alien_laser)
		
func check_alien_position(alien) -> void:
	if alien.global_position.x <= offsetX:
		direction = 1
		move_aliens_down()
	elif alien.global_position.x >= window_size.x - offsetX:
		direction = -1
		move_aliens_down()
	
func move_aliens_down() -> void:
	for alien in self.get_children():
		alien.global_position.y += distanceY
