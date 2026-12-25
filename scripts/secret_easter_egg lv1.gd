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


func _physics_process(delta: float) -> void:
	if (timer_passed == true):
		
		secret.visible = true;
		teto.visible = true;
		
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
		
		
	else:
		
		secret.visible = false;
		teto.visible = false;


func _on_secret_timer_timeout() -> void:
	timer_passed = true;
