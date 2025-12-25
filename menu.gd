extends Control

signal resume_game_requested
signal reset_game_requested

func _on_resume_pressed():
	resume_game_requested.emit()


func _on_reset_pressed():
	reset_game_requested.emit()
