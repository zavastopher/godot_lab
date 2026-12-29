extends Node

@export
var lives : int = 4

func _ready() -> void:
	print("Hello from Godot Lab! - Tzinaca")
	var speed := 250.5
	var lives = 3
	var player_name := "Wick"
	var has_key := false
	print(player_name, " has ", lives, " lives")
	print("Now ", lives)
	print(greet(player_name))
	print(greet(player_name,5))
	print(grade(10))
	print(grade(20))
	print(grade(100))
	print(grade(80))
	print(describe("sword"))
	print(describe("potion"))
	var bag: Array[String] = ["key", "map"]
	bag.append("lamp")
	print(bag, " holds ", bag.size(), " items")
	print("First: ", bag[0], ", last: ", bag[-1])
	if bag.has("map"):
		bag.erase("map")
	for item in bag:
		print("In the bag: ", item)
	var prices := {"potion": 10, "sword": 50, "axe": 20 , "gold": 100, "silver": 90}
	prices["shield"] = 30
	print(prices["sword"], " ", prices.get("bow", 0))
	for item_name in prices:
		print(item_name, " costs ", prices[item_name])
	print(most_expensive_item(prices))
	print(bag.all(is_short_word))
	print(bag.any(is_short_word))
	var side_bag: Array[String] = ["hemp rope", "knife", "torch"]
	print("Side bag before assignment: ", side_bag)
	side_bag.assign(bag)
	print("Side bag after assignment: ", side_bag)
	print("Start with this many lives: ", lives)
	for i in range(4):
		lose_life()
	

func is_short_word(word: String) -> bool:
	return word.length() < 4

func greet(who: String, times: int = 1) -> String:
	return("Hello, %s! " % who).repeat(times)

func grade(score: int) -> String:
	if score >= 90:
		return "gold"
	elif score >= 50:
		return "silver"
	else:
		return "bronze"

func describe(item: String) -> String:
	match item:
		"sword", "axe":
			return "weapon"
		"potion":
			return "drink"
		_:
			return "unknown"

# note: while this function works, depending on how godot's max function works it will spit out the first value worth that amount
# meaning collisions on price are not explicitly handled.
func most_expensive_item(prices: Dictionary) -> String:
	var max_val : int = prices.values().max()
	var max_item : String = prices.find_key(max_val)
	return str("most expensive item is %s worth %dgp" % [max_item,max_val])

func lose_life() -> void:
	if lives > 0:
		lives -= 1
	if lives < 1:
		print("Game Over")
	else:
		print(lives)
	
