extends Node
class_name CardDataLoader

var card_data_list : Array[Dictionary]
var data_received : Array
var card_library : Array[Card]
var card_resource : Resource
var new_card : Card

func _init() -> void:
	# Load JSON data
	var file = FileAccess.open("res://Assets/JSON Data/AHLCG_core_set.json",FileAccess.READ)
	var content = file.get_as_text()
	var json = JSON.new()
	var error = json.parse(content)
	if error == OK:
		data_received = json.data
	
	for card_data in data_received:
		new_card = load("res://Assets/CardResources/%s.tres" % card_data["code"])
		card_library.append(new_card)
	
	"""
		var item : Dictionary = {}
		item["code"] = card_data["code"]		
		item["name"] = card_data["name"]
		card_data_list.append(item)
	
	for item : Dictionary in card_data_list:
		#card_resource = load("res://Assets/CardResources/%s.tres" % item["code"])
		var file_path = "res://Assets/CardResources/%s.tres" % item["code"]
		if not FileAccess.file_exists(file_path):
			var new_resource = Card.new()
			new_resource.code = item["code"]
			new_resource.name = item["name"]
			var save_result = ResourceSaver.save(new_resource, file_path)
			if save_result != OK:
				print(save_result)
		#new_card = load("res://Assets/CardResources/%s.tres" % item["code"])
		#TODO: Remove testing code
		if item["code"] in ["01001","01020"]:
			card_library.append(new_card)
	"""
