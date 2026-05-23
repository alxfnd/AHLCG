extends Node2D

@onready var player_hand = $PlayArea/PlayerHand

var new_card : PackedScene = preload("res://Scenes/card_ui.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var card = new_card.instantiate()
	card.load_card("01001")
	$ScenarioBoard/HBoxContainer.add_child(card)
	print(card._size())
	
	#TODO: Remove testing code
	#visual testing add 5 cards to hand
	var test_x = 0
	while test_x != 5:
		test_x += 1
		var player_card = new_card.instantiate()
		player_card.load_card("01020")
		player_hand.add_child(player_card)
