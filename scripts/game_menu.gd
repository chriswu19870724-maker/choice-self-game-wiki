extends Control

const WORKSHOP := preload("res://scenes/workshop.tscn")
const VALLEY := preload("res://scenes/main.tscn")

var choices: VBoxContainer


func _ready() -> void:
	var background := ColorRect.new()
	background.color = Color("#101820")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)
	choices = VBoxContainer.new()
	choices.add_theme_constant_override("separation", 14)
	var menu_theme := Theme.new()
	menu_theme.default_font = load("res://assets/fonts/workshop-demo-zh.otf") as Font
	menu_theme.default_font_size = 17
	choices.theme = menu_theme
	center.add_child(choices)

	var title := Label.new()
	title.text = "铸剑山庄"
	title.add_theme_font_size_override("font_size", 32)
	title.add_theme_color_override("font_color", Color("#f3eee1"))
	choices.add_child(title)
	_add_entry("新版山庄", WORKSHOP, true)
	_add_entry("折锋谷 · 原版试玩", VALLEY)
	get_viewport().size_changed.connect(_resize)
	_resize()


func _add_entry(title: String, destination: PackedScene, primary := false) -> void:
	var button := Button.new()
	button.text = title
	button.custom_minimum_size.y = 56
	if primary:
		var background := StyleBoxFlat.new()
		background.bg_color = Color("#8bd5b1")
		background.set_corner_radius_all(10)
		button.add_theme_stylebox_override("normal", background)
		button.add_theme_stylebox_override("hover", background)
		button.add_theme_color_override("font_color", Color("#121a23"))
		button.add_theme_color_override("font_hover_color", Color("#121a23"))
	button.pressed.connect(func(): get_tree().change_scene_to_packed(destination))
	choices.add_child(button)


func _resize() -> void:
	choices.custom_minimum_size.x = clampf(get_viewport_rect().size.x - 36.0, 0.0, 480.0)
