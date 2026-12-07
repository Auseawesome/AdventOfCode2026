class_name BetweenLoc
extends LocProvider

var first: String
var second: String

func _init(f: String, s: String):
	first = f
	second = s

func get_loc(locMap: Dictionary[String, LocProvider]) -> Vector2i:
	return (locMap[first].get_loc(locMap) + locMap[second].get_loc(locMap)) / 2
