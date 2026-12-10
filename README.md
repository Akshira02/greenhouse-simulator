# Greenhouse Simulator — ECS 179

A self-directed Godot 4.7.2 plant-care simulator with sunflower, cactus and mushroom species. Players adjust water, sunlight and temperature to grow all three plants to maturity.

## Project status

The complete Godot project is prepared locally; the binary model assets and scene files must still be uploaded before this repository can run the game.

## Proposed competency claims

### Design Patterns — Mastery (target)
The Type Object/data-driven approach separates the species configuration from shared growth behavior. Each species has a PlantData resource with ideal conditions, tolerance and growth speed. This avoids separate species-specific scripts or a long conditional chain. The common rule assumes a shared tolerance model; a species with fundamentally different behavior would require an extension. Supplemental AI-assisted tests have been prepared, but runtime results are not yet recorded. Demonstrate extending the resource configuration and explain the alternatives before claiming Mastery.

### Design Context — Developed (target)
The game simplifies plant-care into direct 0–100 sliders and visible growth feedback, rather than inventory management and daily schedules. Species have distinct environmental needs. This is a retrospective comparison with farming simulation conventions, not evidence that external research informed the original implementation. Document an actual reference comparison and its connection to a design decision.

### Evaluation and Iteration — Developed (target)
Local development identified selection and slider responsiveness issues; the student subsequently reported the interaction working. The UI restores each plant's saved slider values without emitting change signals. Later feedback identified identical dropdown labels and undesirable model scaling. Explicit species names were added in the prepared revision; the scaling issue is not claimed fixed. Latest changes require local retesting.

## Assistance
ChatGPT assisted with GDScript, troubleshooting, documentation, resource name fixes and supplemental test authoring. The student worked in Godot, integrated models, and reported gameplay observations. Asset origins and licensing should be verified before public upload.
