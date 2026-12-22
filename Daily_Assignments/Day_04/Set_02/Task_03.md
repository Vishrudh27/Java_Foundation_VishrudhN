# Task 3 - Impediment Log

Airline Web Check-in | Sprint simulation

| Field | Details |
|---|---|
| ID | IMP-01 |
| Reported | Day 4 |
| Story affected | US04 - Purchase a seat upgrade (8 points) |
| Problem | The payment gateway sandbox stopped responding during integration testing. |
| Impact | The team cannot verify payment success, failure or upgrade confirmation. US04 cannot meet its Definition of Done. |
| Owner | Scrum Master (follow-up); Dev 4 (technical checks) |
| Escalation path | Scrum Master → airline payment integration lead → payment provider support |
| Expected resolution | End of day 6 (two working days from the report; target only) |
| Status | Open on day 5. In the sample review, access is still unavailable on day 8. |

## How the Scrum Master handles it

1. Ask Dev 4 to confirm the outage using a test request and record the error, without sharing credentials.
2. Raise the issue with the payment integration lead on day 4. Ask the provider for a support ticket and recovery time.
3. Help the developers continue using mock payment responses for interface and error-handling tests. The mocks do not replace the real integration tests.
4. Agree with the Product Owner and Developers to focus on regular check-in, free seat selection and boarding pass generation while the dependency is blocked.
5. Check the support ticket daily. If access is not restored by day 6, escalate to the integration lead and inform the Product Owner of the risk.
6. After access returns, Dev 4 and Dev 6 rerun real sandbox tests for successful and failed payments, then verify that the correct seat is assigned only after successful payment. Mark the impediment resolved only after those checks pass.

The Scrum Master coordinates the removal of the blocker. The payment provider must restore its service. If the story remains incomplete, it returns to the Product Backlog for the Product Owner to reorder.

