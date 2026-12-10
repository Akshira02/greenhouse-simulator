extends CanvasLayer

const INK = Color("#244e36")
const LEAF = Color("#348653")
const MINT = Color("#e7f7dc")
const CREAM = Color("#f8fff1")
const TRACK = Color("#c9e6bf")

var plants: Array = []
var selected_plant
var plant_selector: OptionButton
var water_slider: HSlider
var sunlight_slider: HSlider
var temperature_slider: HSlider
var progress_label: Label
var status_label: Label
var requirements_label: Label
var mature_label: Label
var growth_bar: ProgressBar
var panel: PanelContainer
var slider_labels: Array[Label] = []

func bubble(color: Color, radius: int = 16, margin: int = 8) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = color
	style.set_corner_radius_all(radius)
	style.content_margin_left = margin
	style.content_margin_right = margin
	style.content_margin_top = margin
	style.content_margin_bottom = margin
	return style

func text_label(parent: Node, value: String, font_size: int = 15) -> Label:
	var label := Label.new()
	label.text = value
	label.add_theme_font_size_override("font_size", font_size)
	parent.add_child(label)
	return label

func _ready():
	plants = get_parent().get_node("Plants").get_children()
	if plants.is_empty():
		return

	panel = PanelContainer.new()
	add_child(panel)
	panel.position = Vector2(16, 16)
	panel.custom_minimum_size = Vector2(272, 0)

	var rounded_font := SystemFont.new()
	rounded_font.font_names = PackedStringArray(["Arial Rounded MT Bold", "Trebuchet MS", "Arial"])
	var theme := Theme.new()
	theme.default_font = rounded_font
	theme.default_font_size = 15
	theme.set_color("font_color", "Label", INK)
	theme.set_color("font_color", "OptionButton", INK)
	theme.set_color("font_hover_color", "OptionButton", INK)
	theme.set_color("font_pressed_color", "OptionButton", INK)
	theme.set_stylebox("normal", "OptionButton", bubble(CREAM, 14, 10))
	theme.set_stylebox("hover", "OptionButton", bubble(Color("#d2efc6"), 14, 10))
	theme.set_stylebox("pressed", "OptionButton", bubble(TRACK, 14, 10))
	theme.set_color("font_color", "PopupMenu", INK)
	theme.set_stylebox("panel", "PopupMenu", bubble(CREAM, 12, 8))
	theme.set_stylebox("hover", "PopupMenu", bubble(TRACK, 8, 4))
	panel.theme = theme

	var shell := bubble(MINT, 24, 16)
	shell.border_color = Color("#b0d9a4")
	shell.set_border_width_all(2)
	shell.shadow_color = Color(0.10, 0.25, 0.15, 0.22)
	shell.shadow_size = 7
	shell.shadow_offset = Vector2(0, 4)
	panel.add_theme_stylebox_override("panel", shell)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 8)
	panel.add_child(layout)

	var title := text_label(layout, "Little Greenhouse", 24)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	var subtitle := text_label(layout, "Grow something lovely!", 13)
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_color_override("font_color", LEAF)

	plant_selector = OptionButton.new()
	plant_selector.custom_minimum_size.y = 36
	layout.add_child(plant_selector)
	for plant in plants:
		var plant_name: String = str(plant.data.plant_name) if plant.data != null else str(plant.name)
		if plant_name.is_empty() or plant_name == "Plant":
			plant_name = str(plant.name)
		plant_selector.add_item(plant_name)

	var care_card := PanelContainer.new()
	care_card.add_theme_stylebox_override("panel", bubble(CREAM, 16, 10))
	layout.add_child(care_card)
	var care := VBoxContainer.new()
	care.add_theme_constant_override("separation", 3)
	care_card.add_child(care)
	text_label(care, "Happy plant conditions", 15)
	requirements_label = text_label(care, "", 13)

	water_slider = create_slider(layout, "Water")
	sunlight_slider = create_slider(layout, "Sunlight")
	temperature_slider = create_slider(layout, "Temperature")

	progress_label = text_label(layout, "Growth: 0%", 16)
	growth_bar = ProgressBar.new()
	growth_bar.max_value = 100
	growth_bar.show_percentage = false
	growth_bar.custom_minimum_size.y = 18
	growth_bar.add_theme_stylebox_override("background", bubble(TRACK, 10, 0))
	growth_bar.add_theme_stylebox_override("fill", bubble(LEAF, 10, 0))
	layout.add_child(growth_bar)

	var status_card := PanelContainer.new()
	status_card.add_theme_stylebox_override("panel", bubble(CREAM, 16, 10))
	layout.add_child(status_card)
	var status_layout := VBoxContainer.new()
	status_card.add_child(status_layout)
	status_label = text_label(status_layout, "", 14)
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	mature_label = text_label(status_layout, "", 13)
	mature_label.add_theme_color_override("font_color", LEAF)

	plant_selector.item_selected.connect(select_plant)
	water_slider.value_changed.connect(update_conditions)
	sunlight_slider.value_changed.connect(update_conditions)
	temperature_slider.value_changed.connect(update_conditions)
	get_viewport().size_changed.connect(fit_panel)
	select_plant(0)
	fit_panel.call_deferred()

