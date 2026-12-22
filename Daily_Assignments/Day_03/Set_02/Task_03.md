# Task 03 - INVEST Review

I - Independent, N - Negotiable, V - Valuable, E - Estimable, S - Small, T - Testable.

## Initial review and splitting

| Initial story | Problem | Vertical split |
|---|---|---|
| As a policyholder, I want to upload, view and replace claim documents so that I can provide evidence. | Too much work for one story. Storage, validation and replacement rules make estimation difficult (E, S). | US05: Upload documents; US06: View documents; US07: Replace rejected documents. |
| As a policyholder, I want to receive claim decisions, see settlement amounts and get payment confirmations so that I know my claim outcome. | Combines several business events and makes testing unclear (E, S, T). | US11: Decision notification; US12: View amount; US13: Payment confirmation. |

Each split is a customer-visible feature with its own UI, logic, data and tests as needed. The split is not into frontend, backend and database tasks.

## Review of final stories

Y = meets the criterion; D = has a dependency to manage.

| Story | I | N | V | E | S | T | Review note |
|---|---|---|---|---|---|---|---|
| US01 | Y | Y | Y | Y | Y | Y | Policy lookup and eligibility check. |
| US02 | D | Y | Y | Y | Y | Y | Depends on US01. Form checks and saving the draft. |
| US03 | D | Y | Y | Y | Y | Y | Depends on US01, US02. Review, validation and duplicate submission protection. |
| US04 | D | Y | Y | Y | Y | Y | Depends on US03. Display the existing claim reference. |
| US05 | D | Y | Y | Y | Y | Y | Depends on US03. File validation, private storage and upload failure handling. |
| US06 | D | Y | Y | Y | Y | Y | Depends on US05. Display the document list. |
| US07 | D | Y | Y | Y | Y | Y | Depends on US05. Replacement and review status changes. |
| US08 | D | Y | Y | Y | Y | Y | Depends on US03. Retrieve the customer’s claims. |
| US09 | D | Y | Y | Y | Y | Y | Depends on US08. Read the current claim status. |
| US10 | D | Y | Y | Y | Y | Y | Depends on US08. Retrieve and display requests. |
| US11 | D | Y | Y | Y | Y | Y | Depends on US03. Decision event and notification delivery. |
| US12 | D | Y | Y | Y | Y | Y | Depends on US03. Display the approved amount. |
| US13 | D | Y | Y | Y | Y | Y | Depends on US03. Payment event and duplicate notification checks. |

Dependencies are kept visible rather than pretending all stories are fully independent. They can be estimated separately and delivered in an order that provides working increments. US05 remains the largest story; restrict the first version to one file per upload, PDF/JPG/PNG, and a proposed 10 MB limit. Confirm limits with the Product Owner.
