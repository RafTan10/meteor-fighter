#extends CharacterBody2D
#@export var speed := 500
#signal laser(posi)
##to set logic for laser timer
#var can_shoot : bool = true
#
## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#position += Vector2(100,200)
#
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	##position += Vector2(1,0) * 50
	#var direction = Input.get_vector("left","right","up","down")
	#velocity = direction* speed
	#move_and_slide()
	##position += direction* speed * delta
	#if Input.is_action_just_pressed("shoot") and can_shoot:
		#laser.emit($laserstartPos.global_position)
		#can_shoot = false
		#$laser_timer.start()
#
#
#func _on_laser_timer_timeout() -> void:
	#can_shoot = true 


extends CharacterBody2D

# ---------------- CONFIG ----------------
@export var speed := 400
@export var laser_scene: PackedScene

# ---------------- STATE ----------------
var health := 3
var can_move := false

# ---------------- SIGNALS ----------------
signal health_changed(value)
signal died

# ---------------- NODES ----------------
@onready var muzzle := $laserstartPos
@onready var shoot_timer := $laser_timer

# ---------------- READY ----------------
func _ready():
	add_to_group("Player")
	emit_signal("health_changed", health)
	
	####myyyyyyyyyyyyyyyyyyyy
	position += Vector2(100,200)

# ---------------- PROCESS ----------------
func _physics_process(delta):
	if not can_move:
		return

	#var direction := 0
	#if Input.is_action_pressed("ui_left"):
		#direction -= 1
	#if Input.is_action_pressed("ui_right"):
		#direction += 1
#
	#velocity.x = direction * speed
	#move_and_slide()
	
	###myyyyyyyyyyyyyyyyyyyyyyy
	var direction = Input.get_vector("left","right","up","down")
	velocity = direction* speed
	move_and_slide()

# ---------------- INPUT ----------------
func _input(event):
	if not can_move:
		return

	if event.is_action_pressed("ui_accept"):
		shoot()

# ---------------- SHOOTING ----------------
func shoot():
	if shoot_timer.is_stopped():
		var laser = laser_scene.instantiate()
		laser.global_position = muzzle.global_position
		get_parent().add_child(laser)
		shoot_timer.start()

# ---------------- DAMAGE ----------------
func take_damage():
	health -= 1
	emit_signal("health_changed", health)

	if health <= 0:
		die()

func die():
	can_move = false
	emit_signal("died")

# ---------------- RESET ----------------
func reset_player():
	health = 3
	can_move = true
	velocity = Vector2.ZERO
	emit_signal("health_changed", health)

	# reset position (adjust if needed)
	position = Vector2(540, 600)