func fit_panel():
	if not is_instance_valid(panel):
		return
	var viewport_size := get_viewport().get_visible_rect().size
	var minimum := panel.get_combined_minimum_size()
	panel.scale = Vector2.ONE * minf(1.0, minf((viewport_size.y - 32.0) / maxf(minimum.y, 1.0), (viewport_size.x - 32.0) / maxf(minimum.x, 1.0)))

func create_slider(parent: Node, label_text: String) -> HSlider:
	var label := text_label(parent, label_text, 15)
	slider_labels.append(label)
	var slider := HSlider.new()
	slider.min_value = 0
	slider.max_value = 100
	slider.step = 1
	slider.custom_minimum_size = Vector2(230, 22)
	slider.add_theme_stylebox_override("slider", bubble(TRACK, 8, 4))
	slider.add_theme_stylebox_override("grabber_area", bubble(LEAF, 8, 4))
	slider.add_theme_stylebox_override("grabber_area_highlight", bubble(Color("#50a66a"), 8, 4))
	parent.add_child(slider)
	return slider

func select_plant(index):
	selected_plant = plants[index]
	water_slider.set_value_no_signal(selected_plant.water)
	sunlight_slider.set_value_no_signal(selected_plant.sunlight)
	temperature_slider.set_value_no_signal(selected_plant.temperature)
	var data = selected_plant.data
	requirements_label.text = "Water %d  •  Sun %d\nTemperature %d" % [
		data.ideal_water, data.ideal_sunlight, data.ideal_temperature]
	refresh_slider_labels()

func refresh_slider_labels():
	slider_labels[0].text = "Water   %d%%" % water_slider.value
	slider_labels[1].text = "Sunlight   %d%%" % sunlight_slider.value
	slider_labels[2].text = "Temperature   %d%%" % temperature_slider.value

func update_conditions(_value):
	if selected_plant == null:
		return
	selected_plant.water = water_slider.value
	selected_plant.sunlight = sunlight_slider.value
	selected_plant.temperature = temperature_slider.value
	refresh_slider_labels()

func _process(_delta):
	if selected_plant == null:
		return
	progress_label.text = "Growth  %d%%" % selected_plant.growth
	growth_bar.value = selected_plant.growth
	var mature_count := 0
	for plant in plants:
		if plant.growth >= 100:
			mature_count += 1
	mature_label.text = "Mature plants: %d / %d" % [mature_count, plants.size()]
	if mature_count == plants.size():
		status_label.text = "You did it! Your garden is thriving!"
	elif selected_plant.growth >= 100:
		status_label.text = "Fully grown! Lovely work."
	elif selected_plant.conditions_are_good():
		status_label.text = "Happy and growing!"
	else:
		status_label.text = "Adjust the sliders to help it grow."
