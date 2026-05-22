extends Card
class_name PlayerCard

enum CardClass {GUARDIAN, SEEKER, ROGUE, MYSTIC, SURVIVOR, NEUTRAL}

@export var health : int
@export var sanity : int
@export var card_class : CardClass
