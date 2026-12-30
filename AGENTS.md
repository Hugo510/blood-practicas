# Blood practice repository

Use Blood 0.0.28 documentation and the installed `blood guide` cards. Run `blood check` after edits. Run only the target exercise tests with `blood test -k eNN_ --engine vm`; exercise 11 needs `--engine native` on Windows. The PowerShell selector chooses the engine automatically.

The exercise implementations intentionally start incomplete. A red assertion is expected; syntax errors are not. Do not change tests to accept incorrect implementations. Do not solve later exercises unless the learner asks. Prefer hints and explain compiler diagnostics. Preserve the original examples in the repository root.

All files belong to the root package; each exercise has a separate namespace. Keep the catalog in scripts/ejercicios.json and the learning route synchronized when adding exercises. No paid services or CI are needed for this local learning workflow.

Use examples in each level before offering hints. Hints are graded in scripts/ejercicios.json; avoid revealing later hints unnecessarily. The selector stores ignored local progress in .practica/. Test runner changes with scripts/probar-herramientas.ps1. Exercises must stay independent, and progress fingerprints must include their own tests and shared examples.
