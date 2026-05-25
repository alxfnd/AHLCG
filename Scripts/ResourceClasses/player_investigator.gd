extends Resource
class_name PlayerInvestigator

var id : int
@export var investigator_name : String
@export var investigator_deck : Array[Card]
var gained_exp : int = 0
var spend_exp : int = 0


func load_deck() -> CardPile:
	var new_deck = CardPile.new()
	new_deck.add_cards(new_deck)
	return new_deck
