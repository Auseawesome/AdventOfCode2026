class_name RelativeLoc
extends LocProvider

var offset: Vector2i
var from: String

func _init(x: int, y: int, f: String):
	offset = Vector2i(x, y)
	from = f

func get_loc(locMap: Dictionary[String, LocProvider]) -> Vector2i:
	return offset + locMap[from].get_loc(locMap)
