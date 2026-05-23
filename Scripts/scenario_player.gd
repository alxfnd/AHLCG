extends Node2D

@onready var player_hand = $PlayArea/PlayerHand

var card : PackedScene = preload("res://Scenes/card_ui.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var new_card = card.instantiate()
	new_card.load_card("01001")
	$ScenarioBoard/HBoxContainer.add_child(new_card)
	
	#TODO: Remove testing code
	#visual testing add 5 cards to hand
	var test_x = 0
	while test_x != 5:
		print("new card")
		test_x += 1
		var player_card = card.instantiate()
		player_card.load_card("0102%s" % test_x)
		player_hand.add_child(player_card)
