extends AnimatedSprite2D;

signal key_picked_up;

func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body == get_tree().get_first_node_in_group("player")):
		var tween: Tween = create_tween();
		tween.set_trans(Tween.TRANS_QUAD);
		tween.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 0.0), 0.25);
		await(get_tree().create_timer(0.25).timeout);
		key_picked_up.emit();
		queue_free();
