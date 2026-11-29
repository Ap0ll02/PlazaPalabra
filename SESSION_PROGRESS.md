# Session progress — November 17, 2026

The in-game questionnaires now follow `P2_Team_10.pdf`:

- Pre-survey: gamer identity, profession, Spanish experience, age eligibility, and preferred learning mode. Selecting “No” for age 18 or older still exits before survey data is saved.
- Both Tomas practice fights use the same three ratings: enjoyment, Spanish-learning difficulty, and clarity of the enemy's next action.
- Post 1 uses the five agreement statements, favorite-part response, and eight seven-position UEQ-S pairs from the study document. The prior SUS items were removed.
- Post 2 uses the three open responses about stopping, praise or criticism, and interest in more language-learning games.

Escape now opens a pause menu in gameplay, including combat, lessons, and dialogue. Resume continues play. Quit returns to the main menu during portion 1 and opens Post 2 during optional portion 2. The existing route to Post 2 after the second portion's final fight remains.

Files changed for this work: `project.godot`, the five survey scripts in `scripts/ui/`, and the new `PauseMenu.tscn`, `pause_menu.gd`, and generated `.gd.uid` file. These changes are uncommitted.

Verification: `git diff --check` passed; Godot 4.4.1 parsed the project and started it headlessly. The Escape menu and survey transitions still need an interactive playthrough. A standalone headless scene test could not access the project autoloads, so it did not verify those interactions.
