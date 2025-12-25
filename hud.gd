extends CanvasLayer

signal pause_game_requested
signal resume_game_requested
signal reset_game_requested


func show_instruction():
	$Instruction.show()
	$Instruction2.show()
	

func hide_instruction():
	$Instruction.hide()
	$Instruction2.hide()
	

func _on_open_menu_pressed():
	pause_game_requested.emit()
	hide_instruction()
	$Menu.show()


func _on_menu_resume_game_requested():
	resume_game_requested.emit()
	$Menu.hide()


func _on_menu_reset_game_requested():
	reset_game_requested.emit()
