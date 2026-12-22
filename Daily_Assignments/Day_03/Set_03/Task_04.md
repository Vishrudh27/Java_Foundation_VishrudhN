# Task 04 - Acceptance Criteria

## US01 - Search doctors

**Scenario 1**

**Given** doctors are listed

**When** I search by name or speciality

**Then** only matching doctors are shown.

## US02 - View available slots

**Scenario 1**

**Given** a doctor has open and booked slots

**When** I view the schedule for a date

**Then** only open future slots can be selected.

## US03 - Book an appointment

**Scenario 1**

**Given** I have selected an open future slot

**When** I confirm the booking

**Then** one appointment is created and the slot becomes unavailable.

**Scenario 2 (negative)**

**Given** another patient has already booked the selected slot

**When** I try to confirm

**Then** the app shows 'Slot already taken', creates no extra appointment, and lets me choose another slot.

## US04 - View booking confirmation

**Scenario 1**

**Given** my appointment exists

**When** I open its confirmation

**Then** I see the appointment reference, doctor, date and time.

## US06 - Cancel an appointment

**Scenario 1**

**Given** I have an upcoming confirmed appointment

**When** I confirm cancellation

**Then** its status is Cancelled and its slot is available again.

**Scenario 2 (negative)**

**Given** my appointment is already cancelled

**When** I try to cancel it again

**Then** the app shows that it is already cancelled and does not change any other booking.

