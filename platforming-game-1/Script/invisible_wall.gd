extends CharacterBody2D



func _ready() -> void:
	$Label.text = "Give 5000 Coins to invisible wall,\nso invisible wall can now finally rest now."
	pass


func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.name == "Player" and GlobalScript.coin >= 5000:
		$CollisionShape2D.queue_free()
		GlobalScript.coin -= 5000
		$AudioStreamPlayer2D.play()
		$Label.text = "Thank You! :)"
	pass # Replace with function body.
