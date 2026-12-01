extends Control

const MENU := "res://scenes/game_menu.tscn"
const FORGE_COST := 2
const UPGRADE_COST := 2
const UPGRADE_METHODS := 1
const FORGE_SECONDS := 6.0
const TRAVEL_SECONDS := 15.0
const CHAIN_TRAVEL_SECONDS := 10.0
const CHAIN_TASK := "west_kiln"
const TEMPER_BLUEPRINT := "回火图纸"
const HIT_START := 0.4
const HIT_END := 0.6
const ORDINARY_CONDITION := 8
const BRIGHT_CONDITION := 10
const UPGRADE_BONUS := 4
const INK := Color("#121a23")
const PANEL := Color("#1b2732")
const TEXT := Color("#f0eee3")
const SECONDARY := Color("#b5c3cc")
const GREEN := Color("#8bd5b1")
const GOLD := Color("#f0c776")
const VIOLET := Color("#c4a4eb")
const BRIGHT_VIOLET := Color("#ddaefa")
const TASKS := {
	"mine": {
		"title": "采矿",
		"ore": 4,
		"methods": 0,
		"sword_bonus": 0,
		"event": "阿禾从岩洞运回了一袋矿料。",
	},
	"test": {
		"title": "试剑",
		"ore": 2,
		"methods": 1,
		"sword_bonus": 1,
		"event": "阿禾在试剑台演练，记下了一种锻法。",
	},
}
const CHAIN_TASKS := [
	{
		"title": "西山找矿",
		"ore": 2,
		"methods": 0,
		"context": "雨冲开山路。阿禾看到石面有三道新划痕，想循痕去看看。",
		"event": "师父，我带回两份矿料。那些划痕越往里越密，尽头有一扇封着的窑门。",
	},
	{
		"title": "探查遗窑",
		"ore": 0,
		"methods": 1,
		"context": "窑门背后有旧炉。阿禾去找炉旁残留的工匠记号。",
		"event": "炉砖掉了两块，底下压着一片陶板。上面有一种新锻法，还画着半张回火图。",
	},
	{
		"title": "带回图纸",
		"ore": 0,
		"methods": 0,
		"item": TEMPER_BLUEPRINT,
		"context": "陶板指向炉背的一块空心砖。请阿禾回去取出后半张图。",
		"event": "两张纸拼起来了。原来师傅们把炉温画进了图里。我把它放回山庄，等您看。",
	},
]

enum Phase { READY, FORGING, RETRY_FORGE, SELECTING, TRAVEL, REWARD, QUENCH }
enum Blade { NONE, ROUGH, BRIGHT, STEEL, TEMPERED, BRIGHT_TEMPERED }
enum Recipe { NONE, IRON, TEMPERED }

const RECIPES := {
	Recipe.IRON: {"ore": FORGE_COST, "methods": 0, "rough": Blade.ROUGH, "bright": Blade.BRIGHT},
	Recipe.TEMPERED: {"ore": 3, "methods": 1, "rough": Blade.TEMPERED, "bright": Blade.BRIGHT_TEMPERED},
}
const BLADE_NAMES := ["", "粗制铁剑", "淬亮铁剑", "精钢剑", "回火剑", "淬亮回火剑"]
const BLADE_TINTS := [SECONDARY, SECONDARY, GREEN, GOLD, VIOLET, BRIGHT_VIOLET]
const BLADE_CONDITIONS := {
	Blade.ROUGH: ORDINARY_CONDITION,
	Blade.BRIGHT: BRIGHT_CONDITION,
	Blade.TEMPERED: 11,
	Blade.BRIGHT_TEMPERED: 13,
}
const TEMPER_TRIAL_BONUS := 1

# The scene owns this session. The confirmed dispatch is a snapshot of the
# chosen rule and the carried blade, separate from temporary selection.
var phase: Phase = Phase.READY
var ore := 2
var methods := 0
var blade: Blade = Blade.NONE
var pending_grade: Blade = Blade.NONE
var paid_recipe: Recipe = Recipe.NONE
var condition := 0
var remaining := 0.0
var selected_task := ""
var dispatch: Dictionary = {}
var first_cycle_complete := false
var chain_steps_claimed := 0
var notice := ""

