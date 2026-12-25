extends Node2D;

@onready var top: ColorRect = $CanvasLayer/top;
@onready var bottom: ColorRect = $CanvasLayer/bottom;

var animation_played: bool = false;




func play_animation() -> void:
	if (animation_played == false):
		var tween0: Tween = create_tween();
		tween0.set_trans(Tween.TRANS_QUART);
		var tween1: Tween = create_tween();
		tween1.set_trans(Tween.TRANS_QUART);
		tween0.tween_property(top, "size", Vector2(360, 120), 1)
		tween1.tween_property(bottom, "size", Vector2(360, 120), 1)
		animation_played = true;
