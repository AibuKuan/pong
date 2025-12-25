extends Node2D


var reset = true
var tapped = false


# Called when the node enters the scene tree for the first time.
func _ready():
	$Player.ball = $Ball


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_pressed('space') or tapped and reset:
		tapped = false
		$Ball.is_moving = true;
		reset = false
		$HUD.hide_instruction()
	
	if Input.is_action_just_pressed('fast_forward'):
		Global.SPEED = Global.SPEED * 2
	if Input.is_action_just_released('fast_forward'):
		Global.SPEED = 500
	

func _on_area_2d_body_exited(body):
	if $Ball.global_position.x > global_position.x:
		$PlayerScore.increment()
		$Ball.direction = Vector2.LEFT
	elif $Ball.global_position.x < global_position.x:
		$EnemyScore.increment()
		$Ball.direction = Vector2.RIGHT
		
	$HUD.show_instruction()
		
	reset_position()
	
	
func reset_position():
	$Ball.is_moving = false
	
	var center_pos = Vector2(Global.WIDTH / 2, Global.HEIGHT / 2)
	var duration = 0.5
	
	var tween = create_tween().set_parallel(true).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	
	tween.tween_property($Ball, "position", center_pos, duration)
	tween.tween_property($Player, "position:y", center_pos.y, duration)
	tween.tween_property($Enemy, "position:y", center_pos.y, duration)
	
	tween.chain().tween_callback(func(): reset = true)


func _unhandled_input(event):
	if event is InputEventMouseButton and not event.pressed and not $Ball.is_moving:
		tapped = true
		

func _on_hud_pause_game_requested():
	get_tree().paused = true


func _on_hud_resume_game_requested():
	get_tree().paused = false


func _on_hud_reset_game_requested():
	get_tree().paused = false
	get_tree().reload_current_scene()