var page: VBoxContainer
var ledger: Label
var goal: Label
var sword_status: Label
var sword_card: PanelContainer
var sword_badge: SwordBadge
var action_panel: VBoxContainer
var task_panel: VBoxContainer
var forge_panel: VBoxContainer
var bench: ForgeBench
var forge_step: Label
var progress: TimingTrack
var timing: Label
var task_status: Label
var chain_status: Label
var feedback: Label
var forge_button: Button
var temper_button: Button
var temper_details: Label
var upgrade_button: Button
var mine_button: Button
var test_button: Button
var chain_button: Button
var confirm_button: Button
var cancel_button: Button
var strike_button: Button
var quench_button: Button
var claim_button: Button


class TimingTrack extends Control:
	var position_ratio := 0.0

	func _draw() -> void:
		var left := size.x * HIT_START
		var right := size.x * HIT_END
		draw_rect(Rect2(0, 7, size.x, 14), Color("#324353"))
		draw_rect(Rect2(left, 7, right - left, 14), GREEN)
		var marker := Vector2(size.x * position_ratio, 14)
		draw_line(marker - Vector2(0, 13), marker + Vector2(0, 13), GOLD, 3.0, true)


class ForgeBench extends Control:
	enum Stage { IDLE, HEATING, STRUCK, COOLING }

	const STRIKE_EFFECT_SECONDS := 0.36
	const QUENCH_EFFECT_SECONDS := 0.46

	var stage := Stage.IDLE
	var effect_left := 0.0
	var effect_duration := 0.0

	func show_stage(next_stage: Stage) -> void:
		stage = next_stage
		effect_duration = 0.0
		if stage == Stage.STRUCK:
			effect_duration = STRIKE_EFFECT_SECONDS
		elif stage == Stage.COOLING:
			effect_duration = QUENCH_EFFECT_SECONDS
		effect_left = effect_duration
		set_process(effect_left > 0.0)
		queue_redraw()

	func _process(delta: float) -> void:
		effect_left = maxf(0.0, effect_left - delta)
		queue_redraw()
		if effect_left <= 0.0:
			set_process(false)

	func _draw() -> void:
		var hearth := Vector2(size.x * 0.5 - 53, 26)
		var tank := Vector2(size.x * 0.5 + 53, 28)
		var hot := stage == Stage.HEATING or stage == Stage.STRUCK
		var light := Color("#eb8754") if hot else Color("#67545a")
		draw_rect(Rect2(Vector2.ZERO, size), PANEL)
		draw_rect(Rect2(hearth - Vector2(24, 16), Vector2(48, 34)), Color("#404651"))
		draw_rect(Rect2(hearth - Vector2(18, 12), Vector2(36, 24)), light)
		if hot:
			draw_colored_polygon(PackedVector2Array([
				hearth + Vector2(-13, 10), hearth + Vector2(-8, -4), hearth + Vector2(-3, 5),
				hearth + Vector2(4, -10), hearth + Vector2(12, 10),
			]), GOLD)
		draw_rect(Rect2(tank - Vector2(25, 4), Vector2(50, 20)), Color("#364c5c"))
		var water := Color("#8bdadf") if stage == Stage.COOLING else Color("#557b8b")
		draw_line(tank - Vector2(25, 4), tank + Vector2(25, -4), water, 2.0, true)

		if stage == Stage.HEATING:
			_draw_billet(hearth + Vector2(18, -9), Color("#ffd08c"))
		elif stage == Stage.STRUCK:
			_draw_billet(hearth + Vector2(22, -9), Color("#f6ac63"))
		elif stage == Stage.COOLING:
			_draw_billet(tank + Vector2(-11, 0), Color("#b8e3dc"))

		if effect_left > 0.0:
			var strength := effect_left / effect_duration
			if stage == Stage.STRUCK:
				_draw_sparks(hearth + Vector2(25, -12), strength)
			elif stage == Stage.COOLING:
				_draw_steam(tank, strength)

	func _draw_billet(at: Vector2, tint: Color) -> void:
		draw_colored_polygon(PackedVector2Array([
			at + Vector2(-16, -3), at + Vector2(12, -3), at + Vector2(20, 0),
			at + Vector2(12, 3), at + Vector2(-16, 3),
		]), tint)
		draw_line(at + Vector2(-21, 0), at + Vector2(-16, 0), Color("#9b816a"), 3.0, true)

	func _draw_sparks(at: Vector2, strength: float) -> void:
		var sparks := Color(1.0, 0.78, 0.37, strength)
		for ray in [Vector2(-13, -10), Vector2(0, -13), Vector2(13, -10), Vector2(16, 0)]:
			draw_line(at + ray * 0.4, at + ray, sparks, 2.0, true)

	func _draw_steam(at: Vector2, strength: float) -> void:
		var vapor := Color(0.9, 0.98, 1.0, strength)
		var rise := 7.0 + 8.0 * (1.0 - strength)
		for offset in [-13.0, 0.0, 13.0]:
			var curl := at + Vector2(offset, -rise)
			draw_line(curl + Vector2(-3, 4), curl + Vector2(2, 0), vapor, 2.0, true)
			draw_line(curl + Vector2(2, 0), curl + Vector2(-1, -6), vapor, 2.0, true)


