# Task 04 - Claim Registration Acceptance Criteria

## US01 - Select an insurance policy

**Scenario: Eligible policy**

- Given I am signed in and have a policy eligible for the incident
- When I select the policy and continue
- Then the selected policy is saved against my draft claim.

**Scenario: No eligible policy**

- Given I have no eligible policy for the incident
- When I try to continue
- Then the portal explains that no eligible policy is available and does not allow registration to proceed.

## US02 - Enter incident details

**Scenario: Valid incident details**

- Given I have selected an eligible policy
- When I enter a valid incident date, type and description and save
- Then the details are saved in my draft.

**Scenario: Validation failure**

- Given I have selected an eligible policy
- When I enter a future incident date or leave the description empty and try to save
- Then an error is shown beside the invalid field and the invalid data is not saved.

## US03 - Review and submit a claim

**Scenario: Successful submission**

- Given my draft has an eligible policy and valid incident details
- When I review the information and select Submit
- Then one claim is created with Submitted status.

**Scenario: Duplicate submission**

- Given my draft has already been submitted
- When I click Submit again
- Then the existing claim is retained and no duplicate claim is created.

## US04 - Receive a claim reference number

**Scenario: Reference displayed**

- Given my claim was successfully submitted
- When I open the confirmation page
- Then the unique reference of that claim is displayed.

**Scenario: Submission failed**

- Given the claim submission did not complete
- When I view the submission response
- Then no new reference is displayed and I am told the claim was not submitted.
