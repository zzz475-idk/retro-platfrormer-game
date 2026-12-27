extends Area2D;


@onready var player: CharacterBody2D = $"../player";

func _on_body_entered(body: CharacterBody2D) -> void:
	if (body == player):
		player.can_move = false;
		get_tree().paused = true;
		DeathScreen.play_death_animation(false);
		await(get_tree().create_timer(1.0).timeout);
		get_tree().change_scene_to_file("res://scenes/lv_2.tscn");