class SwordBadge extends Control:
	var grade: Blade = Blade.NONE

	func _draw() -> void:
		if grade == Blade.NONE:
			return
		var tip := Vector2(26, 4)
		var shoulder := Vector2(16, 15)
		var width := 5.0 if grade >= Blade.STEEL else 3.0
		var tint: Color = BLADE_TINTS[grade]
		draw_colored_polygon(PackedVector2Array([
			tip, shoulder + Vector2(width, width), shoulder - Vector2(width, width),
		]), tint)
		draw_line(shoulder - Vector2(4, 4), shoulder + Vector2(4, 4), tint, 2.0, true)
		draw_line(shoulder, Vector2(9, 22), tint, 2.0, true)


func _ready() -> void:
	_build_interface()
	_refresh()
	_log("entered")


func _input(event: InputEvent) -> void:
	# A double press must not activate a different button after the layout reflows.
	if event is InputEventMouseButton and event.pressed and event.double_click:
		get_viewport().set_input_as_handled()
	elif event is InputEventScreenTouch and event.pressed and event.double_tap:
		get_viewport().set_input_as_handled()


func _process(delta: float) -> void:
	if phase != Phase.FORGING and phase != Phase.TRAVEL:
		return
	remaining = maxf(0.0, remaining - delta)
	if phase == Phase.FORGING:
		if remaining <= 0.0:
			phase = Phase.RETRY_FORGE
			bench.show_stage(ForgeBench.Stage.IDLE)
			notice = "本次没有落锤。矿料已付，可免费重新计时。"
			_refresh()
			_log("forge_timed_out")
		else:
			_update_track()
	elif remaining <= 0.0:
		phase = Phase.REWARD
		_refresh()
		_log("returned")
	else:
		_update_travel()


func _start_forge(recipe: Recipe) -> void:
	if not _can_start_forge(recipe):
		return
	var rule: Dictionary = RECIPES[recipe]
	ore -= int(rule.ore)
	methods -= int(rule.methods)
	paid_recipe = recipe
	_begin_timing()
	_log("forge_paid")


func _can_start_forge(recipe: Recipe) -> bool:
	if phase != Phase.READY or (recipe == Recipe.TEMPERED and not has_temper_blueprint()):
		return false
	var rule: Dictionary = RECIPES[recipe]
	return ore >= int(rule.ore) and methods >= int(rule.methods)


func _retry_forge() -> void:
	if phase != Phase.RETRY_FORGE:
		return
	_begin_timing()
	_log("forge_retimed")


func _begin_timing() -> void:
	phase = Phase.FORGING
	remaining = FORGE_SECONDS
	notice = ""
	bench.show_stage(ForgeBench.Stage.HEATING)
	_refresh()


func _strike() -> void:
	if phase == Phase.RETRY_FORGE:
		_retry_forge()
		return
	if phase != Phase.FORGING or remaining <= 0.0:
		return
	var elapsed := FORGE_SECONDS - remaining
	var hit := elapsed >= FORGE_SECONDS * HIT_START and elapsed <= FORGE_SECONDS * HIT_END
	var rule: Dictionary = RECIPES[paid_recipe]
	pending_grade = rule.bright if hit else rule.rough
	phase = Phase.QUENCH
	bench.show_stage(ForgeBench.Stage.STRUCK)
	_refresh()
	_log("hammered")


