extends CharacterBody2D;

@onready var coyote_timer: Timer = $"coyote timer";
@onready var jump_buffer_timer: Timer = $"jump buffer timer";
@onready var animations: AnimatedSprite2D = $animations;

@export var max_speed: float;
@export var accelaration: float;
@export var friction: float;
@export var jump_height: float;
@export var gravity: float;
@export var max_gravity: float;
var can_move: bool = true;
var coyote_time_activated: bool;


func _physics_process(delta: float) -> void:
	movement(delta);
	jumping_and_falling(delta);
	animation();
	

func movement(delta: float) -> void:
	move_and_slide();
	
	var x_input: float = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left");
	var velocity_weight: float = delta * (accelaration if x_input else friction);
	velocity.x = lerp(velocity.x, x_input * max_speed, velocity_weight);
	

func jumping_and_falling(delta: float):
	if (is_on_floor()):
		coyote_time_activated = false;
		gravity = lerp(gravity, 12.0, 12.0 * delta);
	else:
		if (coyote_timer.is_stopped() && !coyote_time_activated):
			coyote_timer.start();
			coyote_time_activated = true;
	
		if (Input.is_action_just_released("ui_up") || is_on_ceiling()):
			velocity.y *= 0.5;
			
		gravity = lerp(gravity, max_gravity, 12.0 * delta);
			
	if (Input.is_action_just_pressed("ui_up")):
		if (jump_buffer_timer.is_stopped()):
			jump_buffer_timer.start();
	
	if (!(jump_buffer_timer.is_stopped()) && (!(coyote_timer.is_stopped()) || is_on_floor())):
		velocity.y = jump_height;
		jump_buffer_timer.stop();
		coyote_timer.stop();
		coyote_time_activated = true;
	
	velocity.y += gravity;

func animation() -> void:
	if (velocity.x > 0):
		animations.flip_h = false;
		animations.play("move");
	elif (velocity.x < 0):
		animations.play("move");
		animations.flip_h = true;
	else:
		animations.play("idle");
