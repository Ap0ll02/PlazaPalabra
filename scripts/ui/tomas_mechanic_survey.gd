extends "res://scripts/ui/survey_base.gd"
## The same three ratings follow each Tomas practice fight.

const QUESTIONS := [
	{"id": "enjoyed", "type": "likert5", "prompt": "I enjoyed this combat."},
	{"id": "learning_difficult", "type": "likert5", "prompt": "Learning the Spanish in this combat was difficult."},
	{"id": "enemy_clarity", "type": "likert5", "prompt": "It was clear what the enemy would do next."},
]

func _spar_number() -> int:
	return 2 if GameState.has_flag("tomas_spar_2_done") else 1

func _get_config() -> Dictionary:
	var spar := _spar_number()
	return {
		"title": "After Practice Fight %d" % spar,
		"questions": QUESTIONS,
		"filename": "survey_tomas_spar_%d.json" % spar,
		"next_scene": "res://scenes/world/Town.tscn",
	}

func _on_submit_pressed() -> void:
	if _unanswered_count() > 0:
		super._on_submit_pressed()
		return
	var spar := _spar_number()
	StudySession.log_event("tomas_mechanic_survey", {
		"spar": spar,
		"mechanic": StudySession.mechanic_for_encounter("tomas_spar_%d" % spar),
	})
	GameState.set_flag("tomas_spar_%d_survey_done" % spar)
	super._on_submit_pressed()
