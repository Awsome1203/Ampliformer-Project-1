extends Node2D

var direction: bool = true
var bullet1 = preload("res://Scene/Other/Bullet.tscn")
var repeated: bool = false
var times: int = 0
var pause: bool = false
@onready var oof = $Area2D/Refresh
# Revolver sound effect by freesound_community
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pause = true
	times = 4
	$Timer.start()
	$AnimatedSprite2D.play("idle")
	$AnimatedSprite2D.flip_h = true
	direction = true
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	if pause == false:
		if times <= 3:
			var shoot1 = bullet1.instantiate()
			shoot1.global_position = Vector2(global_position.x, global_position.y)
			if direction == false:
				shoot1.direction = false
			else:
				shoot1.direction = true
			shoot1.top_level = true
			add_child(shoot1)
			$AudioStreamPlayer2D.play()
			$AnimatedSprite2D.play("Shoot")
			times += 1
		elif times <= 20:
			$AnimatedSprite2D.play("idle")
			times += 1
		else:
			times = 0
	pass # Replace with function body.


func _on_cooldown_timeout() -> void:
	$AnimatedSprite2D.play("idle")
	pass # Replace with function body.


func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.name == "Player" and repeated == false and body.damage1 == false:
		# Added "body.damage1 == false" to prevent both collision.
		repeated = true
		body.ouch2()
		oof.start()
	pass # Replace with function body.


func _on_refresh_timeout() -> void:
	repeated = false
	pass # Replace with function body.


func _on_timer_2_timeout() -> void:
	pass # Replace with function body.


func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	pause = false
	pass # Replace with function body.


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	pause = true
	pass # Replace with function body.
