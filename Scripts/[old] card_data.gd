extends Node

var card_data_list : Array[Dictionary]
var data_received : Array

func _ready() -> void:
	var file = FileAccess.open("res://Assets/JSON Data/AHLCG_core_set.json",FileAccess.READ)
	var content = file.get_as_text()

	var json = JSON.new()
	var error = json.parse(content)
	if error == OK:
		data_received = json.data
	
	for card_data in data_received:
		var item : Dictionary = {}
		item["name"] = card_data["name"]
		item["code"] = card_data["code"]
		card_data_list.append(item)
