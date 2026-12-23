


# PHASE 2: ACCESS REVIEWS

## 7. Business Scenario – Quarterly Employee Access Certification

Adetutu Technologies has identified that employees sometimes retain access to departmental resources after their responsibilities change.

For example:

Michael Adams previously worked in IT as a System Administrator.

He has now moved to Operations and works as an Operations Manager.

Although his identity information has been updated, the organisation wants to verify that he no longer requires his previous IT access.

Management has also requested that departmental managers periodically confirm whether employees still need access to their departmental groups.

The organisation therefore wants to introduce quarterly access reviews.

### Business Requirements

| Requirement | Configuration |
|---|---|
| Review name | AR_Departmental_Access_Q1 |
| Resource | Departmental security groups |
| Review frequency | Quarterly |
| Reviewers | Departmental managers or group owners |
| Decision | Approve or deny continued access |
| Target users | Internal employees |
| Action | Apply review decisions |
| Evidence | Review results and audit logs |

## 8. Implementation Steps – Phase 2

### Step 1: Review Existing Departmental Groups

1. Sign in to Microsoft Entra Admin Center.
2. Navigate to:

   Identity > Groups > All groups

3. Locate the departmental groups.
4. Review their members and owners.

The groups include:

- GG_HR_Users
- GG_IT_Users
- GG_Finance_Users
- GG_Operations_Users
- GG_Sales_Users
- GG_Management_Users

**Important:**

Confirm whether each group is cloud-managed or synchronised from on-premises Active Directory.

This project will use supported resources for the access review demonstration. Where a synchronised group cannot be managed through the intended governance process, use an equivalent cloud-managed test group.

### Step 2: Confirm Group Ownership

Access reviews require an accountable reviewer.

1. Open the selected group.
2. Navigate to Owners.
3. Confirm that the correct departmental manager is listed.
4. Add an appropriate owner if required.
5. Save the changes.

Example ownership:

| Group | Business Owner |
|---|---|
| GG_HR_Users | HR Manager |
| GG_IT_Users | IT Manager |
| GG_Finance_Users | Finance Manager |
| GG_Operations_Users | Operations Manager |
| GG_Sales_Users | Sales Manager |
| GG_Management_Users | Managing Director |

For the lab, use suitable test accounts where real business owners are unavailable.

### Step 3: Create an Access Review

1. Navigate to:

   Identity Governance > Access Reviews

2. Select New access review.
3. Select the resource type to review.
4. Choose Teams + Groups.
5. Select the specific group to review.

For the initial test, select:

GG_IT_Users

6. Set the scope to Everyone.
7. Continue to the Reviewers section.

### Step 4: Configure Reviewers

1. Select Group owner(s) or the appropriate named reviewer.
2. Confirm the IT Manager is the group owner or selected reviewer.
3. Configure a fallback reviewer if required.
4. Set the review duration.

For the lab:

- Reviewer: IT Manager.
- Review duration: 14 days.
- Review frequency: Quarterly.

### Step 5: Configure Review Settings

Configure the review settings according to the business requirements.

Consider the following:

- Require reviewers to provide a justification where appropriate.
- Enable email notifications.
- Enable reminders.
- Configure the behaviour for users who are not reviewed.
- Configure the action to apply when the review is completed.

For the initial demonstration, use a deliberate review process rather than automatically removing users without understanding the consequences.

Review the available options carefully before enabling automatic application of decisions.

### Step 6: Review and Create

1. Review the resource selection.
2. Confirm the review scope.
3. Confirm the reviewer.
4. Confirm the duration.
5. Confirm the recurrence.
6. Confirm the final settings.
7. Create the access review.

**Evidence to capture:**

- Access review configuration.
- Selected group.
- Reviewer configuration.
- Review recurrence.

### Step 7: Perform the Access Review

1. Sign in as the IT Manager.
2. Open the access review notification or My Access portal.
3. Locate the active review.
4. Review each group member.
5. Determine whether each employee still requires IT access.
6. Approve users who still require access.
7. Deny users who no longer require access.
8. Provide justification for the decisions.
9. Submit the review decisions.

### Step 8: Test the Mover Scenario

Use Michael Adams as the test employee.

Business context:

Michael Adams previously worked in IT as a System Administrator.

He has moved to Operations as an Operations Manager.

His previous IT group membership should be reviewed because he no longer requires the same level of departmental access.

