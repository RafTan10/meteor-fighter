extends Node2D

# Attach this script to the MeteorSpawner node in your scene

# ---------------- CONFIG ----------------
@export var meteor_scene: PackedScene
@export var spawn_interval := 0.5
@export var min_spawn_x := 50
@export var max_spawn_x := 1030
@export var spawn_y := -50

# ---------------- NODES ----------------
@onready var spawn_timer = $SpawnTimer

# ---------------- READY ----------------
func _ready():
	spawn_timer.wait_time = spawn_interval
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)
	spawn_timer.stop()

# ---------------- CONTROL ----------------
func start():
	spawn_timer.start()

func stop():
	spawn_timer.stop()
	clear_meteors()

func clear_meteors():
	var meteors = get_tree().get_nodes_in_group("Meteor")
	for meteor in meteors:
		meteor.queue_free()

# ---------------- SPAWNING ----------------
func _on_spawn_timer_timeout():
	spawn_meteor()

func spawn_meteor():
	if not meteor_scene:
		push_error("MeteorSpawner: meteor_scene not assigned!")
		return
	
	var meteor = meteor_scene.instantiate()
	get_parent().add_child(meteor)
	
	var viewport_width = get_viewport_rect().size.x
	var random_x = randf_range(min_spawn_x, min(max_spawn_x, viewport_width - 50))
	
	meteor.global_position = Vector2(random_x, spawn_y)
	meteor.speed = randf_range(200, 400)
	meteor.rotation_speed = randf_range(-3.0, 3.0)
