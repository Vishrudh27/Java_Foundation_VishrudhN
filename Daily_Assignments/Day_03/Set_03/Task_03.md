# Task 03 - INVEST Review

I checked the first draft against Independent (I), Negotiable (N), Valuable (V), Estimable (E), Small (S) and Testable (T).

| Story | I | N | V | E | S | T | Review |
|---|---|---|---|---|---|---|---|
| US01 | Yes | Yes | Yes | Yes | Yes | Yes | Clear outcome and scope. |
| US02 | No | Yes | Yes | Yes | Yes | Yes | Originally tied to completing the booking. |
| US03 | Yes | Yes | Yes | Yes | Yes | No | Original wording did not define a successful booking. |
| US04 | Yes | Yes | Yes | Yes | Yes | Yes | Clear outcome and scope. |
| US05 | Yes | Yes | Yes | Yes | Yes | Yes | Clear outcome and scope. |
| US06 | Yes | Yes | Yes | Yes | Yes | No | No clear result after cancelling. |
| US07 | No | Yes | Yes | Yes | Yes | Yes | Originally required rescheduling and cancellation together. |
| US08 | Yes | Yes | Yes | Yes | Yes | Yes | Clear outcome and scope. |
| US09 | Yes | Yes | Yes | Yes | Yes | Yes | Clear outcome and scope. |
| US10 | Yes | Yes | Yes | Yes | Yes | Yes | Clear outcome and scope. |
| US11 | Yes | Yes | Yes | Yes | Yes | Yes | Clear outcome and scope. |
| US12 | Yes | Yes | Yes | Yes | Yes | Yes | Clear outcome and scope. |

## Rewrites

| Story | First draft | Why it needed changing | Revised story |
|---|---|---|---|
| US02 | As a patient, I want to see slots only while booking, so that I can choose a time. | Cannot be tested or used separately from booking. | As a patient, I want to see a doctor's available dates and time slots, so that I can choose a suitable time. |
| US03 | As a patient, I want booking to work properly, so that I can visit the hospital. | "Properly" is not testable. A successful booking must reserve one slot. | As a patient, I want to book one available slot for a selected doctor, so that I can arrange my hospital visit. |
| US06 | As a patient, I want to cancel easily, so that I do not have to go. | "Easily" is unclear. Cancellation must change status and release the slot. | As a patient, I want to cancel an upcoming appointment from my account, so that the slot can be used by another patient. |
| US07 | As a patient, I want to reschedule and cancel before viewing changes, so that I know my appointment status. | Depends on both actions unnecessarily. | As a patient, I want to see the latest date, time and status of my appointment, so that I can check whether a change or cancellation worked. |

The revised stories pass INVEST in the proposed scope. Existing doctors, slots and appointments can be supplied as test data, so stories can be tested separately even though the features share booking data. Final acceptance criteria make the expected results clear.

