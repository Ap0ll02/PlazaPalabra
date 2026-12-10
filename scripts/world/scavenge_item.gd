extends Area2D
## Walk-over-to-collect scavenge item. Records the word as seen
## (PlayerProfile already logs this as telemetry) and disappears.

signal collected(word_id: String)

@export var word_id: String = ""
## Market extras show their own translation and stay collected on scene reload.
@export var optional := false

var _collected := false

func _ready() -> void:
	if optional and GameState.has_flag(_collection_flag()):
		hide()
		queue_free()
		return
	add_to_group("scavenge_items")
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if _collected or not body.is_in_group("player"):
		return
	_collected = true
	PlayerProfile.record_seen(word_id)
	if optional:
		GameState.set_flag(_collection_flag())
		_show_translation.call_deferred()
	collected.emit(word_id)
	if not optional:
		queue_free()

func _collection_flag() -> String:
	return "collected_vocabulary_%s" % word_id

func _show_translation() -> void:
	hide()
	var word := WordBank.get_word(word_id)
	var label := Label.new()
	label.text = "%s · %s" % [word.spanish, word.english]
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.size.x = 240.0
	label.position = position + Vector2(-120, -55)
	label.z_index = 5
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.add_theme_font_size_override("font_size", 22)
	label.add_theme_color_override("font_outline_color", Color("#291c13"))
	label.add_theme_constant_override("outline_size", 6)
	get_parent().add_child(label)
	var tween := label.create_tween()
	tween.tween_interval(2.3)
	tween.tween_property(label, "modulate:a", 0.0, 0.35)
	tween.tween_callback(label.queue_free)
	queue_free()
