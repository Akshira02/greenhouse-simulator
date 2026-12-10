# Greenhouse Simulator — ECS 179 Self-Directed Project

A small 3D plant-care simulator built in Godot 4.7. Select a sunflower, cactus or mushroom and adjust its water, sunlight and temperature. Growth occurs only when all three conditions are within the species' tolerance. Mature all three plants to win.

## Run

Import `project.godot` in Godot 4.7.2 and press F5. Select plants from the dropdown and use the sliders. The interface displays ideal conditions, growth and maturity progress. Values are abstract gameplay units, not horticultural measurements.

## Competency claims (proposed, not yet graded)

### Design Patterns — Mastered (target)

Evidence: [PlantData resource](scripts/plant_data.gd), [shared plant behavior](plant.gd), [reusable scene](plant.tscn), [species resources](resources/), [growth checks](tests/growth_checks.gd).

The Type Object/data-driven approach separates species configuration from the shared growth behavior. Each plant instance has independent water, sunlight, temperature and growth state. Three resource files supply differing requirements without duplicating the growth algorithm. Compared with separate scripts or a species-specific conditional chain, this makes new species easier to configure and reduces duplicated logic. A limitation is that the shared rule assumes the same tolerance for all conditions; a species with a fundamentally different growth rule would need an extension. The growth states are derived from progress thresholds rather than separate state-pattern objects.

To evaluate: open `tests/growth_checks.tscn` and press F6. The 12 AI-assisted checks cover labels, ideal growth, unsuitable water and maturity for each species. This suite was added during submission preparation and has not been executed in this environment. Demonstrate adding a fourth resource without changing `plant.gd` and explain the tradeoffs during a checkoff before asserting Mastery.

### Design Context — Developed (target)

Evidence: [environment interface](greenhouse_ui.gd), [species data](resources/), [scene and imported visual assets](greenhouse.tscn).

The game uses a low-pressure plant-care simulation: direct environmental sliders, visible species requirements and a shared maturity goal. It simplifies real environmental needs into readable 0–100 settings. The sunflower favors light, cactus favors dry/hot/bright conditions, and mushroom favors moist/dim conditions. The design can be compared retrospectively with farming sims that make care a repeated activity, but substitutes immediate experimentation for daily schedules and inventory. No pre-development research record is included; document an actual comparison and explain how it relates to an implementation decision before submitting this claim.

### Evaluation and Iteration — Developed (target)

Evidence: [UI](greenhouse_ui.gd), [species resources](resources/), [iteration record](documentation/iteration.md).

During development, the student reported selection/slider issues and later confirmed the interaction worked. The UI restores each plant's slider values without emitting change signals, and stores changes on the selected plant. A later report identified identical dropdown labels and model movement during growth. Inspection confirmed the resource names were unset; this revision sets explicit names for the three species. Retest selection, independent values and visual growth locally. The original model scaling behavior is retained; its reported visual issue is not claimed resolved. No outside-user feedback or unperformed retest is asserted.

## Assistance and assets

ChatGPT assisted with implementation guidance, debugging, documentation, resource-name fixes and the supplemental checks. The student worked in Godot, integrated models, and reported issues during local testing. Confirm asset authorship and licenses before publishing; the uploaded archive contains GLB files but no source/license record. This package preserves those assets and the existing gameplay except for species labels and explicit startup scene path. No Godot runtime was available during packaging.
