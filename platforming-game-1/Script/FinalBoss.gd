extends CharacterBody2D

var repeat = false
var direction = 1
var health = 10
var maxhealth = 10

func _ready() -> void:
	health = 10
	maxhealth = 10
	Globalhealth.bosshp = health
	Globalhealth.bossmax = maxhealth


func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.name == "Player" and repeat == false and body.damage1 == false:
		repeat = true
		if direction == 1:
			body.animation.flip_h = true
		else:
			body.animation.flip_h = false
		body.ouch3()
		print("Hit")
		$Timer.start()
	pass # Replace with function body.

func damage():
	print("Damaged")
	health -= 1
	Globalhealth.bosshp = health
	if health < 1:
		get_tree().change_scene_to_file("res://Cutscene/SceneWorld/Ending_cut.tscn")

func _on_timer_timeout() -> void:
	repeat = false
	pass # Replace with function body.
