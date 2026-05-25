extends Resource
class_name CampaignTracker

enum DIFFICULTY {EASY, STANDARD, HARD, EXPERT}

@export var campaign : CampaignData
@export var investigator_count : int
@export var investigator_players : Array[PlayerInvestigator]
@export var played_scenarios : Array[ScenarioData]
@export var unplayed_scenarios : Array[ScenarioData]

var campaign_difficulty : DIFFICULTY
