extends SceneTree

const Preview := preload("res://tests/progression_graybox.tscn")

var failures: Array[String] = []
var checks := 0


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var game = Preview.instantiate()
	root.add_child(game)
	_check(game.material_count == 2 and game.tier == 0, "Initial resources and no sword")
	game.upgrade_button.pressed.emit()
	game.claim_button.pressed.emit()
	_check(game.material_count == 2 and not game.collected and game.tier == 0, "Cannot claim or upgrade before forging")
	game.forge_button.pressed.emit()
	_check(game.material_count == 0 and game.tier == 1 and game.sword_view.tier == 1, "One sword uses two materials")
	_check(game.sword_label.text == "铁剑 · 剑况 8", "Initial tier and numeric label")
	game.forge_button.pressed.emit()
	game.upgrade_button.pressed.emit()
	_check(game.material_count == 0 and game.tier == 1, "Duplicate forge and insufficient upgrade do not consume")
	game.claim_button.pressed.emit()
	game.claim_button.pressed.emit()
	_check(game.material_count == 2 and game.collected and not game.upgrade_button.disabled, "One collection unlocks upgrade")
	game.upgrade_button.pressed.emit()
	game.upgrade_button.pressed.emit()
	_check(game.material_count == 0 and game.tier == 2 and game.sword_view.tier == 2, "Upgrade once with new sword presentation")
	_check(game.sword_label.text == "精钢剑 · 剑况 12 · 高亮" and game.next_label.text.contains("8 → 12"), "Upgrade shows name, number, and progress")
	game.queue_free()
	var fresh = Preview.instantiate()
	root.add_child(fresh)
	_check(fresh.material_count == 2 and fresh.tier == 0 and not fresh.collected, "A new scene clears the prior session")
	fresh.queue_free()
	await process_frame
	for failure in failures:
		push_error(failure)
	print("[PROGRESSION-TEST] %s checks=%d" % ["PASS" if failures.is_empty() else "FAIL", checks])
	quit(0 if failures.is_empty() else 1)


func _check(condition: bool, description: String) -> void:
	checks += 1
	if not condition:
		failures.append(description)
