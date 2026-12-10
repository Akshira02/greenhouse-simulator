# Greenhouse Simulator — ECS 179 Self-Directed Project

A small 3D plant-care simulator. Select a sunflower, cactus or mushroom and adjust its water, sunlight and temperature. Growth occurs when all three values are within the species' tolerance. Mature every plant to win.

## Run
Import project.godot in Godot 4.7.2 and press F5. Select plants from the dropdown and adjust the sliders. Values are abstract gameplay units, not horticultural measurements.

## Design Patterns — Mastery

Evidence: [PlantData](scripts/plant_data.gd), [shared plant behavior](plant.gd), [reusable scene](plant.tscn), [species resources](resources/), [growth checks](tests/growth_checks.gd).

The implementation uses the Type Object pattern: a common plant scene and script read species-specific ideal conditions, tolerance and growth rate from PlantData resources. Water, sunlight, temperature, growth and state belong to each plant instance. This avoids three separate scripts or a species-specific conditional chain. For example, cactus grows at 8 units/second, whereas sunflower and mushroom use the default 10; each uses different ideal conditions. The shared tolerance rule is simple to maintain but would need extension for species with fundamentally different growth behavior. Seed, sprout, growing and mature are progress thresholds, not separate State-pattern objects.

The three existing species demonstrate reuse. Open tests/growth_checks.tscn and press F6 for twelve supplemental checks covering species labels, ideal growth, unsuitable water and the maturity cap. ChatGPT helped prepare these tests; the latest local test result is not yet recorded. An additional resource can reuse the growth script, but a new scene instance and visual asset still need configuration.

## Design Context — Developed

Evidence: [scene](greenhouse.tscn), [UI](greenhouse_ui.gd), [species configuration](resources/), [original 3D assets](assets/).

I created the greenhouse, pot and three plant models myself. I chose a compact, low-pressure plant-care simulation with a fixed camera, direct environmental controls, visible growth and a shared maturity goal. The species differ in their requirements: cactus is dry, bright and warm (20 water, 90 sunlight, 85 temperature); mushroom is moist and dim (85 water, 15 sunlight); sunflower prefers bright and warmer conditions (85 sunlight, 65 temperature). The settings simplify environmental needs into a readable 0–100 scale. Compared retrospectively with farming-simulation conventions of daily schedules and inventory, my design focuses on direct experimentation and feedback. No specific pre-development reference study is documented.

## Evaluation and Iteration — Developed

Evidence: [UI](greenhouse_ui.gd), [species resources](resources/), [iteration record](documentation/iteration.md).

During development I tested the project, encountered slider and selection problems, made edits and confirmed the interaction worked after troubleshooting. The current UI restores each selected plant's values with set_value_no_signal, preventing selection from triggering unwanted changes. I later noticed identical plant labels and undesirable horizontal movement during growth. The resource names are now explicit. Model scaling remains a possible limitation because the script scales the parent of offset model children; no fix or retest is claimed for that issue. The latest label and switching behavior should be checked locally.

## Individual contribution and assistance
I independently created all five 3D models (greenhouse, pot, sunflower, cactus and mushroom), developed the game concept, made numerous direct edits to the Godot project, integrated and positioned the models and tested gameplay. ChatGPT assisted with implementation suggestions, troubleshooting, species-label correction, supplemental test authoring and documentation. No independent runtime test result is claimed for the current checkout.
