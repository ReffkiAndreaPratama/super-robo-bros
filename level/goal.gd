class_name Goal
extends Area2D
## Garis finish. Saat pemain menyentuhnya, level selesai.

signal reached


func _on_body_entered(body: Node2D) -> void:
	if body is Player and not body.is_dead():
		reached.emit()
		var hud := get_tree().get_first_node_in_group(&"hud") as Hud
		if hud:
			hud.show_win()
