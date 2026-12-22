---
name: writing-tests
description: Guidance on taste in writing tests. Load whenever you need to write or review regression, unit or any other code tests.
---

### Test Behavior, Not Implementation

A test is a claim about what users of the code can observe through its interface: return values, errors, state they can read back, and effects on outside systems. Private helpers, internal call order, and intermediate data are implementation. A good test reads like a specification: "user can checkout with valid cart" tells you exactly what capability exists, and it survives refactors because it doesn't care about internal structure.

Judge each test against two imagined edits:

- **Break the behavior** (a wrong value, a skipped or doubled effect). If the test still passes, it proves nothing. The usual causes are a loose assertion, an expected value computed by the code under test, and an assertion on data the test built itself.
- **Change the internals** and keep every observable result. If the test fails, it is pinned to the implementation.

Keep a test that catches the first edit and survives the second. Rewrite or delete the rest. Drive the code through its public interface with a concrete input, and derive the expected value from the requirement. What an external service receives is behavior. A call to an internal helper is not. Pair "this never happens" with a case where it does happen. Assert the error type that callers branch on, not the message.

When not to write tests:

- Tautological: Skip compiler or linter guarantees, trivial forwarding, and assertions that merely repeat mock values or implementation details.
- Typesafe: When type safety is a sufficient, and simpler guarantee.
- Invented cases: Test should only cover requirements, observed bugs, or documented behavior. Do not invent hypothetical requirements or edge cases to justify coverage.

Slim down or remove existing unit tests that exhibit these problems when you see them. You are allowed and encouraged to run test/lint/typecheck scripts to validate your work. You are also encouraged to use the browser for development on Storybook or the dev server. Please attach screenshots or videos when you want to show the user how your implementation looks.
