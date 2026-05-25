extends Resource
class_name CampaignData

@export var campaign_name : String
@export var campaign_description : String
var campaign_poster
var campaign_background
@export var all_scenarios : Array[ScenarioData]
@export var campaign_encounter_sets : Array[EncounterSet]

func retrieve_encounter_set(encounter_set_name: String) -> EncounterSet:
	for encounter_set in campaign_encounter_sets:
		if encounter_set.encounter_set_name == encounter_set_name:
			return encounter_set
	#TODO: Error handling
	return