func _quench() -> void:
	if phase != Phase.QUENCH or pending_grade == Blade.NONE:
		return
	first_cycle_complete = first_cycle_complete or blade != Blade.NONE
	blade = pending_grade
	pending_grade = Blade.NONE
	var hit: bool = RECIPES[paid_recipe].bright == blade
	paid_recipe = Recipe.NONE
	condition = BLADE_CONDITIONS[blade]
	phase = Phase.READY
	var timing_result := "命中高亮区" if hit else "落锤在高亮区外"
	notice = "淬火完成。%s，铸成%s。" % [timing_result, BLADE_NAMES[blade]]
	bench.show_stage(ForgeBench.Stage.COOLING)
	_refresh()
	_log("forged")


func _select_task(key: String) -> void:
	if (phase != Phase.READY and phase != Phase.SELECTING) or blade == Blade.NONE:
		return
	if not _task_available(key):
		return
	bench.show_stage(ForgeBench.Stage.IDLE)
	selected_task = key
	phase = Phase.SELECTING
	_refresh()


func _cancel_task() -> void:
	if phase != Phase.SELECTING:
		return
	selected_task = ""
	phase = Phase.READY
	_refresh()


func _confirm_task() -> void:
	if phase != Phase.SELECTING or not _task_available(selected_task):
		return
	dispatch = _task_reward(selected_task)
	dispatch["sword"] = _current_sword()
	selected_task = ""
	phase = Phase.TRAVEL
	remaining = float(dispatch.duration)
	notice = ""
	_refresh()
	_log("departed")


func _claim() -> void:
	if phase != Phase.REWARD:
		return
	var chain_step := int(dispatch.chain_step)
	if chain_step >= 0:
		if chain_step != chain_steps_claimed or has_temper_blueprint():
			return
		chain_steps_claimed += 1
	ore += int(dispatch.ore)
	methods += int(dispatch.methods)
	notice = "已领取：%s。%s" % [_reward_text(dispatch), dispatch.event]
	if dispatch.item == TEMPER_BLUEPRINT:
		notice += "回火配方已解锁。"
	_log("claimed")
	dispatch = {}
	phase = Phase.READY
	_refresh()


func _upgrade() -> void:
	if not _can_upgrade():
		return
	ore -= UPGRADE_COST
	methods -= UPGRADE_METHODS
	blade = Blade.STEEL
	condition += UPGRADE_BONUS
	first_cycle_complete = true
	notice = "升阶完成，剑况 +%d。" % UPGRADE_BONUS
	bench.show_stage(ForgeBench.Stage.IDLE)
	_refresh()
	_log("upgraded")


func _can_upgrade() -> bool:
	return phase == Phase.READY and _can_upgrade_blade() and ore >= UPGRADE_COST and methods >= UPGRADE_METHODS


func _can_upgrade_blade() -> bool:
	return blade == Blade.ROUGH or blade == Blade.BRIGHT


func has_temper_blueprint() -> bool:
	return chain_steps_claimed == CHAIN_TASKS.size()


func _task_available(key: String) -> bool:
	if key == CHAIN_TASK:
		return first_cycle_complete and not has_temper_blueprint()
	return TASKS.has(key)


func _task_reward(key: String) -> Dictionary:
	var chain_task := key == CHAIN_TASK
	var rule: Dictionary = CHAIN_TASKS[chain_steps_claimed] if chain_task else TASKS[key]
	var bonus := int(rule.get("sword_bonus", 0)) if condition >= BRIGHT_CONDITION else 0
	var temper_bonus := TEMPER_TRIAL_BONUS if key == "test" and blade >= Blade.TEMPERED else 0
	return {
		"title": rule.title,
		"ore": int(rule.ore) + bonus + temper_bonus,
		"methods": rule.methods,
		"bonus": bonus,
		"temper_bonus": temper_bonus,
		"event": rule.event,
		"context": rule.get("context", ""),
		"item": rule.get("item", ""),
		"duration": CHAIN_TRAVEL_SECONDS if chain_task else TRAVEL_SECONDS,
		"chain_step": chain_steps_claimed if chain_task else -1,
	}


