extends Resource
class_name Card

enum Type {ACT, AGENDA, ASSET, ENEMY, ENEMYLOCATION, EVENT, INVESTIGATOR, KEY, LOCATION, SCENARIO, SKILL, STORY, TREACHERY}

@export var code : String
@export var type : Type
@export var name : String
@export var card_image : Texture
@export var card_image_back : Texture
@export var orientation_landscape : bool = false
