
extends CanvasLayer

var plants: Array = []
var selected_plant
var plant_selector: OptionButton
var water_slider: HSlider
var sunlight_slider: HSlider
var temperature_slider: HSlider
var progress_label: Label
var status_label: Label
var requirements_label: Label

func _ready():
	plants = get_parent().get_node("Plants").get_children()

	if plants.is_empty():
		return

	var panel = PanelContainer.new()
	add_child(panel)
	panel.position = Vector2(20, 20)
	panel.custom_minimum_size = Vector2(300, 0)

	var layout = VBoxContainer.new()
	panel.add_child(layout)

	var title = Label.new()
	title.text = "Greenhouse Simulator"
	layout.add_child(title)

	plant_selector = OptionButton.new()
	layout.add_child(plant_selector)

	for plant in plants:
		plant_selector.add_item(plant.data.plant_name)

	requirements_label = Label.new()
	layout.add_child(requirements_label)

	water_slider = create_slider(layout, "Water")
	sunlight_slider = create_slider(layout, "Sunlight")
	temperature_slider = create_slider(layout, "Temperature")

	progress_label = Label.new()
	layout.add_child(progress_label)

	status_label = Label.new()
	layout.add_child(status_label)

	plant_selector.item_selected.connect(select_plant)
	water_slider.value_changed.connect(update_conditions)
	sunlight_slider.value_changed.connect(update_conditions)
	temperature_slider.value_changed.connect(update_conditions)

	select_plant(0)


func create_slider(parent, label_text) -> HSlider:
	var label = Label.new()
	label.text = label_text
	parent.add_child(label)

	var slider = HSlider.new()
	slider.min_value = 0
	slider.max_value = 100
	slider.step = 1
	slider.custom_minimum_size = Vector2(280, 20)
	parent.add_child(slider)

	return slider


func select_plant(index):
	selected_plant = plants[index]

	water_slider.set_value_no_signal(selected_plant.water)
	sunlight_slider.set_value_no_signal(selected_plant.sunlight)
	temperature_slider.set_value_no_signal(selected_plant.temperature)

	var data = selected_plant.data

	requirements_label.text = (
		"Ideal water: %s\nIdeal sunlight: %s\nIdeal temperature: %s"
		% [data.ideal_water, data.ideal_sunlight,
		data.ideal_temperature]
	)


func update_conditions(_value):
	if selected_plant == null:
		return

	selected_plant.water = water_slider.value
	selected_plant.sunlight = sunlight_slider.value
	selected_plant.temperature = temperature_slider.value


func _process(_delta):
	if selected_plant == null:
		return

	progress_label.text = "Growth: %d%%" % selected_plant.growth

	var mature_count = 0

	for plant in plants:
		if plant.growth >= 100:
			mature_count += 1

	if mature_count == plants.size():
		status_label.text = "You win! All plants are mature!"
	elif selected_plant.growth >= 100:
		status_label.text = "Plant is mature!"
	elif selected_plant.conditions_are_good():
		status_label.text = "Plant is growing!"
	else:
		status_label.text = "Adjust environmental conditions."

	status_label.text += "\nMature plants: %d/%d" % [
		mature_count, plants.size()
	]
