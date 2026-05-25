extends Resource
class_name StarterDeck

@export var investigator_name : String
@export var investigator_deck : Array[Card]

func load_deck() -> CardPile:
	var new_deck = CardPile.new()
	new_deck.add_cards(new_deck)
	return new_deck
