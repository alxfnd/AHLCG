extends Control
class_name CardUI

var card : Card
var card_size : Vector2
const CARD_SIZE_MAX : Vector2 = Vector2(209,105)
# I think the card sizes need to be formatted before placed in the project
# Should card sizes be a percentage of the screen?
# Need to fix placement of the cards so that are forced on the screen
# Designing for mobile, need a smart way of viewing large style card previews

func load_card(card_code : String):
	card = CardLibrary.find_card(card_code)
	$TextureRect.texture = card.card_image

func adjust_size():
	$TextureRect.scale = Vector2(0.5,0.5)
	pass

func _size():
	card_size = $TextureRect.size * $TextureRect.scale
	return card_size
