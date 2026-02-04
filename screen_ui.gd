extends Control

# Attach this script to the screen_ui Control node
# Make sure to add child nodes: StartText (Label), ScoreLabel (Label), HeartsContainer (HBoxContainer)

# ---------------- NODES ----------------
@onready var start_text_label = $StartText if has_node("StartText") else null
@onready var score_label = $ScoreLabel if has_node("ScoreLabel") else null
@onready var hearts_container = $HeartsContainer if has_node("HeartsContainer") else null

# ---------------- METHODS ----------------

func show_start_text(visible: bool):
	if start_text_label:
		start_text_label.visible = visible

func update_score(value: int):
	if score_label:
		score_label.text = "Score: " + str(value)

func update_hearts(health: int):
	if not hearts_container:
		return
	
	# Clear existing hearts
	for child in hearts_container.get_children():
		child.queue_free()
	
	# Create heart icons based on health
	for i in range(health):
		var heart = Label.new()
		heart.text = "♥"
		heart.add_theme_font_size_override("font_size", 32)
		hearts_container.add_child(heart)

func show_game_over(score: int, high_scores: Array):
	if start_text_label:
		start_text_label.text = "GAME OVER!\nScore: " + str(score) + "\n\nPress SPACE to restart"
		start_text_label.visible = true
