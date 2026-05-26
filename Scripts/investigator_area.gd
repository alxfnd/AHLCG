extends CanvasLayer

@onready var player_hand = $PlayerHand
var card_ui : PackedScene = preload("res://Scenes/card_ui.tscn")
var player_card_pile : CardPile
@export var player_investigator : PlayerInvestigator
var asset_area
var threat_area

@onready var draw_count_label = $DrawPile/DrawCount

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player_card_pile = player_investigator.load_deck()
	player_card_pile.shuffle_pile()
	for i in range(5):
		draw_card()
	draw_count_label.text = String.num(len(player_card_pile.card_pile))

func draw_card() -> void:
	var new_card_ui = card_ui.instantiate()
	new_card_ui.load_card(player_card_pile.draw())
	player_hand.add_child(new_card_ui)
	draw_count_label.text = String.num(len(player_card_pile.card_pile))

func _on_draw_card_pressed() -> void:
	draw_card()
