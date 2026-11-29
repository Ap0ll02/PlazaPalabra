extends "res://scripts/ui/survey_base.gd"
## Final questions after optional continued play.

const QUESTIONS := [
	{"id": "stop_reason", "type": "text", "prompt": "Why did you decide to stop playing the game?"},
	{"id": "praise_criticism", "type": "text", "prompt": "Please describe any praises or criticisms of the game you would like to."},
	{"id": "more_language_games", "type": "text", "prompt": "Would you consider playing more language learning video games? (You may simply answer Yes or No, or explain further.)"},
]

func _get_config() -> Dictionary:
	return {
		"title": "After the Second Portion",
		"questions": QUESTIONS,
		"filename": "survey_post_final.json",
		"next_scene": "res://scenes/ui/RecallQuiz.tscn",
	}
