extends StaticBody2D;


@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D;


func _on_key_key_picked_up() -> void:
	collision_shape_2d.disabled = true;
