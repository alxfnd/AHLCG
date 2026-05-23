extends Node
class_name CardPile

var card_pile : Array[Card] = []

# Index 0 = Top of pile

func draw() -> Card:
	return card_pile.pop_front()

func draw_x(x : int) -> Array[Card]:
	var cards_drawn : Array[Card] = []
	while cards_drawn.size() != x:
		cards_drawn.append(card_pile.pop_front())
	return cards_drawn

func peek(x : int) -> Array[Card]:
	return card_pile.slice(0, x)

func add_card(card : Card, at_bottom : bool) -> void:
	if at_bottom:
		card_pile.append(card)
	else:
		card_pile.insert(0, card)

func shuffle_pile() -> void:
	card_pile.shuffle()

func get_all_cards() -> Array[Card]:
	return card_pile

func clear_pile() -> void:
	card_pile = []
