extends Node2D

@onready var card_data = $CardData
@onready var item_list = $ItemList
@onready var texture_rect = $TextureRect
var card_texture: Texture

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not card_data.is_node_ready():
		await card_data.ready
	
	for item in card_data.card_data_list:
		item_list.add_item(item["name"])


func _on_item_list_item_selected(index: int) -> void:
	var card_texture_path := "res://Assets/Images/%s." % card_data.card_data_list[index]["code"]
	var jpg_path := card_texture_path + "jpg"
	var png_path := card_texture_path + "png"
	if FileAccess.file_exists(jpg_path):
		card_texture = load(jpg_path)
	else:
		card_texture = load(png_path)
		
	texture_rect.texture = card_texture
