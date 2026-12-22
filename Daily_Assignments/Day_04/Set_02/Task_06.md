# Task 6 - Written Async Stand-up

Airline Web Check-in | Day 5 (simulation)

The six developers work in India and the UK. The teams post updates in a shared channel before 10:00 AM in their own time zone. The UK is on GMT in this example (5 hours 30 minutes behind IST). A short response window is kept at 3:30 PM IST / 10:00 AM GMT.

| Team member | Local post time | Yesterday | Today | Impediment |
|---|---|---|---|---|
| Dev 1 (India) | 9:00 AM IST | Finished booking lookup. | Help test invalid booking references, US01. | None |
| Dev 2 (India) | 9:10 AM IST | Added passenger detail validation. | Finish missing-field tests, US02. | None |
| Dev 3 (India) | 9:20 AM IST | Built free-seat selection. | Check what happens when a seat is taken, US03. | None |
| Dev 4 (UK) | 9:00 AM GMT | Tried the payment sandbox; it stopped responding. | Test mock payment success and failure, US04. | Payment sandbox unavailable, IMP-01 |
| Dev 5 (UK) | 9:15 AM GMT | Started boarding pass generation. | Test download after free-seat check-in, US05. | None |
| Dev 6 (UK) | 9:25 AM GMT | Prepared payment test cases. | Help test boarding pass and seat reservation while waiting for access. | Cannot finish real payment tests, IMP-01 |

## Follow-up

The Scrum Master acknowledges IMP-01 in the channel and shares the escalation update. Dev 4 and Dev 6 will use mock responses for now, and real tests will resume once the provider restores access. The team checks replies during the overlap window and holds a short call only if the blocker needs discussion.

## Async vs live stand-up

| Written async stand-up | Live stand-up |
|---|---|
| Members post at a convenient local time. | Members attend the same 15-minute meeting. |
| Updates stay in writing and can be read later. | Questions and blockers can be discussed immediately. |
| Replies may take longer across time zones. | Finding a suitable common time can be difficult. |

For this distributed team, written updates save time and keep the payment blocker visible. A short live discussion is useful when the payment issue needs immediate decisions. The updates are meant to help developers adjust the day's plan, not to report individually to a manager.

