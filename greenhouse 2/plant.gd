
extends Node3D

@export var data: PlantData

var water: float = 50
var sunlight: float = 50
var temperature: float = 50
var growth: float = 0

enum GrowthState {
	SEED,
	SPROUT,
	GROWING,
	MATURE
}

var state = GrowthState.SEED

@onready var model = $PlantModel

func _process(delta):
	if data == null:
		return

	if conditions_are_good():
		growth += data.growth_speed * delta

	growth = clampf(growth, 0, 100)

	update_state()
	update_model()

func conditions_are_good() -> bool:
	return (
		abs(water - data.ideal_water) <= data.tolerance
		and abs(sunlight - data.ideal_sunlight) <= data.tolerance
		and abs(temperature - data.ideal_temperature) <= data.tolerance
	)

func update_state():
	if growth >= 100:
		state = GrowthState.MATURE
	elif growth >= 50:
		state = GrowthState.GROWING
	elif growth >= 25:
		state = GrowthState.SPROUT
	else:
		state = GrowthState.SEED

func update_model():
	var plant_size = lerpf(0.2, 1.0, growth / 100.0)
	model.scale = Vector3.ONE * plant_size
