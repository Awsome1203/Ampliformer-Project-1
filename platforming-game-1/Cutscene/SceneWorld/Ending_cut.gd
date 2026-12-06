extends Node2D

var frame = 0
var wait1 = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	frame = 0
	wait1 = false
	SoundSystem.stop()
	ThemeSoundtrack.stop()
	#ThemeSoundtrack.stream = preload("res://Cutscene/Introduction (1).mp3")
	#ThemeSoundtrack.volume_db = -4
	#ThemeSoundtrack.play()
	$Audio1.volume_db = 0 + GlobalScript.soundlvl
	$Audio2.volume_db = 0 + GlobalScript.soundlvl
	$Audio3.volume_db = 0 + GlobalScript.soundlvl
	$Audio4.volume_db = 0 + GlobalScript.soundlvl
	$Vocal.volume_db = 0 + GlobalScript.soundlvl
	$Sprite2D.texture = preload("res://Cutscene/Ending/Slide1.JPG")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if wait1 == false:
		if frame <= 0:
			$Timer.wait_time = 2.5
			$Timer.start()
			
			$Audio1.stream = preload("res://Sound Effects/Guitar.mp3")
			$Audio1.play()
			wait1 = true
		elif frame == 1:
			$Timer.wait_time = 2.5
			$Timer.start()
			
			$Audio1.stream = preload("res://Sound Effects/Footstep/freesound_community-concrete-footsteps-6752.mp3")
			$Audio1.play()
			$Sprite2D.texture = preload("res://Cutscene/Ending/Slide2.JPG")
			wait1 = true
		elif frame == 2:
			$Timer.wait_time = 2.5
			$Timer.start()
			$Audio1.stop()
			$Audio1.stream = preload("res://Sound Effects/Footstep/freesound_community-concrete-footsteps-6752.mp3")
			$Audio1.play()
			$Sprite2D.texture = preload("res://Cutscene/Ending/Slide3.JPG")
			wait1 = true
		elif frame == 3:
			$Timer.wait_time = 2.5
			$Timer.start()
			$Audio1.stop()
			$Sprite2D.texture = preload("res://Cutscene/Ending/Slide4.JPG")
			wait1 = true
		elif frame == 4:
			$Timer.wait_time = 5
			$Timer.start()
			$Vocal.stop()
			$Vocal.volume_db = 12 + GlobalScript.soundlvl
			$Vocal.stream = preload("res://Cutscene/Audio 1-4.mp3")
			$Vocal.play()
			$Sprite2D.texture = preload("res://Cutscene/Ending/Slide5.JPG")
			wait1 = true
		elif frame == 5:
			$Timer.wait_time = 5
			$Timer.start()
			$Vocal.stop()
			$Vocal.volume_db = 8 + GlobalScript.soundlvl
			$Vocal.stream = preload("res://Cutscene/Audio 2-2.mp3")
			$Vocal.play()
			$Sprite2D.texture = preload("res://Cutscene/Ending/Slide6.JPG")
			wait1 = true
		elif frame == 6:
			$Timer.wait_time = 5
			$Timer.start()
			$Vocal.stop()
			$Vocal.volume_db = 12 + GlobalScript.soundlvl
			$Vocal.stream = preload("res://Cutscene/Audio 3-2.mp3")
			$Vocal.play()
			$Sprite2D.texture = preload("res://Cutscene/Ending/Slide5.JPG")
			wait1 = true
		elif frame == 7:
			$Timer.wait_time = 4
			$Timer.start()
			$Vocal.stop()
			$Vocal.volume_db = 8 + GlobalScript.soundlvl
			$Vocal.stream = preload("res://Cutscene/Audio 2-2-2.mp3")
			$Vocal.play()
			$Sprite2D.texture = preload("res://Cutscene/Ending/Slide6.JPG")
			wait1 = true
		elif frame == 8:
			$Timer.wait_time = 2.5
			$Timer.start()
			$Vocal.stop()
			$Sprite2D.texture = preload("res://Cutscene/Ending/Slide7.JPG")
			wait1 = true
		elif frame == 9:
			$Timer.wait_time = 2.5
			$Timer.start()
			$Audio1.stop()
			$Audio1.stream = preload("res://Sound Effects/Footstep/freesound_community-concrete-footsteps-6752.mp3")
			$Audio1.play()
			$Sprite2D.texture = preload("res://Cutscene/Ending/Slide8.JPG")
			wait1 = true
		elif frame == 10:
			$Timer.wait_time = 2.5
			$Timer.start()
			$Audio1.stop()
			$Sprite2D.texture = preload("res://Cutscene/Ending/Slide9.JPG")
			wait1 = true
		elif frame == 11:
			$Timer.wait_time = 2.5
			ThemeSoundtrack.stream = preload("res://Cutscene/Introduction (1).mp3")
			ThemeSoundtrack.volume_db = -4 + GlobalScript.soundlvl
			ThemeSoundtrack.play()
			$Timer.start()
			$Audio1.stop()
			$Sprite2D.texture = preload("res://Cutscene/Intro/Slide2.JPG")
			wait1 = true
		elif frame == 12:
			$Timer.wait_time = 7
			$Timer.start()
			
			$Audio1.stream = preload("res://Cutscene/SoundEffects/freesound_community-tapping-spacebar-102841.mp3")
			$Audio2.stream = preload("res://Cutscene/SoundEffects/u_3x9ga8wevj-walking-sound-effect-272246.mp3")
			$Audio3.stream = preload("res://Cutscene/SoundEffects/freesound_community-laser-pistol-shooting-95497.mp3")
			
			$Audio1.play()
			$Audio2.play()
			$Audio3.play()
			
			$Sprite2D.texture = preload("res://Cutscene/Intro/Slide3.JPG")
			wait1 = true
		elif frame == 13:
			$Timer.wait_time = 3
			$Timer.start()
			
			$Audio1.stop()
			$Audio2.stop()
			$Audio3.stop()
			
			$Audio4.stream = preload("res://Sound Effects/u_b32baquv5u-8-bit-explosion-10-340462.mp3")
			
			$Audio4.play()
			
			$Sprite2D.texture = preload("res://Cutscene/Intro/Slide3.JPG")
			wait1 = true
		elif frame == 14:
			$Timer.wait_time = 3
			$Timer.start()
			
			ThemeSoundtrack.stop()
			$Audio1.stream = preload("res://Cutscene/SoundEffects/ezanarini-air-ambience-234180.mp3")
			
			$Audio1.volume_db = -4 + GlobalScript.soundlvl
			$Audio1.play()
			$Sprite2D.texture = preload("res://Cutscene/Intro/Slide4.JPG")
			wait1 = true
		elif frame == 15:
			$Timer.wait_time = 15
			$Timer.start()
			$Vocal.stop()
			$Vocal.volume_db = 4 + GlobalScript.soundlvl
			$Vocal.stream = preload("res://Cutscene/Audio 2-3.mp3")
			$Vocal.play()
			$Sprite2D.texture = preload("res://Cutscene/Ending/Slide10.JPG")
			wait1 = true
		elif frame == 16:
			$Timer.wait_time = 2.5
			$Timer.start()
			$Audio1.stop()
			$Sprite2D.texture = preload("res://Cutscene/Ending/Slide11.JPG")
			wait1 = true
		elif frame == 17:
			$Timer.wait_time = 7
			$Timer.start()
			ThemeSoundtrack.stream = preload("res://Cutscene/Introduction (1).mp3")
			ThemeSoundtrack.volume_db = -4 + GlobalScript.soundlvl
			ThemeSoundtrack.play()
			
			$Audio1.stop()
			$Audio2.stop()
			$Audio3.stop()
			$Audio1.stream = preload("res://Cutscene/SoundEffects/freesound_community-tapping-spacebar-102841.mp3")
			$Audio2.stream = preload("res://Cutscene/SoundEffects/u_3x9ga8wevj-walking-sound-effect-272246.mp3")
			$Audio3.stream = preload("res://Cutscene/SoundEffects/freesound_community-laser-pistol-shooting-95497.mp3")
			
			$Audio1.play()
			$Audio2.play()
			$Audio3.play()
			
			$Sprite2D.texture = preload("res://Cutscene/Intro/Slide3.JPG")
			wait1 = true
		elif frame == 18:
			$Timer.wait_time = 3
			$Timer.start()
			
			$Audio1.stop()
			$Audio2.stop()
			$Audio3.stop()
			
			$Audio4.stream = preload("res://Sound Effects/freesound_community-ding-36029.mp3")
			
			$Audio4.play()
			
			$Sprite2D.texture = preload("res://Cutscene/Intro/Slide3.JPG")
			wait1 = true
		elif frame == 19:
			$Timer.wait_time = 3
			$Timer.start()
			
			$Sprite2D.texture = preload("res://Cutscene/Ending/Slide12.JPG")
			wait1 = true
		elif frame == 20:
			$Timer.wait_time = 12
			$Timer.start()
			$Vocal.stop()
			$Vocal.volume_db = 4 + GlobalScript.soundlvl
			$Vocal.stream = preload("res://Cutscene/Audio 2-4.mp3")
			$Vocal.play()
			$Sprite2D.texture = preload("res://Cutscene/Intro/Slide3.JPG")
			wait1 = true
		else:
			ThemeSoundtrack.stop()
			GlobalScript.checkpos = Vector2(-3271.0, 42.0)
			get_tree().change_scene_to_file("res://World/TheEnd.tscn")
	pass

func _on_timer_timeout() -> void:
	frame += 1
	wait1 = false
	pass # Replace with function body.


func _on_button_pressed() -> void:
	GlobalScript.checkpos = Vector2(-3271.0, 42.0)
	get_tree().change_scene_to_file("res://World/TheEnd.tscn")
	pass # Replace with function body.
