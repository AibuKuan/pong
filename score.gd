extends Control

var score = 0

func increment():
	score += 1
	$Label.text = str(score)
	
func decrement():
	score -= 1
	$Label.text = str(score)
	
func reset():
	score -= 0
	$Label.text = str(score)
	
