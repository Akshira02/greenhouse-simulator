
extends Resource
class_name PlantData

@export var plant_name: String = "Plant"

@export_range(0, 100) var ideal_water: float = 50
@export_range(0, 100) var ideal_sunlight: float = 50
@export_range(0, 100) var ideal_temperature: float = 50

@export var tolerance: float = 15.0
@export var growth_speed: float = 10.0
