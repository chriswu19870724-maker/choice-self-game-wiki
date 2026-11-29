extends Control

const COST := 2

var material_count := 2
var tier := 0
var collected := false

var inventory_label: Label
var sword_label: Label
var next_label: Label
var forge_button: Button
var claim_button: Button
var upgrade_button: Button
var sword_view: SwordView


class SwordView extends Control:
	var tier := 0

	func _draw() -> void:
		if tier == 0:
			return
		var x := size.x / 2.0
		var width := 8.0 if tier == 1 else 13.0
		var steel := Color("#a9b6c5") if tier == 1 else Color("#e6b96b")
		draw_colored_polygon(PackedVector2Array([
			Vector2(x, 4), Vector2(x + width, 23), Vector2(x + width, 68),
			Vector2(x - width, 68), Vector2(x - width, 23)
		]), steel)
		draw_line(Vector2(x - width - 8, 68), Vector2(x + width + 8, 68), steel, 4.0, true)
		draw_line(Vector2(x, 70), Vector2(x, 91), Color("#745445"), 8.0, true)


func _ready() -> void:
	var background := ColorRect.new()
	background.color = Color("#10151d")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)
	var content := VBoxContainer.new()
	content.custom_minimum_size.x = minf(get_viewport_rect().size.x - 32.0, 520.0)
	get_viewport().size_changed.connect(func():
		content.custom_minimum_size.x = minf(get_viewport_rect().size.x - 32.0, 520.0)
	)
	content.add_theme_constant_override("separation", 12)
	var theme_override := Theme.new()
	theme_override.default_font = load("res://tests/fixtures/progression-zh.otf") as Font
	theme_override.default_font_size = 18
	content.theme = theme_override
	center.add_child(content)
	content.add_child(_label("铸造与升阶", 32))
	inventory_label = _label("")
	content.add_child(inventory_label)
	sword_view = SwordView.new()
	sword_view.custom_minimum_size.y = 100
	content.add_child(sword_view)
	sword_label = _label("")
	content.add_child(sword_label)
	next_label = _label("")
	content.add_child(next_label)
	forge_button = _button("铸造 · 2 份材料", _forge)
	claim_button = _button("领取山庄产出 · +2", _claim)
	upgrade_button = _button("升阶 · 2 份材料", _upgrade)
	for button in [forge_button, claim_button, upgrade_button]:
		content.add_child(button)
	_refresh()
	print("[PROGRESSION] initial materials=%d tier=%d" % [material_count, tier])


func _label(text: String, font_size: int = 18) -> Label:
	var label := Label.new()
	label.text = text
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_size_override("font_size", font_size)
	return label


func _button(text: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size.y = 46
	button.pressed.connect(action)
	return button


func _forge() -> void:
	if tier != 0 or material_count < COST:
		return
	material_count -= COST
	tier = 1
	_refresh()
	print("[PROGRESSION] forged materials=%d tier=%d" % [material_count, tier])


func _claim() -> void:
	if tier == 0 or collected:
		return
	collected = true
	material_count += COST
	_refresh()
	print("[PROGRESSION] collected materials=%d tier=%d" % [material_count, tier])


func _upgrade() -> void:
	if tier != 1 or material_count < COST:
		return
	material_count -= COST
	tier = 2
	_refresh()
	print("[PROGRESSION] upgraded materials=%d tier=%d" % [material_count, tier])


func _refresh() -> void:
	inventory_label.text = "材料：%d 份" % material_count
	sword_label.text = ["尚未铸剑", "铁剑 · 剑况 8", "精钢剑 · 剑况 12 · 高亮"][tier]
	next_label.text = ["消耗 2 份材料，铸造一把剑。", "领取山庄产出，再用 2 份材料升阶。", "已升阶 · 8 → 12"][tier]
	if tier == 1 and collected:
		next_label.text = "已领取产出，可升阶。"
	sword_view.tier = tier
	sword_view.queue_redraw()
	forge_button.disabled = tier != 0 or material_count < COST
	claim_button.disabled = tier == 0 or collected
	upgrade_button.disabled = tier != 1 or material_count < COST
