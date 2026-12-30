extends CharacterBody2D;

@onready var coyote_timer: Timer = $"coyote timer";
@onready var jump_buffer_timer: Timer = $"jump buffer timer";
@onready var time_stopping_timer: Timer = $"time stopping timer";
@onready var time_stopping_cooldown: Timer = $"time stopping cooldown";
@onready var animations: AnimatedSprite2D = $animations;

@export var max_speed: float;
@export var accelaration: float;
@export var friction: float;
@export var jump_height: float;
@export var jump_pad_height: float;
@export var gravity: float;
@export var max_gravity: float;
var can_move: bool = false;
var can_jump: bool = false;
var can_time_stop: bool = true;
var coyote_time_activated: bool;
var dead: bool = false;
var spawned: bool = false



signal death;

func _ready() -> void:
	get_tree().paused = false;
	DeathScreen.play_spawn_animation();
	await(get_tree().create_timer(1.0).timeout);
	spawned = true;
	can_move = true;
	can_jump = true;

func _physics_process(delta: float) -> void:
	movement(delta);
	jumping_and_falling(delta);
	animation();
	passing_away();
	time_stopping();
	

func movement(delta: float) -> void:
	move_and_slide();
	
	var x_input: float = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left");
	var velocity_weight: float = delta * (accelaration if x_input else friction);
	
	if (can_move == true):
		velocity.x = lerp(velocity.x, x_input * max_speed, velocity_weight);
	else:
		velocity.x = lerp(velocity.x, 0.0, velocity_weight * 1.5);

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
		if (can_jump == true):
			velocity.y = jump_height;
			jump_buffer_timer.stop();
			coyote_timer.stop();
			coyote_time_activated = true;
	
	velocity.y += gravity;

func animation() -> void:
	if (dead == false):
		if (spawned == true):
			if (velocity.x > 0):
				animations.play("move");
				animations.flip_h = false;
			if (velocity.x < 0):
				animations.play("move");
				animations.flip_h = true;
			elif (Input.is_action_pressed("ui_down")):
				if (is_on_floor()):
					animations.play("celeste down");
			else:
				animations.play("idle");
		else:
			animations.play("spawn");
	else:
		animations.play("end");

func passing_away() -> void:
	if (dead == true):
		can_move = false;
		can_jump = false;
		await(get_tree().create_timer(1.5).timeout);
		self.visible = false;
		
		DeathScreen.play_death_animation(true);

func _on_death() -> void:
	if (dead == false):
		dead = true;

func time_stopping() -> void:
	if (Input.is_action_just_pressed("time_stop")):
		if (can_time_stop == true):
			if (get_tree().paused == false):
				get_tree().paused = true;
				PhysicsServer2D.set_active(true);
				time_stopping_timer.start();

func start_time_stop_cooldown() -> void:
	time_stopping_cooldown.start();

func _on_time_stopping_timer_timeout() -> void:
	get_tree().paused = false;
	can_time_stop = false;
	time_stopping_cooldown.start();

func _on_time_stopping_cooldown_timeout() -> void:
	can_time_stop = true;
