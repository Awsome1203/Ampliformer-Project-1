extends ProgressBar

var condition = 3

# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	if GlobalScript.easy == false:
		max_value = 3
		condition = 3
	else:
		max_value = 12
		condition = 12
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	value = Globalhealth.health * condition / Globalhealth.maxhealth
	pass
