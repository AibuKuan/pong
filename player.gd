extends CharacterBody2D


var  ball: CharacterBody2D
var touch_y := 0.0
var has_touch := false


func _physics_process(delta):
	if not ball.is_moving:
		return
		
	var direction := Vector2.ZERO
	
	if Input.is_action_pressed('up'):
		direction.y -= 1;
	if Input.is_action_pressed('down'):
		direction.y += 1;
		
	if has_touch:
		if touch_y > position.y:
			direction.y += 1
		if touch_y < position.y:
			direction.y -= 1
		
	direction = direction.normalized();
	move_and_collide(direction * Global.SPEED * delta);
	
	
func _unhandled_input(event):
	#if event is InputEventScreenTouch:
	if event is InputEventMouseButton:
		has_touch = event.pressed
		if event.pressed:
			touch_y = event.position.y
	
	#if event is InputEventScreenDrag:
	if event is InputEventMouseMotion:
		touch_y = event.position.y