1. Locate Michael Adams in the IT group access review.
2. Review his current role and business justification.
3. Select the appropriate decision.
4. Deny continued IT group access if the IT Manager confirms it is no longer required.
5. Submit the decision.

**Important:**

The access review decision does not independently update the on-premises AD department, job title, or OU.

If the group is synchronised from AD DS, remove the membership at the authoritative source in Active Directory.

For cloud-managed groups, apply the review decision through the supported Entra governance process.

### Step 9: Complete the Access Review

1. Return to the access review.
2. Confirm that the reviewers have submitted their decisions.
3. Stop or complete the review according to the configured process.
4. Apply the review results.
5. Check the review status.
6. Confirm whether the requested access changes were successfully applied.

### Step 10: Validate the Results

For cloud-managed groups:

1. Navigate to the relevant group.
2. Open Members.
3. Confirm that users approved for continued access remain members.
4. Confirm that users denied access have been removed if the review configuration and completion process applied that decision.

For synchronised groups:

1. Open Active Directory Users and Computers on AD-DS01.
2. Locate the authoritative group.
3. Verify the user's membership.
4. Remove the membership through the approved AD DS administration process where necessary.
5. Allow Microsoft Entra Cloud Sync to process the change.
6. Confirm the result in Microsoft Entra ID.

**Expected Result:**

The organisation has a documented process for reviewing group access and removing access that is no longer required.

---

## 9. Business Scenario – External Contractor Access Review

Adetutu Technologies has engaged an external consultant to support the Finance Modernisation Project.

The consultant has been invited into the Microsoft Entra tenant as a B2B guest.

The consultant requires access to project resources for a limited period.

Management wants to ensure that external access is reviewed regularly and removed when the business relationship ends.

### Business Requirements

| Requirement | Configuration |
|---|---|
| User type | External B2B guest |
| Resource | Project access group |
| Reviewer | Finance Project Manager |
| Review frequency | Monthly |
| Decision | Confirm or deny continued access |
| Access removal | When access is no longer required |
| Evidence | Access review results |

## 10. Implementation Steps – Guest Access Review

### Step 1: Create or Identify a Guest User

1. Navigate to:

   Identity > Users > All users

2. Identify an existing test guest user or invite a test external account.
3. Confirm the account is displayed as a guest user.
4. Assign the guest to the project resource group through the appropriate access process.

Do not use a real external person's account without permission.

### Step 2: Create the Guest Access Review

1. Navigate to:

   Identity Governance > Access Reviews

2. Select New access review.
3. Select Teams + Groups.
4. Choose the appropriate project group.
5. Set the review scope to Guest users only.
6. Continue to the reviewer configuration.

### Step 3: Configure the Reviewer

1. Select the Finance Project Manager.
2. Set the review duration to 7 days for the lab.
3. Configure notifications and reminders.
4. Configure the review recurrence to monthly if supported by the selected review configuration.
5. Configure the review decision behaviour.

### Step 4: Create the Review

1. Review the configuration.
2. Confirm the selected project group.
3. Confirm that the review includes guest users.
4. Confirm the reviewer.
5. Create the access review.

### Step 5: Review the Guest User

1. Sign in as the Finance Project Manager.
2. Open the access review.
3. Review the external user's identity.
4. Confirm whether the consultant is still working on the project.
5. Approve continued access if the engagement is still active.
6. Deny access if the consultant no longer requires it.
7. Submit the decision.

### Step 6: Apply the Review Decision

1. Return to the access review.
2. Complete the review.
3. Apply the decisions.
4. Confirm whether the guest's group access was removed.

If the guest has access through multiple groups, applications, or access packages, review those assignments separately.

Do not assume that removing a guest from one group removes all access to the tenant.

### Step 7: Validate Guest Access

1. Navigate to Identity > Users > All users.
2. Locate the guest account.
3. Review the account's group memberships.
4. Review relevant application assignments.
5. Review access package assignments.
6. Confirm that unnecessary access has been removed.
7. Check the audit logs.

Depending on the configured review and guest lifecycle settings, the guest account may remain in the directory after access is removed.

Account deletion and access removal are separate administrative decisions.

### Phase 2 Expected Outcome

- Departmental access reviews have been configured.
- Business owners can review employee access.
- Unnecessary access can be identified.
- Review decisions can be applied.
- Guest user access can be reviewed.
- Access review evidence can be collected.
- Synchronised group changes are handled at the authoritative source.

