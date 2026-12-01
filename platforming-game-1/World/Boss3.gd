extends Node2D

# Rain Sound Effect by Jurij (SoundReality)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalScript.level = 3
	GlobalScript.checkpos = Vector2(-999, -999)
	GlobalScript.previouscheck = null
	ThemeSoundtrack.stop()
	ThemeSoundtrack.stream = preload("res://Other/The Final Step2.mp3")
	ThemeSoundtrack.play()
	GlobalScript.enableability = true
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
