When a test fails in CI
1. Do not edit anything yet. Note the test name, the commit and the run address.
2. Compare the test with your change (git diff against the base branch). Write down whether the test, or code that it calls, is in the diff.
3. Run only that test once more on the same commit, and do not push before it ends:
   gh workflow run one-test.yml --ref <branch> -f test=<Target/Class/testName>
   Check that headSha of the new run is the commit from step 1.
4. If it fails again with the same message, treat it as a real failure. Find the cause and fix the code, not the test.
5. If it passes, the test is flaky. Change no code and no test. Report the test name, both run addresses and the answer from step 2, then stop.
- Run it again only once. Do not repeat it until it passes.
- A pass on the second run does not show that the code is right. Do not write "fixed" or "no problem".
- Do not add a retry, a sleep or a skip to make it pass.
