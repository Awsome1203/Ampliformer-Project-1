extends CharacterBody2D


var hp = 60
var maxhp = 60
var limit = 0
var reason = 0
var step = 0
var leave = false
var bullet1 = preload("res://Scene/Other/Bullet.tscn")
var direction = false
var enableshoot = 20
var stop = false
var repeated = false
var spike1 = false
var spike2 = false
var repeated2 = false

# Sound Effect by freesound_community

func _ready() -> void:
	var parent = get_parent()
	$Spikey.global_position = Vector2(-60, -745)
	$Spikey2.global_position = Vector2(-564, -745)
	$Spikey3.global_position = Vector2(387, -745)
	$Spikey.top_level = true
	$Spikey2.top_level = true
	$Spikey3.top_level = true
	$CollisionShape2D.disabled = false
	$Area2D/CollisionShape2D.disabled = false
	randomize()
	step = 0
	limit = 0
	reason = randi_range(3, 5)
	direction = randf() < 0.5
	if direction == false:
		global_position = Vector2(-548, -14)
	else:
		global_position = Vector2(348, -14)
	hp = maxhp
	Globalhealth.bosshp = hp
	Globalhealth.bossmax = maxhp
	enableshoot = 20

func _physics_process(delta: float) -> void:
	if spike1 == true:
		$Spikey.global_position.x = -60
		$Spikey.global_position.y += 15
	if spike2 == true:
		$Spikey2.global_position.x = -564
		$Spikey2.global_position.y += 15
		$Spikey3.global_position.x = 387
		$Spikey3.global_position.y += 15
	if leave == false:
		if direction == false:
			$CollisionShape2D.position = Vector2(5, -77)
			$AnimatedSprite2D.flip_h = false
		else:
			$CollisionShape2D.position = Vector2(75, -77)
			$AnimatedSprite2D.flip_h = true
	else:
		if direction == false:
			print("Move")
			global_position -= Vector2(5, 0)
			$CollisionShape2D.disabled = true
			$Area2D/CollisionShape2D.disabled = true
		else:
			print("Move")
			global_position += Vector2(5, 0)
			$CollisionShape2D.disabled = true
			$Area2D/CollisionShape2D.disabled = true
	pass


func _on_gun_timeout() -> void:
	if limit <= reason:
		if enableshoot <= 15:
			var shoot1 = bullet1.instantiate()
			if direction == false:
				shoot1.direction = false
				shoot1.global_position = Vector2(global_position.x + 100, global_position.y - 25)
			else:
				shoot1.direction = true
				shoot1.global_position = Vector2(global_position.x - 50, global_position.y - 25)
			shoot1.top_level = true
			add_child(shoot1)
			if stop == false:
				$AudioStreamPlayer2D.play()
				stop = true
			$AnimatedSprite2D.play("Fire")
			$Gun.start()
			enableshoot += 1
		elif enableshoot <= 40:
			$AudioStreamPlayer2D.stop()
			$AnimatedSprite2D.play("Idle")
			enableshoot += 1
		else:
			enableshoot = 0
			limit += 1
			stop = false
	else:
		if repeated2 == false:
			step = 1
			leave = true
			$Countdown.start()
			repeated2 = true
	pass # Replace with function body.


func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.name == "Player" and repeated == false and body.damage1 == false:
		# Added "body.damage1 == false" to prevent both collision.
		repeated = true
		body.ouch2()
		print("Hit")
		$Oof.start()
	pass # Replace with function body.


func _on_oof_timeout() -> void:
	repeated = false
	pass # Replace with function body.

func damage():
	#randomize()
	#$Metal.pitch_scale = randf_range(0.75, 1.25)
	#$Metal.volume_db = randf_range(-4, 2)
	#$Metal.play()
	hp -= 1
	Globalhealth.bosshp = hp
	if hp < 1:
		get_tree().change_scene_to_file("res://World/Betaversion.tscn")


func _on_countdown_timeout() -> void:
	if step == 0:
		pass
	elif step == 1:
		step = 2
		spike1 = true
		leave = false
		print("Wait2")
		$Countdown.start()
	elif step == 2:
		step = 3
		spike2 = true
		$Countdown.start()
	else:
		step = 0
		leave = false
		spike1 = false
		spike2 = false
		$Spikey.global_position = Vector2(-60, -745)
		$Spikey2.global_position = Vector2(-564, -745)
		$Spikey3.global_position = Vector2(387, -745)
		randomize()
		$CollisionShape2D.disabled = false
		$Area2D/CollisionShape2D.disabled = false
		step = 0
		limit = 0
		enableshoot = 20
		repeated2 = false
		reason = randi_range(3, 5)
		direction = randf() < 0.5
		if direction == false:
			global_position = Vector2(-548, -14)
		else:
			global_position = Vector2(348, -14)
	pass # Replace with function body.
