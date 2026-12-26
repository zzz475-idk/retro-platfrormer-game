extends Node2D;

@onready var secret: RichTextLabel = $secret;
@onready var teto: RichTextLabel = $teto;
@onready var teto_sfx: AudioStreamPlayer2D = $"teto sfx";


var timer_passed: bool = false;
var up_count: int = 0;
var down_count: int = 0;
var left_count: int = 0;
var right_count: int = 0;
var secret_passed: bool = false;
var tween_created: bool = false;
var tween2_created: bool = false;


func _physics_process(delta: float) -> void:
	if (timer_passed == true):
		
		if (tween_created == false):
			var tween: Tween = create_tween();
			tween.set_trans(Tween.TRANS_EXPO);
			tween.tween_property(secret, "modulate", Color("fefffb"), 2);
			await(get_tree().create_timer(2).timeout);
			tween_created = true;
		
		if (tween2_created == false):
			var tween2: Tween = create_tween();
			tween2.set_trans(Tween.TRANS_EXPO);
			tween2.tween_property(teto, "modulate", Color("fefffb"), 2);
			await(get_tree().create_timer(2).timeout);
			tween2_created = true;
		
		if (Input.is_action_just_pressed("ui_up")):
			if (up_count != 2):
				up_count += 1;
				print("up")
		if (Input.is_action_just_pressed("ui_down")):
			if (up_count == 2):
				if (down_count != 2):
					down_count += 1;
					print("down")
		if (Input.is_action_just_pressed("ui_left")):
			if (up_count == 2):
				if (down_count == 2):
					if (left_count != 2):
						left_count += 1;
						print("left")
		if (Input.is_action_just_pressed("ui_right")):
			if (up_count == 2):
				if (down_count == 2):
					if (right_count != 2):
						right_count += 1;
						print("right")
		
		if (up_count == 2 && down_count == 2 && left_count == 2 && right_count == 2):
			secret_passed = true;
			up_count = 0;
			down_count = 0;
			left_count = 0;
			right_count = 0;
			
		if (secret_passed == true):
			secret_passed = false;
			teto_sfx.play();
		
		


func _on_secret_timer_timeout() -> void:
	timer_passed = true;
