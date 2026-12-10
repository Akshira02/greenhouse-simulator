extends Node3D

@export var data: PlantData

var water: float = 50
var sunlight: float = 50
var temperature: float = 50
var growth: float = 0

enum GrowthState { SEED, SPROUT, GROWING, MATURE }
var state = GrowthState.SEED

@onready var model: Node3D = $PlantModel
@onready var pot: Node3D = $Pot
var original_basis: Basis
var base_anchor: Vector3
var soil_anchor: Vector3

func _ready() -> void:
	original_basis = model.transform.basis
	var plant_bounds = mesh_bounds(model, model)
	base_anchor = plant_bounds.get_center()
	base_anchor.y = plant_bounds.position.y
	var pot_bounds = mesh_bounds(pot, self)
	if pot_bounds.size.length_squared() > 0.0:
		soil_anchor = pot_bounds.get_center()
		soil_anchor.y = pot_bounds.end.y - pot_bounds.size.y * 0.12
	else:
		soil_anchor = model.position + original_basis * base_anchor
	update_model()

# Measure imported geometry in a common coordinate space, including nested meshes.
func mesh_bounds(root: Node3D, space: Node3D) -> AABB:
	var bounds := AABB()
	var found := false
	var pending: Array[Node] = [root]
	while not pending.is_empty():
		var node: Node = pending.pop_back()
		for child in node.get_children():
			pending.append(child)
		if node is MeshInstance3D and node.mesh != null:
			var relative: Transform3D = space.global_transform.affine_inverse() * node.global_transform
			var box: AABB = relative * node.get_aabb()
			bounds = bounds.merge(box) if found else box
			found = true
	return bounds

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
	var progress := clampf(growth / 100.0, 0.0, 1.0)
	var width := lerpf(0.65, 1.0, progress)
	var height := lerpf(0.08, 1.0, progress)
	# Scale along the greenhouse's vertical axis, not an imported mesh's origin.
	var grown_basis := Basis.from_scale(Vector3(width, height, width)) * original_basis
	# Keep the bottom of the mesh fixed at the soil as its size changes.
	model.transform = Transform3D(grown_basis, soil_anchor - grown_basis * base_anchor)
