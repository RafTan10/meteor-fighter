extends ParallaxBackground

var scroll_speed = 100 

func _process(delta: float) -> void:
	#moves the bg downwards
	scroll_base_offset.y += scroll_speed*delta
