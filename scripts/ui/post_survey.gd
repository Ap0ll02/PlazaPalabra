extends "res://scripts/ui/survey_base.gd"
## First post-task questionnaire from the study protocol.

const QUESTIONS := [
	{"id": "favorite_part", "type": "text", "prompt": "What was your favorite part of the game?"},
	{"id": "enjoyed_game", "type": "likert5", "prompt": "I enjoyed the game."},
	{"id": "learned_nothing", "type": "likert5", "prompt": "I feel like I didn't learn anything."},
	{"id": "learning_engagement", "type": "likert5", "prompt": "I think the game combines learning and engaging mechanics very well."},
	{"id": "combat_boring", "type": "likert5", "prompt": "I think the combat system is boring."},
	{"id": "spell_mastery_useful", "type": "likert5", "prompt": "I think the spell mastery system is useful."},
	{"id": "ueq_supportive", "type": "bipolar7", "prompt": "Decide as spontaneously as possible which opposing term better describes the game. Choose one of seven positions for each pair.", "left": "obstructive", "right": "supportive"},
	{"id": "ueq_easy", "type": "bipolar7", "left": "complicated", "right": "easy"},
	{"id": "ueq_efficient", "type": "bipolar7", "left": "inefficient", "right": "efficient"},
	{"id": "ueq_clear", "type": "bipolar7", "left": "confusing", "right": "clear"},
	{"id": "ueq_exciting", "type": "bipolar7", "left": "boring", "right": "exciting"},
	{"id": "ueq_interesting", "type": "bipolar7", "left": "not interesting", "right": "interesting"},
	{"id": "ueq_inventive", "type": "bipolar7", "left": "conventional", "right": "inventive"},
	{"id": "ueq_leading_edge", "type": "bipolar7", "left": "usual", "right": "leading edge"},
]

func _get_config() -> Dictionary:
	return {
		"title": "A Few Questions About Your Experience",
		"questions": QUESTIONS,
		"filename": "survey_post.json",
		"next_scene": "res://scenes/world/TownReturn.tscn",
	}

func _on_submit_pressed() -> void:
	var entering_second_portion: bool = _unanswered_count() == 0 and _get_config().next_scene == "res://scenes/world/TownReturn.tscn"
	super._on_submit_pressed()
	if entering_second_portion:
		StudySession.begin_second_portion()
