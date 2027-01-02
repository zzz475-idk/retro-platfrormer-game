extends StaticBody2D;


@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D;
@onready var animations: AnimatedSprite2D = $animations;

func _ready() -> void:
	animations.play("close");

func _on_key_key_picked_up() -> void:
	animations.play("open");
	await(get_tree().create_timer(0.25).timeout);
	collision_shape_2d.disabled = true;
