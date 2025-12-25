extends CharacterBody2D

var SPEED = 1000
var is_moving = false;
var direction: Vector2 = Vector2.LEFT


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if not is_moving:
		return
		
	var collision = move_and_collide(direction * SPEED * delta)
	
	if collision:
		_handle_collision(collision)
		
		
func _handle_collision(collision: KinematicCollision2D):
	var collider = collision.get_collider()
	
	if collider.is_in_group("player") or collider.is_in_group("enemy"):
		var col_shape = collider.get_node("CollisionShape2D")
		var height = col_shape.shape.get_rect().size.y
		
		# Calculate hit position relative to paddle center (-0.5 to 0.5)
		var relative_y = (global_position.y - collider.global_position.y) / height
		var angle = relative_y * (PI / 3) # Limit to 60 degrees for better gameplay
		
		if collider.is_in_group("player"):
			direction = Vector2(cos(angle), sin(angle))
		else:
			direction = Vector2(-cos(angle), sin(angle))
			
		direction = direction.normalized()
	else:
		# Wall bounces
		direction = direction.bounce(collision.get_normal())
		
	$AudioStreamPlayer2D.stop()
	$AudioStreamPlayer2D.play()
