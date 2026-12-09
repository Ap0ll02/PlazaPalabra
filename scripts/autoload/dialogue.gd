extends CanvasLayer
## Generic, data-driven dialogue box. Any NPC/interactable just hands it a
## dialogue dict + a starting node id -- no scene/UI changes needed to
## add or edit dialogue content, only the data.
##
## Dialogue dict shape (see scripts/world/npcs/*.gd for real examples):
##   {
##     "node_id": {
##       "speaker": String,        # optional, falls back to the default
##                                 # speaker passed to start()
##       "portrait": String,       # optional portrait id for speakers without
##                                 # a fixed portrait,
##                                 # falls back to the default portrait passed
##                                 # to start(). Loads
##                                 # res://assets/portraits/<id>.png; if the
##                                 # file doesn't exist yet, a labeled
##                                 # placeholder shows instead.
##       "text": String,
##       "on_enter": String,       # optional action name, broadcast via
##                                 # action_triggered when this node shows
##       "next": String,           # node id to advance to ("end" or "" closes)
##       "choices": [              # optional; if present, "next" is ignored
##         {"text": String, "next": String},
##         ...
##       ],
##     },
##     ...
##   }

signal action_triggered(action: String)
signal dialogue_ended

## Caption text is the stable key for the supplied numbered recordings.
const VOICE_LINES := {
	"¡Por Favor! Can you help me? Some men just stole my coin!": "res://sounds/Mira/mira_1.ogg",
	"Could you help me look for clues near the market stalls?": "res://sounds/Mira/mira_2.ogg",
	"Thank you! ¡Gracias! I think just searching around these market stalls might be a good start...": "res://sounds/Mira/mira_3.ogg",
	"Oh... please come back if you change your mind. This world could use more heroes.": "res://sounds/Mira/mira_4.ogg",
	"Did you find anything yet?": "res://sounds/Mira/mira_5.ogg",
	"You found something! A note...": "res://sounds/Mira/mira_6.ogg",
	"This note, I don't know, 'No Lo Se' what it means. Perhaps Tomas, near the well, will have an idea!": "res://sounds/Mira/mira_7.ogg",
	"Go talk to him!": "res://sounds/Mira/mira_8.ogg",
	"Please be careful! There are three of them!": "res://sounds/Mira/mira_9.ogg",
	"You did it! You beat them all! And you found my money?": "res://sounds/Mira/mira_10.ogg",
	"Thank you, truly! I wish I could repay you properly...": "res://sounds/Mira/mira_11.ogg",
	"Wait! One of the bandits dropped a scroll when he ran. Please, take it. Maybe it can help you.": "res://sounds/Mira/mira_12.ogg",
	"Thank you again. Oh... where is Tomas? He was here just this morning.": "res://sounds/Mira/mira_13.ogg",
	"One of the bandits said he was taken. I have no idea what happened to him.": "res://sounds/Mira/mira_14.ogg",
	"Please, will you look for him? The jungle path to the east is where the bandits came from.": "res://sounds/Mira/mira_15.ogg",
	"Please find Tomas. The jungle path to the east is where the bandits came from.": "res://sounds/Mira/mira_16.ogg",
	"Be careful! There are bandits all around me!": "res://sounds/Mira/mira_17.ogg",
	"Hola, a traveler I take it?": "res://sounds/Tomas/tomas_1.ogg",
	"Ah, Mira sent you. I heard about the robbery.": "res://sounds/Tomas/tomas_2.ogg",
	"That note... I know that handwriting. There's a thief who hides out in the old ruins east of town. They call him Sombra.": "res://sounds/Tomas/tomas_3.ogg",
	"Are you sure you want to go after him?": "res://sounds/Tomas/tomas_4.ogg",
	"Words are your best weapon, you may not be from around here, but I can teach you what I know.": "res://sounds/Tomas/tomas_5.ogg",
	"Listen close, and use these incantations, they will help if things get messy...": "res://sounds/Tomas/tomas_6.ogg",
	"Follow the path east out of town. And be careful.": "res://sounds/Tomas/tomas_7.ogg",
	"Sorry, I'm busy. Maybe ask Mira about her missing money first.": "res://sounds/Tomas/tomas_8.ogg",
	"The ruins are east of town. Good luck.": "res://sounds/Tomas/tomas_9.ogg",
	"You came all the way out here for me. Thank you. Sombra was only a piece of something bigger.": "res://sounds/Tomas/tomas_10.ogg",
	"But that is a story for another day. Let's go home.": "res://sounds/Tomas/tomas_11.ogg",
	"Tch. You followed me all the way out here?": "res://sounds/sombra/sombra.ogg",
	"Those coins are mine now. Go home, traveler.": "res://sounds/sombra/sombra_2.ogg",
	"Bold. Let's see what you've got.": "res://sounds/sombra/sombra_3.ogg",
	"Talk? Ha! Let's see if you can string a sentence together.": "res://sounds/sombra/sombra_4.ogg",
	"Back for more? Then speak up this time.": "res://sounds/sombra/sombra_5.ogg",
	"Tch... enough! Take your coins back. Who taught you to talk like that?": "res://sounds/sombra/sombra_6.ogg",
	"Ha! Come back when you can string a sentence together.": "res://sounds/sombra/sombra_7.ogg",
	"So you followed me all the way here. Persistent, aren't you?": "res://sounds/sombra/sombra_8.ogg",
	"Last time I held back. This time, I won't.": "res://sounds/sombra/sombra_9.ogg",
	"Voy a vencerte... I will defeat you.": "res://sounds/sombra/sombra_10.ogg",
	"Back for more? Good. I was just getting warmed up.": "res://sounds/sombra/sombra_11.ogg",
	"Impossible... You speak better than you did before.": "res://sounds/sombra/sombr_12.ogg",
	"Fine. Take your old man. The cage is open. But I wasn't working alone...": "res://sounds/sombra/sombra_13.ogg",
	"Ha! Is that all? Practice, then come back.": "res://sounds/sombra/sombra_14.ogg",
	"Hey, you! That scroll is mine now. Hand it over!": "res://sounds/bandit/bandit_1.ogg",
	"No? Then I'll take it the hard way!": "res://sounds/bandit/bandit_2.ogg",
	"Well, well, look who's here! Hand over those coins and maybe we leave the lady alone.": "res://sounds/bandit/bandit_3.ogg",
	"Get them!": "res://sounds/bandit/bandit_4.ogg",
	"Ha! Had enough already? Then give us the coins!": "res://sounds/bandit/bandit_5.ogg",
}

