extends "res://scripts/ui/survey_base.gd"
## Participant background questions from the study protocol.

const QUESTIONS := [
	{"id": "gamer", "type": "choice", "prompt": "Would you consider yourself a gamer?",
		"choices": ["1 = Not at all", "2 = Slightly", "3 = Moderately", "4 = Very much", "5 = Extremely"]},
	{"id": "profession", "type": "text", "prompt": "What is your profession? (For example, student or employed)"},
	{"id": "prior_spanish", "type": "choice", "prompt": "How much Spanish experience do you have?",
		"choices": ["None", "Beginner", "Intermediate", "Advanced", "Fluent"]},
	{"id": "age_eligible", "type": "choice", "prompt": "Are you 18 or older?",
		"choices": ["Yes", "No"]},
	{"id": "learning_mode", "type": "choice", "prompt": "What mode of Spanish would you most like to learn?",
		"choices": ["Speaking", "Reading", "Writing", "Listening"]},
]

func _get_config() -> Dictionary:
	return {
		"title": "Before You Begin",
		"questions": QUESTIONS,
		"filename": "survey_pre.json",
		"next_scene": "res://scenes/world/Intro.tscn",
	}

func _ready() -> void:
	super._ready()
	var age_choice: OptionButton = _answer_controls["age_eligible"].control
	age_choice.item_selected.connect(_on_age_selected)

func _on_age_selected(index: int) -> void:
	var age_choice: OptionButton = _answer_controls["age_eligible"].control
	if age_choice.get_item_text(index) == "No":
		StudySession.reset_for_new_session()
		get_tree().change_scene_to_file("res://scenes/ui/MainMenu.tscn")

func _on_submit_pressed() -> void:
	if _unanswered_count() > 0:
		super._on_submit_pressed()
		return
	if StudySession.pending_participant_code != "":
		StudySession.configure(StudySession.pending_participant_code)
	super._on_submit_pressed()
