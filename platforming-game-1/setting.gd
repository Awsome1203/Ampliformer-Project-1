extends Node2D

var randomsong: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ThemeSoundtrack.stop()
	ThemeSoundtrack.stream = preload("res://Other/Project_1.mp3")
	ThemeSoundtrack.play()
	GlobalScript.enableability = true
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_h_slider_value_changed(value: float) -> void:
	var ok = AudioServer.get_bus_index("Music")
	AudioServer.set_bus_volume_db(ok, value)
	if value <= -20:
		AudioServer.set_bus_mute(ok, true)
	else:
		AudioServer.set_bus_mute(ok, false)
	pass # Replace with function body.


func _on_h_slider_2_value_changed(value: float) -> void:
	var ok = AudioServer.get_bus_index("Sound")
	AudioServer.set_bus_volume_db(ok, value)
	GlobalScript.soundlvl = value
	if value <= -20:
		AudioServer.set_bus_mute(ok, true)
		GlobalScript.soundlvl = -INF
	else:
		AudioServer.set_bus_mute(ok, false)
	pass # Replace with function body.


func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://menu.tscn")
	pass # Replace with function body.


func _on_button_pressed() -> void:
	if GlobalScript.easy == false:
		$Button.text = "Enabled"
		GlobalScript.easy = true
	else:
		$Button.text = "Disabled"
		GlobalScript.easy = false
	pass # Replace with function body.


func _on_button_3_pressed() -> void:
	randomsong = randi_range(0,6)
	randomize()
	if randomsong == 0:
		ThemeSoundtrack.stop()
		ThemeSoundtrack.stream = preload("res://Arid with Tumbleweed.mp3")
		$Label2.text = "Arid with Tumbleweed"
		ThemeSoundtrack.play()
	elif randomsong == 1:
		ThemeSoundtrack.stop()
		ThemeSoundtrack.stream = preload("res://Soundtrack 1.mp3")
		ThemeSoundtrack.play()
		$Label2.text = "The Soundtrack 1"
	elif randomsong == 2:
		ThemeSoundtrack.stop()
		ThemeSoundtrack.stream = preload("res://Untitled song (Nov 26, 2026 11_20 PM) 2.mp3")
		$Label2.text = "Urban Theme"
		ThemeSoundtrack.play()
	elif randomsong == 3:
		ThemeSoundtrack.stop()
		ThemeSoundtrack.stream = preload("res://One Warning Sign Contains Many Hazards!.mp3")
		$Label2.text = "One Warning Sign Contains Many Hazards!"
		ThemeSoundtrack.play()
	elif randomsong == 4:
		ThemeSoundtrack.stop()
		ThemeSoundtrack.stream = preload("res://Untitled song (Nov 24, 2026 2_26 PM) 4.mp3")
		$Label2.text = "Don't Mess With Me!"
		ThemeSoundtrack.play()
	elif randomsong == 5:
		ThemeSoundtrack.stop()
		ThemeSoundtrack.stream = preload("res://Untitled song (Nov 28, 2026 11_01 AM) 2.mp3")
		$Label2.text = "The Final Step"
		ThemeSoundtrack.play()
	else:
		ThemeSoundtrack.stop()
		ThemeSoundtrack.stream = preload("res://The Sky Is Blue..mp3")
		$Label2.text = "The Sky Is Blue."
		ThemeSoundtrack.play()
	pass # Replace with function body.
