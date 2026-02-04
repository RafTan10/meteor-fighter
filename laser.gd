extends Area2D

@export var speed = 500 

func _ready() -> void:
	add_to_group("Laser")
	
	$Sprite2D.scale = Vector2(0,0)
	var tween = create_tween()
	tween.tween_property($Sprite2D , 'scale' , Vector2(0.5,0.7) , 0.1)
	
	
func _process(delta: float) -> void:
	position.y -= speed*delta
	
	if position.y < -100:
		queue_free()
