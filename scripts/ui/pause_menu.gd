extends CanvasLayer
## Escape menu during gameplay. Optional-play quitting leads to Post 2.

@onready var overlay: Control = $Overlay
@onready var resume_button: Button = $Overlay/Panel/Margin/VBox/ResumeButton
@onready var quit_button: Button = $Overlay/Panel/Margin/VBox/QuitButton

func _ready() -> void:
	resume_button.pressed.connect(_resume)
	quit_button.pressed.connect(_quit)

func _unhandled_input(event: InputEvent) -> void:
	if not (event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_ESCAPE):
		return
	if overlay.visible:
		_resume()
	elif _in_gameplay_scene():
		overlay.show()
		get_tree().paused = true
		resume_button.grab_focus()
	get_viewport().set_input_as_handled()

func _in_gameplay_scene() -> bool:
	var scene := get_tree().current_scene
	return scene != null and scene.is_in_group("gameplay_scene")

func _resume() -> void:
	overlay.hide()
	get_tree().paused = false

func _quit() -> void:
	var optional_play := StudySession.portion_number == 2
	StudySession.log_event("gameplay_quit", {"during_optional_play": optional_play})
	_resume()
	_clear_gameplay_overlays()
	var next_scene := "res://scenes/ui/FollowUpSurvey.tscn" if optional_play else "res://scenes/ui/MainMenu.tscn"
	get_tree().change_scene_to_file(next_scene)

func _clear_gameplay_overlays() -> void:
	Combat.is_open = false
	Combat.overlay.hide()
	Lesson.is_open = false
	Lesson.overlay.hide()
	Dialogue.is_open = false
	Dialogue.panel.hide()
	Spellbook.is_open = false
	Spellbook.overlay.hide()
