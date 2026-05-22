extends Control
class_name CardUI

var card : Card

func load_card(card_code : String):
	card = CardLibrary.find_card(card_code)
	$TextureRect.texture = card.card_image
	$TextureRect.scale = Vector2(0.5,0.5)
