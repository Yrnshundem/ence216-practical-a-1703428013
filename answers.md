# Practical A - Technical Responses

## Checkpoint 1
Hot Reload calls the `build()` method again to redraw the updated UI, but it does not call `initState()` because the state object's persistent life cycle has already been initialized in memory.

## Section 4 Experiment
Modifying the state outside of `setState()` updates the data values in memory, but it fails to notify Flutter to trigger a UI rebuild to visually display those changes on the screen.