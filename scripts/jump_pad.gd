extends AnimatedSprite2D;


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if (body.dead == false):
		if (body.get("jump_pad_height")):
			body.velocity.y = body.jump_pad_height;
			self.play("default");
