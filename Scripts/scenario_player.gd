extends Node2D

var new_card : PackedScene = preload("res://Scenes/card_ui.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var card = new_card.instantiate()
	card.load_card("01001")
	$ScenarioBoard/HBoxContainer.add_child(card)
	pass # Replace with function body.
