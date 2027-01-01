extends CharacterBody2D;

@onready var animations: AnimatedSprite2D = $animations;
@onready var raycast_right: RayCast2D = $"raycast right";
@onready var raycast_left: RayCast2D = $"raycast left";

@export var speed: float;
@export var jump_pad_height: float;
@export var gravity: float;
@export var max_gravity: float;
var dead: bool = false;
@export var on_screen: bool = false;
@export var direction: int = 0; # 0 = left  |  1 = right;

signal death;

func _physics_process(delta: float) -> void:
	if (on_screen == true):
		moveing(delta);
		falling(delta);
		animation();

func moveing(delta: float) -> void:
	move_and_slide();
	
	if (raycast_left.get_collider() == null):
		direction = 1;
	elif (raycast_right.get_collider() == null):
		direction = 0;
	
	if (dead == false):
		if (direction == 0):
			velocity.x = -(speed) * delta;
		elif (direction == 1):
			velocity.x = speed * delta;
	else:
		velocity.x = 0;

func falling(delta: float) -> void:
	
	gravity = lerp(gravity, max_gravity, 12.0 * delta);
	velocity.y += gravity;

func animation() -> void:
	if (dead == false):
		if (velocity.x < 0):
			animations.play("moveing");
			animations.flip_h = false;
		elif (velocity.x > 0):
			animations.play("moveing");
			animations.flip_h = true;
	else:
		animations.play("dying");


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if (body.name == "player"):
		if (dead == false):
			death.emit();
			if (body.get("enemy_bounce_height")):
					body.velocity.y = body.enemy_bounce_height;

func _on_death() -> void:
	dead = true;

func _on_animations_animation_finished() -> void:
	queue_free()


func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	on_screen = true;


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	on_screen = false;