func _reward_text(reward: Dictionary) -> String:
	var parts := PackedStringArray()
	if reward.ore > 0:
		parts.append("+%d 矿料" % int(reward.ore))
	if reward.methods > 0:
		parts.append("+%d 锻法" % int(reward.methods))
	if not reward.item.is_empty():
		parts.append(reward.item)
	return "、".join(parts)


func _current_sword() -> String:
	if blade == Blade.NONE:
		return "尚无剑"
	return "%s · 剑况 %d" % [BLADE_NAMES[blade], condition]


func _log(event: String) -> void:
	print("[WORKSHOP] %s ore=%d methods=%d sword=%d condition=%d task=%s reward_ore=%d reward_methods=%d cycle_complete=%s chain_progress=%d blueprint=%s pending_grade=%d" % [
		event, ore, methods, blade, condition, dispatch.get("title", ""),
		dispatch.get("ore", 0), dispatch.get("methods", 0), first_cycle_complete,
		chain_steps_claimed, has_temper_blueprint(), pending_grade,
	])


func _refresh() -> void:
	ledger.text = "矿料 %d 份    锻法 %d 份" % [ore, methods]
	sword_status.text = _current_sword()
	var sword_tint: Color = BLADE_TINTS[blade]
	sword_status.add_theme_color_override("font_color", sword_tint)
	sword_card.add_theme_stylebox_override("panel", _style(PANEL, sword_tint, 13, 12))
	sword_badge.visible = blade != Blade.NONE
	sword_badge.grade = blade
	sword_badge.queue_redraw()
	goal.text = _goal_text()
	feedback.text = notice
	feedback.visible = not notice.is_empty()

	var ready := phase == Phase.READY
	var choosing := phase == Phase.SELECTING
	var has_sword := blade != Blade.NONE
	var forging := phase == Phase.FORGING or phase == Phase.RETRY_FORGE
	var quenching := phase == Phase.QUENCH
	progress.visible = forging or quenching
	timing.visible = progress.visible
	forge_panel.visible = forging or quenching or (ready and (not has_sword or bench.stage == ForgeBench.Stage.COOLING))
	strike_button.visible = forging
	quench_button.visible = quenching
	action_panel.visible = ready
	task_panel.visible = (has_sword and (ready or choosing)) or phase == Phase.TRAVEL or phase == Phase.REWARD
	forge_button.text = "再铸入炉 · %d 份矿料" % FORGE_COST if has_sword else "入炉 · %d 份矿料" % FORGE_COST
	forge_button.disabled = not _can_start_forge(Recipe.IRON)
	temper_button.visible = ready and has_temper_blueprint()
	temper_button.disabled = not _can_start_forge(Recipe.TEMPERED)
	temper_details.visible = temper_button.visible
	if temper_details.visible:
		_update_temper_details()
	upgrade_button.visible = _can_upgrade_blade() and methods >= UPGRADE_METHODS
	upgrade_button.disabled = not _can_upgrade()

	mine_button.visible = has_sword and (ready or choosing)
	test_button.visible = mine_button.visible
	chain_button.visible = mine_button.visible and _task_available(CHAIN_TASK)
	chain_status.visible = first_cycle_complete
	if chain_status.visible:
		chain_status.text = "西山遗窑 %d/%d" % [chain_steps_claimed, CHAIN_TASKS.size()]
		if has_temper_blueprint():
			chain_status.text += " · %s已收藏" % TEMPER_BLUEPRINT
	if chain_button.visible:
		chain_button.text = str(CHAIN_TASKS[chain_steps_claimed].title)
	confirm_button.visible = choosing
	cancel_button.visible = choosing
	claim_button.visible = phase == Phase.REWARD
	task_status.visible = choosing or phase == Phase.TRAVEL or phase == Phase.REWARD
	if mine_button.visible:
		mine_button.text = "采矿  ·  %s" % _reward_text(_task_reward("mine"))
		test_button.text = "试剑  ·  %s" % _reward_text(_task_reward("test"))
	if choosing:
		var preview := _task_reward(selected_task)
		var detail := "剑况达到 %d，本次试剑多得 %d 矿料。" % [BRIGHT_CONDITION, preview.bonus] if preview.bonus > 0 else ""
		task_status.text = "出发预告 · %s" % preview.title
		if not preview.context.is_empty():
			task_status.text += "\n" + preview.context
		task_status.text += "\n携带：%s\n回报：%s\n用时：%d 秒" % [
			_current_sword(), _reward_text(preview), int(preview.duration)]
		if not detail.is_empty():
			task_status.text += "\n" + detail
		if preview.temper_bonus > 0:
			task_status.text += "\n回火剑额外带回 %d 矿料。" % preview.temper_bonus
	elif phase == Phase.TRAVEL:
		_update_travel()
	elif phase == Phase.REWARD:
		var title := "阿禾短报" if dispatch.chain_step >= 0 else "阿禾已归来"
		task_status.text = "%s · %s\n携带：%s\n%s\n待领取：%s" % [
			title, dispatch.title, dispatch.sword, dispatch.event, _reward_text(dispatch)]

	if forging:
		forge_step.text = "第 2 步 · 锻打"
		strike_button.text = "重新计时" if phase == Phase.RETRY_FORGE else "落锤 · 锻打"
		_update_track()
	elif quenching:
		forge_step.text = "第 3 步 · 淬火"
		timing.text = "落锤位置已锁定"
	elif forge_panel.visible:
		forge_step.text = "出炉 · 冷却完成" if has_sword else "第 1 步 · 入炉"