const PORTRAIT_DIR := "res://assets/portraits/"
const SPEAKER_PORTRAITS := {
	"Bandit": "bandit",
	"Mira": "mira",
	"Sombra": "sombra",
	"Tomas": "tomas",
}
const TEXT_LEFT_WITH_PORTRAIT := 190.0
const TEXT_LEFT_NO_PORTRAIT := 20.0

var is_open: bool = false
## Frame the last dialogue closed on. Interactables ignore input on that
## frame so the Enter press that closed a dialogue can't reopen it.
var closed_frame: int = -1

@onready var panel: Panel = $Panel
@onready var vbox: VBoxContainer = $Panel/VBox
@onready var speaker_label: Label = $Panel/VBox/SpeakerLabel
@onready var text_label: Label = $Panel/VBox/TextLabel
@onready var choices_container: VBoxContainer = $Panel/VBox/ChoicesContainer
@onready var continue_button: Button = $Panel/VBox/ContinueButton
@onready var portrait_frame: Control = $Panel/PortraitFrame
@onready var portrait_texture: TextureRect = $Panel/PortraitFrame/Portrait
@onready var portrait_placeholder: ColorRect = $Panel/PortraitFrame/Placeholder
@onready var portrait_placeholder_label: Label = $Panel/PortraitFrame/Placeholder/Label
var _voice_player := AudioStreamPlayer.new()

