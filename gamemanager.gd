extends Node2D

@export var game_duration := 30

var game_running := false
var score := 0
var high_scores: Array[int] = []

signal score_changed(value)
signal game_over(final_score)

@onready var game_timer := $GameTimer
@onready var meteor_spawner := $MeteorSpawner
@onready var ui := $CanvasLayer/UI

const SAVE_PATH := "user://scores.save"

func _ready():
	load_scores()
	game_timer.wait_time = game_duration
	meteor_spawner.stop()
	ui.show_start_text(true)

func _input(event):
	if event.is_action_pressed("ui_accept"):
		if not game_running:
			start_game()

func start_game():
	game_running = true
	score = 0
	emit_signal("score_changed", score)

	ui.show_start_text(false)
	ui.show_game_over(false)

	meteor_spawner.start()
	game_timer.start()

func end_game():
	game_running = false
	meteor_spawner.stop()

	save_score(score)
	ui.show_game_over(true, score, high_scores)
	emit_signal("game_over", score)

func restart_game():
	get_tree().reload_current_scene()

func _on_GameTimer_timeout():
	end_game()

func add_score():
	score += 1
	emit_signal("score_changed", score)

# ---------- High score handling ----------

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
