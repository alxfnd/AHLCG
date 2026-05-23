extends Control
class_name CardUI

var _card : Card
const CARD_SIZE_MAX_PORTRAIT : Vector2 = Vector2(300,419)
const CARD_SIZE_MAX_LANDSCAPE : Vector2 = Vector2(419,300)
const DEFAULT_SCALE : Vector2 = Vector2(0.25,0.25)
# I think the card sizes need to be formatted before placed in the project
# Should card sizes be a percentage of the screen?
# Need to fix placement of the cards so that are forced on the screen
# Designing for mobile, need a smart way of viewing large style card previews

func load_card(card_code : String):
	_card = CardLibrary.find_card(card_code)
	if _card.orientation_landscape:
		$TextureRect.size = CARD_SIZE_MAX_LANDSCAPE
	else:
		$TextureRect.size = CARD_SIZE_MAX_PORTRAIT
	$TextureRect.texture = _card.card_image

func _size():
	return $TextureRect.size