var _dialogue: Dictionary = {}
var _default_speaker: String = ""
var _default_portrait: String = ""
const Fx := preload("res://scripts/ui/fx.gd")

var _pending_next: String = ""

func _ready() -> void:
	add_child(_voice_player)
	panel.visible = false
	continue_button.pressed.connect(_on_continue_pressed)

func _process(_delta: float) -> void:
	if is_open and continue_button.visible and Input.is_action_just_pressed("ui_accept"):
		_on_continue_pressed()

## Starts a full dialogue tree at `start_node`. `default_speaker` and
## `default_portrait` are used for any node that doesn't set its own.
func start(dialogue_data: Dictionary, start_node: String = "start", default_speaker: String = "", default_portrait: String = "") -> void:
	_dialogue = dialogue_data
	_default_speaker = default_speaker
	_default_portrait = default_portrait
	is_open = true
	Fx.fade_in(panel)
	_show_node(start_node)

## Convenience for a single throwaway line (item flavor text, etc.) --
## still goes through the same box so all narrative text looks consistent.
func show_message(text: String, speaker: String = "") -> void:
	start({"start": {"text": text, "next": "end"}}, "start", speaker)

func _show_node(node_id: String) -> void:
	if node_id == "" or node_id == "end" or not _dialogue.has(node_id):
		_end_dialogue()
		return

	var node: Dictionary = _dialogue[node_id]
	speaker_label.text = node.get("speaker", _default_speaker)
	speaker_label.visible = speaker_label.text != ""
	Fx.fade_text(text_label, node.get("text", ""))
	_voice_player.stop()
	var voice_path: String = VOICE_LINES.get(node.get("text", ""), "")
	if voice_path != "":
		_voice_player.stream = load(voice_path)
		_voice_player.play()
	var portrait_id: String = SPEAKER_PORTRAITS.get(
		speaker_label.text, node.get("portrait", _default_portrait)
	)
	_set_portrait(portrait_id)

	if node.has("on_enter"):
		action_triggered.emit(node.on_enter)

	_clear_choices()
	var choices: Array = node.get("choices", [])
	if choices.size() > 0:
		continue_button.visible = false
		choices_container.visible = true
		for choice in choices:
			var b := Button.new()
			b.text = choice.text
			b.pressed.connect(_show_node.bind(choice.get("next", "end")))
			choices_container.add_child(b)
	else:
		choices_container.visible = false
		continue_button.visible = true
		_pending_next = node.get("next", "end")

func _set_portrait(portrait_id: String) -> void:
	if portrait_id == "":
		portrait_frame.visible = false
		vbox.offset_left = TEXT_LEFT_NO_PORTRAIT
		return

	portrait_frame.visible = true
	vbox.offset_left = TEXT_LEFT_WITH_PORTRAIT

	var path := PORTRAIT_DIR + portrait_id + ".png"
	if ResourceLoader.exists(path):
		portrait_texture.texture = load(path)
		portrait_texture.visible = true
		portrait_placeholder.visible = false
	else:
		# Stable per-id color so placeholder poses are distinguishable.
		var hue := float(portrait_id.hash() % 360) / 360.0
		portrait_placeholder.color = Color.from_hsv(hue, 0.35, 0.55)
		portrait_placeholder_label.text = portrait_id.replace("_", "\n")
		portrait_texture.visible = false
		portrait_placeholder.visible = true

func _on_continue_pressed() -> void:
	_show_node(_pending_next)

func _clear_choices() -> void:
	for child in choices_container.get_children():
		child.queue_free()

func _end_dialogue() -> void:
	_voice_player.stop()
	is_open = false
	closed_frame = Engine.get_process_frames()
	Fx.fade_out(panel)
	_dialogue = {}
	dialogue_ended.emit()
