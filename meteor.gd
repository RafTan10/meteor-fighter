#extends Area2D
#var count = 0 
#var speed: int 
#var rotation_speed: int 
#var direction: float
#
#func _ready() -> void:
	#var rng := RandomNumberGenerator.new()
	#
	##set starting position 
	#var width = get_viewport().get_visible_rect().size[0]
	#print(width)
	#var random_X = rng.randi_range(0,width)
	#var random_y = rng.randi_range(-150,-50)
	#position = Vector2(random_X,random_y)
	#
	#speed = rng.randi_range(200,500)
	#
	#
#func _process(delta: float) -> void:	
	#position += Vector2(0,0.1) *speed * delta
	#
#
#
#


#extends Area2D
#
#signal collision
#var count: int = 1
#
#var speed: int
#var direction_x: float
#var rotation_speed: int
#
#@onready var meteor_textures = [
	#preload("res://SpaceShooterPack/PNG/large-A.png"),
	#preload("res://SpaceShooterPack/PNG/large-B.png")
		   #]
#
#
#func _ready() -> void:
	#var rng := RandomNumberGenerator.new() 
	#
	##to add other textures automatically
	#
	#rng.randomize()
	#$Sprite2D.texture = meteor_textures[rng.randi_range(0, meteor_textures.size() - 1)]
	#
	#rng.randomize()
#
	#var width = get_viewport_rect().size.x
	#var random_x = rng.randi_range(0, width)
	#var random_y = rng.randi_range(-150, -50)
#
	#position = Vector2(random_x, random_y)
	#speed = rng.randi_range(200, 500)
	#direction_x = rng.randf_range(-2,2)
	#rotation_speed = rng.randi_range(20 , 100 )
	#
	#
#
#func _process(delta: float) -> void:
	##position += Vector2.DOWN * speed * delta
	#position += Vector2(direction_x,1.0) * speed * delta
	#rotation_degrees += rotation_speed*delta
	#
#
	#if position.y > get_viewport_rect().size.y + 100:
		#queue_free()
#
#func _on_body_entered(body: Node2D) -> void:
	#collision.emit()
#
#
#func _on_collision() -> void:
	#pass # Replace with function body.

#extends Area2D
#
## ---------------- CONFIG ----------------
#@export var speed := 250
#@export var rotation_speed := 2.0
#
## ---------------- STATE ----------------
#var game_manager: Node = null
#
## ---------------- READY ----------------
#func _ready():
	#randomize()
	#add_to_group("Meteor")
#
	## Cache GameManager safely
	#game_manager = get_tree().get_first_node_in_group("GameManager")
#
## ---------------- PROCESS ----------------
#func _process(delta):
	#position.y += speed * delta
	#rotation += rotation_speed * delta
#
	## Remove meteor if it goes off-screen
	#if position.y > get_viewport_rect().size.y + 100:
		#queue_free()
#
## ---------------- COLLISIONS ----------------
#func _on_body_entered(body):
	## Meteor hits player
	#if body.is_in_group("Player"):
		#body.take_damage()
		#queue_free()
#
#func _on_area_entered(area):
	## Laser hits meteor
	#if area.is_in_group("Laser"):
		#if game_manager:
			#game_manager.add_score()
		#area.queue_free()
		#queue_free()
#
#@onready var spawn_timer = $SpawnTimer
#
#func start_spawning():
	#spawn_timer.start()
#
#func stop_spawning():
	#spawn_timer.stop()
	
	
extends Area2D

# ---------------- CONFIG ----------------
@export var speed := 250
@export var rotation_speed := 2.0

# ---------------- STATE ----------------
var game_manager: Node = null

# ---------------- READY ----------------
func _ready():
	randomize()
	add_to_group("Meteor")

	# Cache GameManager safely
	game_manager = get_tree().get_first_node_in_group("GameManager")

# ---------------- PROCESS ----------------
func _process(delta):
	position.y += speed * delta
	rotation += rotation_speed * delta

	# Remove meteor if it goes off-screen
	if position.y > get_viewport_rect().size.y + 100:
		queue_free()

# ---------------- COLLISIONS ----------------
func _on_body_entered(body):
	# Meteor hits player
	if body.is_in_group("Player"):
		body.take_damage()
		queue_free()

func _on_area_entered(area):
	# Laser hits meteor
	if area.is_in_group("Laser"):
		if game_manager:
			game_manager.add_score()
		area.queue_free()
		queue_free()
