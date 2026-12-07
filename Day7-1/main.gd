extends Node

var locMap: Dictionary[String, LocProvider] = {}

func _ready() -> void:
	var file = FileAccess.open("res://data.txt", FileAccess.READ)
	while !file.eof_reached():
		var line = file.get_line()
		if line == "":
			continue
		parseLoc(line)
	
	print(locMap.SHOVEL.get_loc(locMap))

func parseLoc(input: String) -> void:
	var words = input.split(" ")
	var id = words[0]
	
	if words[2] == "at":
		var coords = words[3].split(",")
		var absolute = AbsLoc.new(int(coords[0]), int(coords[1]))
		locMap[id] = absolute
		return
	
	if words[2] == "between":
		var first = words[3]
		var second = words[5]
		var between = BetweenLoc.new(first, second)
		locMap[id] = between
		return
	
	var offset = words[2].split(",")
	var from = words[4]
	var relative = RelativeLoc.new(int(offset[0]), int(offset[1]), from)
	locMap[id] = relative
	return
