extends Node

var card_library : Array[Card]

func _init() -> void:
	card_library = CardDataLoader.new().card_library

func find_card(find_code : String) -> Card:
	for card in card_library:
		if card.code == find_code:
			return card
	print("%s :Card not found" % find_code)
	return
