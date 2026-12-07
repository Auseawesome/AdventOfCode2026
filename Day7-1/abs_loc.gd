class_name AbsLoc
extends LocProvider

var loc: Vector2i

func _init(x: int, y: int):
	loc = Vector2i(x, y)

func get_loc(_locMap: Dictionary[String, LocProvider]) -> Vector2i:
	return loc
