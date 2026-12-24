extends Camera2D;

@onready var player: CharacterBody2D = $"../player"
@onready var marker_2d: Marker2D = $"../Marker2D"
var tween_created: bool = false;

func _physics_process(delta: float) -> void:
	
	
	if (player.position.x > marker_2d.position.x):
		if (tween_created == false):
			var tween: Tween = create_tween();
			tween.set_trans(Tween.TRANS_SPRING);
			tween_created = true;
			tween.tween_property(self, "position", Vector2(540, 120), 1);
			get_tree().paused = true;
			await(get_tree().create_timer(1.5).timeout);
			get_tree().paused = false;
