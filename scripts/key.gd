extends AnimatedSprite2D;



func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body == get_tree().get_first_node_in_group("player")):
		queue_free();
