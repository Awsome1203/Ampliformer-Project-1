extends TileMapLayer

var types = {}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var cam = get_viewport().get_visible_rect()
	var size = tile_set.tile_size
	for i in get_used_cells():
		var local = map_to_local(i)
		var tile2 = Rect2(local, size)
		if cam.intersects(tile2):
			if i not in types:
				_load2(i)
		else:
			if i in types:
				_unload2(i)
	pass

func _load2(ok):
	types[ok] = true

func _unload2(ok):
	types.erase(ok)
