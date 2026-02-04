#my first try 
#extends Node2D
#
#
#
#
##func _on_timer_timeout() :
	##print("timer")
	#
	#
##steps 
## loading package with timer 
#var meteor_scene: PackedScene = load("res://meteor.tscn") 
#var laser_scene : PackedScene = load("res://laser.tscn")
#
#
#
#
#func _on_mete_timer_timeout() -> void:
	##print("SPAWNING METEOR")
	#var meteor = meteor_scene.instantiate()
	#$meteros.add_child(meteor)
#
	#meteor.connect('collision' , _on_meteor_collision)
#
#
#func _on_meteor_collision():
	#print("meteor collision on level")
	#
#func _on_ships_laser(posi) -> void:
	#var laser = laser_scene.instantiate()
	#$lasers.add_child(laser)
	#laser.position = posi  
	#print("laser boom")
	#print(posi)

#extends Node2D
#
## ---------------- CONFIG ----------------
#@export var game_duration := 30   # seconds
#
## ---------------- STATE ----------------
#var game_running := false
#var game_over := false
#var score := 0
#var high_scores: Array[int] = []
#
#const SAVE_PATH := "user://scores.save"
#
## ---------------- NODES ----------------
#@onready var player = $ships
#@onready var meteor_spawner = $MeteorSpawner
#@onready var game_timer = $GameTimer
#@onready var ui = $CanvasLayer/screen_ui
#@onready var game_over_screen = $CanvasLayer/game_over
#
## ---------------- READY ----------------
#func _ready():
	#add_to_group("GameManager")
#
	#load_scores()
#
	#game_timer.wait_time = game_duration
	##meteor_spawner.stop()
	#game_timer.stop()
#
	#ui.show_start_text(true)
	#ui.update_score(0)
	#ui.update_hearts(3)
#
	#game_over_screen.visible = false
#
	## connect player signals
	#player.health_changed.connect(ui.update_hearts)
	#player.died.connect(_on_player_died)
#
## ---------------- INPUT ----------------
#func _input(event):
	#if event.is_action_pressed("ui_accept"):
		#if not game_running and not game_over:
			#start_game()
		#elif game_over:
			#restart_game()
#
## ---------------- GAME FLOW ----------------
#func start_game():
	#game_running = true
	#game_over = false
	#score = 0
#
	#ui.show_start_text(false)
	#ui.update_score(score)
	#ui.update_hearts(3)
	#game_over_screen.visible = false
#
	#player.reset_player()
	#meteor_spawner.start()
	#game_timer.start()
#
#func end_game():
	#if game_over:
		#return
#
	#game_running = false
	#game_over = true
#
	#meteor_spawner.stop()
	#game_timer.stop()
#
	#save_score(score)
#
	#ui.show_game_over(score, high_scores)
	#game_over_screen.visible = true
#
#func restart_game():
	#get_tree().reload_current_scene()
#
## ---------------- EVENTS ----------------
#func _on_GameTimer_timeout():
	#end_game()
#
#func _on_player_died():
	#end_game()
#
## ---------------- SCORE ----------------
#func add_score():
	#if not game_running:
		#return
#
	#score += 1
	#ui.update_score(score)
#
## ---------------- HIGH SCORES ----------------
#func save_score(value: int):
	#high_scores.append(value)
	#high_scores.sort()
	#high_scores.reverse()
	#high_scores = high_scores.slice(0, 5)
#
	#var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	#file.store_var(high_scores)
#
#func load_scores():
	#if FileAccess.file_exists(SAVE_PATH):
		#var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		#high_scores = file.get_var()
	#else:
		#high_scores = []
		
		
extends Node2D

# ---------------- CONFIG ----------------
@export var game_duration := 30

# ---------------- STATE ----------------
var game_running := false
var game_over := false
var score := 0
var high_scores: Array[int] = []

const SAVE_PATH := "user://scores.save"

# ---------------- NODES ----------------
@onready var player = $ships
@onready var meteor_spawner = $MeteorSpawner
@onready var game_timer = $GameTimer
@onready var ui = $CanvasLayer/screen_ui
@onready var game_over_screen = $CanvasLayer/game_over

# ---------------- READY ----------------
func _ready():
	add_to_group("GameManager")
	load_scores()
	
	game_timer.wait_time = game_duration
	game_timer.stop()
	game_timer.timeout.connect(_on_GameTimer_timeout)

	if ui:
		ui.show_start_text(true)
		ui.update_score(0)
		ui.update_hearts(3)

	if game_over_screen:
		game_over_screen.visible = false

	player.health_changed.connect(_on_player_health_changed)
	player.died.connect(_on_player_died)

# ---------------- INPUT ----------------
func _input(event):
	if event.is_action_pressed("ui_accept"):
		if not game_running and not game_over:
			start_game()
		elif game_over:
			restart_game()

# ---------------- GAME FLOW ----------------
func start_game():
	game_running = true
	game_over = false
	score = 0

	if ui:
		ui.show_start_text(false)
		ui.update_score(score)
		ui.update_hearts(3)
	
	if game_over_screen:
		game_over_screen.visible = false

	player.reset_player()
	meteor_spawner.start()
	game_timer.start()

func end_game():
	if game_over:
		return

	game_running = false
	game_over = true

	meteor_spawner.stop()
	game_timer.stop()

	save_score(score)

	if ui:
		ui.show_game_over(score, high_scores)
	
	if game_over_screen:
		game_over_screen.visible = true

func restart_game():
	get_tree().reload_current_scene()

# ---------------- EVENTS ----------------
func _on_GameTimer_timeout():
	end_game()

func _on_player_died():
	end_game()

func _on_player_health_changed(health: int):
	if ui:
		ui.update_hearts(health)

# ---------------- SCORE ----------------
func add_score():
	if not game_running:
		return

	score += 1
	if ui:
		ui.update_score(score)

# ---------------- HIGH SCORES ----------------
func save_score(value: int):
	high_scores.append(value)
	high_scores.sort()
	high_scores.reverse()
	high_scores = high_scores.slice(0, 5)

	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file:
		file.store_var(high_scores)
		file.close()

func load_scores():
	if FileAccess.file_exists(SAVE_PATH):
		var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		if file:
			high_scores = file.get_var()
			file.close()
	else:
		high_scores = []		
