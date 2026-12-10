# Iteration evidence

- Earlier local development: student reported stuck slider/selection behavior and later confirmed the interaction worked. Exact before/after build and measurements were not preserved in the uploaded archive.
- Later observation: dropdown labels all read Plant. Inspection of the three `.tres` resources showed that `plant_name` inherited the default. Submission-preparation revision sets Sunflower, Cactus and Mushroom explicitly.
- Later observation: scaling a plant caused unwanted horizontal motion. The uploaded scene has offset model children and uniform scale; this remains a possible visual limitation. No fix or retest is claimed here.

## Local retest to complete

1. Run the game and verify the three dropdown labels.
2. Set sunflower water to 70, switch to cactus, change its water, then return to sunflower. Record whether sunflower retains 70 and cactus retains its own setting.
3. Try ideal and nonideal environmental conditions; record growth behavior.
4. Run the 12-check scene with F6 and save its output.
5. Record actual outcomes and any further visual issue. Do not mark a test as passed until observed.
