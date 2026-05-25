extends Resource
class_name CampaignData

enum DIFFICULTY {EASY, STANDARD, HARD, EXPERT}

var campaign_name : String
var campaign_description : String
var campaign_poster
var campaign_background
var all_scenarios : Array
var played_scenarios : Array
var unplayed_scenarios : Array
var investigator_count : int
var investigator_players : Array

#Does this belong in Campaign Data or Campaign Manager?
var campaign_difficulty : DIFFICULTY

@export var campaign_encounter_sets : Array[EncounterSet]

func retrieve_encounter_set(set_name: String) -> EncounterSet:
	for set in campaign_encounter_sets:
		if set.set_name == set_name:
			return set
	#TODO: Error handling
	return
