extends Node
@onready var score_label: Label = $HUD_layer/scoreLabel

var score = 0

func add_point():
	score += 1
	print(score)
	score_label.text = ":" + str(score)
