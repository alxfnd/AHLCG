extends Node2D

var current_scenario : ScenarioData

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_new_scenario(load("res://Assets/Campaigns/NotZ/the_gathering.tres"))

func load_new_scenario(_scenario_data : ScenarioData):
	pass

func place_location():
	pass

func place_investigator():
	pass

func place_enemy():
	pass

func load_agenda():
	pass

func load_act():
	pass

func load_scenario_card():
	pass

func load_story_card():
	pass

#Story triggers are set, with queued events. Actions emit signals which the scenario player detects and the story triggers listen
func set_story_triggers():
	pass

func update_story_triggers():
	pass