func _goal_text() -> String:
	if phase == Phase.FORGING or phase == Phase.RETRY_FORGE:
		return "在标记经过高亮区时，主动点一次「落锤」。"
	if phase == Phase.QUENCH:
		return "剑坯待出炉。点「淬火」领取本轮的剑。"
	if blade == Blade.NONE:
		return "先铸一把铁剑，再派阿禾出发。"
	if phase == Phase.TRAVEL:
		return "阿禾正在路上，回来后可领取回报。"
	if phase == Phase.REWARD:
		if dispatch.chain_step >= 0:
			return "领取后可解锁西山遗窑下一段。" if dispatch.item.is_empty() else "领取后即可收藏回火图纸。"
		return "领取回报后，用矿料再铸或升阶。"
	if first_cycle_complete:
		return "首轮完成。可继续派遣，有矿料时也可再铸。"
	return "让阿禾采矿或试剑。拿到回报后再铸或升阶。"


func _update_temper_details() -> void:
	var rule: Dictionary = RECIPES[Recipe.TEMPERED]
	var rough_condition: int = BLADE_CONDITIONS[rule.rough]
	var bright_condition: int = BLADE_CONDITIONS[rule.bright]
	temper_details.text = "剑况 %d / %d · 试剑额外获得 %d 矿料" % [
		rough_condition, bright_condition, TEMPER_TRIAL_BONUS,
	]
	var missing_ore := maxi(0, int(rule.ore) - ore)
	var missing_methods := maxi(0, int(rule.methods) - methods)
	if missing_ore > 0 or missing_methods > 0:
		temper_details.text += "\n还缺 %d 矿料、%d 锻法。" % [missing_ore, missing_methods]


func _update_track() -> void:
	progress.position_ratio = 1.0 - remaining / FORGE_SECONDS
	progress.queue_redraw()
	timing.text = "还剩 %.1f 秒" % remaining


func _update_travel() -> void:
	task_status.text = "阿禾正在%s · 还剩 %d 秒\n携带：%s\n归来可领取：%s" % [
		dispatch.title, ceili(remaining), dispatch.sword, _reward_text(dispatch)]


