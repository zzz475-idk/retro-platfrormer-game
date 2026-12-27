extends Node2D;

@onready var top: ColorRect = $CanvasLayer/top;
@onready var bottom: ColorRect = $CanvasLayer/bottom;
@onready var label: RichTextLabel = $CanvasLayer/Label;

var animation_played: bool = false;




func play_death_animation(reload_scene: bool) -> void:
	if (animation_played == false):
		var tween0: Tween = create_tween();
		tween0.set_trans(Tween.TRANS_ELASTIC);
		var tween1: Tween = create_tween();
		tween1.set_trans(Tween.TRANS_ELASTIC);
		tween0.tween_property(top, "size", Vector2(360, 160), 1.5);
		tween1.tween_property(bottom, "size", Vector2(360, 160), 1.5);
		animation_played = true;
		await(get_tree().create_timer(1.0).timeout);
		if (reload_scene == true):
			get_tree().reload_current_scene();
		animation_played = false;

func play_spawn_animation() -> void:
	if (animation_played == false):
		var tween0: Tween = create_tween();
		tween0.set_trans(Tween.TRANS_ELASTIC);
		var tween1: Tween = create_tween();
		tween1.set_trans(Tween.TRANS_ELASTIC);
		tween0.tween_property(top, "size", Vector2(360, 0), 1.5);
		tween1.tween_property(bottom, "size", Vector2(360, 0), 1.5);
		animation_played = true;
		await(get_tree().create_timer(2).timeout);
		animation_played = false;
