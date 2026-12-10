extends Node

var checks := 0
var failures := 0

func _ready() -> void:
	for species in ["sunflower", "cactus", "mushroom"]:
		var plant = preload("res://plant.tscn").instantiate()
		plant.data = load("res://resources/%s.tres" % species)
		add_child(plant)
		plant.set_process(false)
		var data = plant.data
		plant.water = data.ideal_water
		plant.sunlight = data.ideal_sunlight
		plant.temperature = data.ideal_temperature
		_check(data.plant_name.to_lower() == species, species + " label")
		plant._process(1.0)
		_check(is_equal_approx(plant.growth, data.growth_speed), species + " ideal growth")
		plant.water = 100.0 if data.ideal_water < 50.0 else 0.0
		var previous: float = plant.growth
		plant._process(1.0)
		_check(is_equal_approx(plant.growth, previous), species + " unsuitable water pauses growth")
		plant.water = data.ideal_water
		plant._process(100.0)
		_check(is_equal_approx(plant.growth, 100.0) and plant.state == plant.GrowthState.MATURE, species + " maturity cap")
		plant.queue_free()
	print("Growth checks: %d/%d passed" % [checks - failures, checks])
	get_tree().quit(0 if failures == 0 else 1)

func _check(condition: bool, description: String) -> void:
	checks += 1
	if condition:
		print("PASS: " + description)
	else:
		failures += 1
		push_error("FAIL: " + description)