func _build_interface() -> void:
	var background := ColorRect.new()
	background.color = INK
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)

	var scroll := ScrollContainer.new()
	scroll.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	scroll.offset_left = 12
	scroll.offset_right = -12
	scroll.offset_top = 12
	scroll.offset_bottom = -12
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.scroll_deadzone = 10
	scroll.follow_focus = true
	add_child(scroll)
	var center := CenterContainer.new()
	center.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	center.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.add_child(center)
	page = _column(center, 10)
	var theme_override := Theme.new()
	theme_override.default_font = load("res://assets/fonts/workshop-demo-zh.otf") as Font
	theme_override.default_font_size = 16
	page.theme = theme_override

	_label(page, "铸剑山庄", 30, TEXT)
	ledger = _label(page, "", 17, GOLD)
	goal = _label(page, "", 16, SECONDARY)
	sword_card = PanelContainer.new()
	page.add_child(sword_card)
	var sword_row := HBoxContainer.new()
	sword_row.add_theme_constant_override("separation", 6)
	sword_card.add_child(sword_row)
	sword_badge = SwordBadge.new()
	sword_badge.custom_minimum_size = Vector2(32, 24)
	sword_row.add_child(sword_badge)
	sword_status = _label(sword_row, "", 20, SECONDARY)
	sword_status.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	feedback = _label(page, "", 16, GREEN)
	chain_status = _label(page, "", 15, GOLD)

	forge_panel = _column(page, 8)
	forge_step = _label(forge_panel, "", 15, GOLD)
	bench = ForgeBench.new()
	bench.custom_minimum_size.y = 56
	bench.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bench.set_process(false)
	forge_panel.add_child(bench)
	progress = TimingTrack.new()
	progress.custom_minimum_size.y = 31
	progress.mouse_filter = Control.MOUSE_FILTER_IGNORE
	forge_panel.add_child(progress)
	timing = _label(forge_panel, "", 14, SECONDARY)
	strike_button = _button(forge_panel, "落锤", _strike, true)
	quench_button = _button(forge_panel, "淬火", _quench, true)

	action_panel = _column(page, 8)
	forge_button = _button(action_panel, "", _start_forge.bind(Recipe.IRON), true)
	var temper_rule: Dictionary = RECIPES[Recipe.TEMPERED]
	temper_button = _button(action_panel, "回火剑 · %d 矿料 + %d 锻法" % [
		temper_rule.ore, temper_rule.methods,
	], _start_forge.bind(Recipe.TEMPERED), true)
	temper_details = _label(action_panel, "", 15, VIOLET)
	upgrade_button = _button(action_panel, "升阶 · %d 矿料 + %d 锻法" % [UPGRADE_COST, UPGRADE_METHODS], _upgrade, true)

	task_panel = _column(page, 8)
	task_status = _label(task_panel, "", 16, TEXT)
	mine_button = _button(task_panel, "", _select_task.bind("mine"))
	test_button = _button(task_panel, "", _select_task.bind("test"))
	chain_button = _button(task_panel, "", _select_task.bind(CHAIN_TASK))
	confirm_button = _button(task_panel, "确认出发", _confirm_task, true)
	cancel_button = _button(task_panel, "取消预览", _cancel_task)
	claim_button = _button(task_panel, "领取回报", _claim, true)
	_button(page, "返回主菜单", func(): get_tree().change_scene_to_file(MENU))
	for container in scroll.find_children("*", "Container", true, false):
		container.mouse_filter = Control.MOUSE_FILTER_PASS
	get_viewport().size_changed.connect(_resize)
	_resize()


func _resize() -> void:
	page.custom_minimum_size.x = clampf(get_viewport_rect().size.x - 42.0, 0.0, 510.0)


func _column(parent: Control, gap: int) -> VBoxContainer:
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", gap)
	parent.add_child(column)
	return column


func _label(parent: Control, value: String, size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = value
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	parent.add_child(label)
	return label


func _button(parent: Control, value: String, callback: Callable, primary := false) -> Button:
	var button := Button.new()
	button.text = value
	button.custom_minimum_size.y = 48
	button.pressed.connect(callback)
	if primary:
		button.add_theme_stylebox_override("normal", _style(GREEN, GREEN, 10, 4))
		button.add_theme_stylebox_override("hover", _style(Color("#a9e3c7"), GREEN, 10, 4))
		for color_name in ["font_color", "font_hover_color", "font_pressed_color"]:
			button.add_theme_color_override(color_name, INK)
	parent.add_child(button)
	return button


func _style(background: Color, border: Color, radius: int, padding: int) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = background
	style.border_color = border
	style.set_border_width_all(1)
	style.set_corner_radius_all(radius)
	style.content_margin_top = padding
	style.content_margin_bottom = padding
	style.content_margin_left = 14
	style.content_margin_right = 14
	return style
