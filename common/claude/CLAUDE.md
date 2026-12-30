## Testing on this laptop
- Shared with other agents: never run two test suites at once.
- Run only the tests affected by the change. CI runs the full suite.
- If a test times out, rerun it alone before changing code.
- Stop dev servers and test containers when finished.
