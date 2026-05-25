extends Resource
class_name ScenarioData

@export var scenario_name : String
@export var scenario_chaos_bag : Dictionary
@export var scenario_card : Array[Card]
@export var scenario_agenda : Array[Card]
@export var scenario_act : Array[Card]
@export var scenario_locations : Array[Card]
@export var set_aside : Array[Card]
@export var scenario_encounter_sets : Array[EncounterSet]
var story_text : Array[String]
var story_triggers
