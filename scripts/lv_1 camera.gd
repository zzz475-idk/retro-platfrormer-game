extends Camera2D;

@onready var player: CharacterBody2D = $"../player";
@onready var area_2d: Area2D = $"../Area2D";
@onready var transition_cooldown: Timer = $"transition cooldown";
var tween_created: bool = false;
var can_transition: bool = true;
var touched_area: bool = false;
var to_right: bool = true;

func _ready() -> void:
	position = Vector2(180, 120);

func transition(to: Vector2) -> void:
	if (can_transition == true):
		var tween: Tween = create_tween();
		tween.set_trans(Tween.TRANS_SPRING);
		tween.tween_property(self, "position", Vector2(to.x, to.y), 1);
		can_transition = false;
		transition_cooldown.start();
		player.process_mode = Node.PROCESS_MODE_PAUSABLE;
		get_tree().paused = true;
		await(get_tree().create_timer(1.5).timeout);
		player.process_mode = Node.PROCESS_MODE_ALWAYS;
		get_tree().paused = false;
		player.can_time_stop = false;
		player.start_time_stop_cooldown();


func _on_transition_cooldown_timeout() -> void:
	can_transition = true;

func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if (body == player):
		transition(Vector2(540, 120));

func _on_area_2d_2_body_entered(body: CharacterBody2D) -> void:
	if (body == player):
		transition(Vector2(180, 120));

func _on_area_2d_3_body_entered(body: CharacterBody2D) -> void:
	if (body == player):
		transition(Vector2(900, 120));

func _on_area_2d_4_body_entered(body: CharacterBody2D) -> void:
	if (body == player):
		transition(Vector2(540, 120));
