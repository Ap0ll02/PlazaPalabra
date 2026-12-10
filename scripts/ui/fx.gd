extends RefCounted
## Tiny shared fade helpers so UI text and panels ease in and out instead of
## popping. Each node keeps at most one running fade (a new one replaces it).

const FADE_IN := 0.18
const FADE_OUT := 0.14
const TEXT_FADE := 0.25

static func _kill(node: CanvasItem) -> void:
	if node.has_meta("fx_tween"):
		var t = node.get_meta("fx_tween")
		if t is Tween and t.is_valid():
			t.kill()

static func fade_in(node: CanvasItem, duration: float = FADE_IN) -> void:
	_kill(node)
	node.visible = true
	node.modulate.a = 0.0
	var t := node.create_tween()
	t.tween_property(node, "modulate:a", 1.0, duration)
	node.set_meta("fx_tween", t)

## Fades out then hides. The alpha is restored so a later show isn't invisible.
static func fade_out(node: CanvasItem, duration: float = FADE_OUT) -> void:
	_kill(node)
	if not node.visible:
		return
	var t := node.create_tween()
	t.tween_property(node, "modulate:a", 0.0, duration)
	t.tween_callback(func():
		node.visible = false
		node.modulate.a = 1.0)
	node.set_meta("fx_tween", t)

## Sets a label's text and fades it in (hides it if the text is empty).
static func fade_text(label: Label, text: String, duration: float = TEXT_FADE) -> void:
	label.text = text
	if text == "":
		_kill(label)
		label.visible = false
		label.modulate.a = 1.0
	else:
		fade_in(label, duration)

## A bouncing pointer that overlays a control without intercepting clicks.
static func point_at(target: Control, from_right: bool = false, inset: float = -34.0) -> void:
	clear_pointer(target)
	var anchor := Control.new()
	anchor.name = "TutorialPointer"
	anchor.mouse_filter = Control.MOUSE_FILTER_IGNORE
	anchor.z_index = 10
	target.add_child(anchor)
	anchor.set_anchors_and_offsets_preset(
		Control.PRESET_CENTER_RIGHT if from_right else Control.PRESET_CENTER_LEFT
	)
	anchor.position.x += -inset if from_right else inset
	add_bouncing_arrow(anchor, Vector2.LEFT if from_right else Vector2.RIGHT)

static func add_bouncing_arrow(anchor: CanvasItem, direction: Vector2) -> void:
	var arrow := Polygon2D.new()
	arrow.polygon = PackedVector2Array([
		Vector2(-48, -9), Vector2(-18, -9), Vector2(-18, -21), Vector2(10, 0),
		Vector2(-18, 21), Vector2(-18, 9), Vector2(-48, 9),
	])
	arrow.color = Color("#ffd34e")
	arrow.rotation = direction.angle()
	anchor.add_child(arrow)
	var outline := Line2D.new()
	outline.points = arrow.polygon
	outline.closed = true
	outline.width = 4
	outline.default_color = Color("#352309")
	outline.antialiased = true
	arrow.add_child(outline)
	var bounce := arrow.create_tween().set_loops().set_trans(Tween.TRANS_SINE)
	bounce.tween_property(arrow, "position", direction * 18.0, 0.42)
	bounce.tween_property(arrow, "position", Vector2.ZERO, 0.42)

static func clear_pointer(target: Control) -> void:
	var pointer := target.get_node_or_null("TutorialPointer")
	if pointer != null:
		target.remove_child(pointer)
		pointer.queue_free()
