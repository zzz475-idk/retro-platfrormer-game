extends Camera2D;

@onready var player: CharacterBody2D = $"../player";
@onready var area_2d: Area2D = $"../Area2D";
@onready var transition_cooldown: Timer = $"transition cooldown";
var tween_created: bool = false;
var can_transition: bool = true;
var touched_area: bool = false;

func _physics_process(delta: float) -> void:
	
	if (can_transition == true):
		if (touched_area == true):
			var tween: Tween = create_tween();
			tween.set_trans(Tween.TRANS_SPRING);
			#don't suffer, i know this is spagetti, just write below the transitions.
			#please accept my apologiseing ): myself...
			if (self.position == Vector2(180, 120)): #from here
				tween.tween_property(self, "position", Vector2(540, 120), 1); #to here                p.s sorry ＞︿＜
			elif (self.position == Vector2(540, 120)):
				tween.tween_property(self, "position", Vector2(180, 120), 1);
			can_transition = false;
			transition_cooldown.start();
			player.process_mode = Node.PROCESS_MODE_PAUSABLE;
			get_tree().paused = true;
			await(get_tree().create_timer(1.5).timeout);
			player.process_mode = Node.PROCESS_MODE_ALWAYS;
			get_tree().paused = false;


func _on_transition_cooldown_timeout() -> void:
	can_transition = true;


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if (body == player):
		touched_area = true;


func _on_area_2d_body_exited(body: CharacterBody2D) -> void:
	if (body == player):
		touched_area = false;
