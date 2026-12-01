extends Node2D

var waiting = 0
var pick = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pick = 0
	$AnimatedSprite2D.position = Vector2(-200, 390)
	$AnimatedSprite2D.play("Walking")
	ThemeSoundtrack.stop()
	ThemeSoundtrack.stream = preload("res://Other/Project_1.mp3")
	ThemeSoundtrack.play()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if waiting <= 500:
		$AnimatedSprite2D.position.x += 2
		waiting += 2
	elif waiting >= 501 and waiting <= 1000:
		$AnimatedSprite2D.play("Idle")
		waiting = 1001
		print("Spawn")
	pass


func _on_button_3_pressed() -> void:
	if pick == 0:
		get_tree().change_scene_to_file("res://World/world_2.tscn")
	else:
		get_tree().change_scene_to_file("res://World/Boss1.tscn")
	pass # Replace with function body.


func _on_button_4_pressed() -> void:
	if pick == 0:
		get_tree().change_scene_to_file("res://World/world_3.tscn")
	else:
		get_tree().change_scene_to_file("res://World/Boss2.tscn")
	pass # Replace with function body.


func _on_button_5_pressed() -> void:
	pick = 1
	pass # Replace with function body.
