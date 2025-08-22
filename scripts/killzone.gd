extends Area2D

func _on_body_entered(body: Node2D) -> void:
	Engine.time_scale = 0.5
	#get_tree().call_group("player group", "dead")
	Global.player.is_dead = true
