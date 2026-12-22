# Task 5 - Sprint Review

Airline Web Check-in | Day 8 (sample review)

**Sprint Goal:** Allow passengers to retrieve a booking, verify their details, choose a free seat and receive a boarding pass online.

**Participants:** Product Owner, Scrum Master, six developers, airline operations and a customer service representative.

## Agenda (35 minutes)

| Time | Topic | Lead |
|---|---|---|
| 5 min | Remind everyone of the goal and discuss the sprint outcome | Product Owner |
| 15 min | Demonstrate the working check-in flow | Developers |
| 5 min | Explain the seat-upgrade blocker and remaining tests | Dev 4 / Scrum Master |
| 10 min | Collect feedback and agree on backlog changes | Everyone |

## Demonstration script

Use a sample eligible booking (ABC123, Rao) in a test environment.

| Story | Demo action | Expected result / acceptance criteria | Sample outcome |
|---|---|---|---|
| US01 - Retrieve booking | Enter valid reference and last name. Repeat with an invalid reference. | Correct booking is displayed. Invalid details show an error without revealing another booking. | Done |
| US02 - Verify passenger details | Confirm required details, then try with a required field missing. | Valid details are accepted. Missing information prevents continuation. | Done |
| US03 - Select available seats | Pick free seat 14A, then try a seat that is already taken. | Free seat is reserved. Taken seat is rejected and alternatives are displayed. | Done |
| US05 - Generate boarding pass | Finish check-in after selecting a free seat and download the pass. | Boarding pass shows the passenger, flight and chosen seat. Incomplete check-in cannot generate a pass. | Done |
| US04 - Purchase seat upgrade | Explain mock payment success/failure handling. Show the open impediment. | An approved sandbox payment must confirm the upgrade once. A failed payment must not upgrade the seat. | Not Done: real sandbox verification pending |

## Sprint outcome and feedback

In this simulation, 16 of the planned 24 story points meet the Definition of Done. The remaining 8 points belong to US04. The core check-in goal is met because passengers can use the free-seat flow. Seat upgrade is not part of the usable increment.

Ask stakeholders whether the error message for unavailable seats is clear and whether the boarding pass contains the information they need. Record their actual feedback when conducting the exercise. The Product Owner will reorder US04 and any new feedback for the next sprint.

