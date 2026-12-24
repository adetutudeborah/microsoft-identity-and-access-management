# Access Reviews

## Business Scenario: Quarterly Employee Access 

Adetutu Technologies conducts quarterly employee access reviews to ensure that employees retain access only to the IT resources required for their current roles and responsibilities.

As employees change departments, take on new responsibilities, or leave the organisation, their access permissions may become outdated. This creates a security risk because employees could retain unnecessary access to sensitive systems and information. To address this challenge, the organisation implemented Microsoft Entra ID Governance Access Reviews for the **GG_IT** security group.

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

## Step 1: Review Existing Departmental Groups

I reviewed the existing departmental groups in Microsoft Entra ID to identify their members, owners, and management types before configuring the access review.

1. Signed in to the Microsoft Entra admin center.
2. Navigated to **Identity → Groups → All groups**.
3. Located the relevant departmental groups.
4. Reviewed the membership and ownership details of each group.

## Step 2: Select the Group for the Access Review

I selected **GG_IT** as the target group for the access review exercise, ensuring that the group was suitable for the intended governance process.

1. Confirmed that **GG_IT** was the intended group for the review.
2. Verified its management type.
3. Confirmed that the selected group was supported by the planned access review configuration.

## Step 3: Create an Access Review

I created an access review in Microsoft Entra Identity Governance to assess whether existing members of the IT group still required access.

1. Navigated to **Identity Governance → Access Reviews**.
2. Selected **New access review**.
3. Selected the resource type to review.
4. Chose **Teams + Groups**.
5. Selected **GG_IT** as the target group.
6. Set the review scope to **Everyone**.
7. Continued to the Reviewers section.

![Access Reviews](./screenshots/01.JPG)
![Access Reviews](./screenshots/02.JPG)
![Access Reviews](./screenshots/03.JPG)

## Step 4: Configure Reviewers

I configured the access review to be completed by the reviewer, who was responsible for determining whether employees still required membership of the IT group.

1. Selected the reviewer.
2. Configured a fallback reviewer where appropriate.
3. Set the review duration to **14 days**.
4. Configured the review recurrence to **Quarterly**.

![Access Reviews](./screenshots/04.JPG)

## Step 5: Configure Review Settings

I configured the review settings to support accountability, timely completion, and controlled application of access review decisions.

### Implementation

1. Enabled the requirement for reviewers to provide justification where appropriate.
2. Enabled email notifications.
3. Enabled reminder notifications to encourage reviewers to complete the review.
4. Configured the behaviour for users who were not reviewed.
5. Reviewed the available options for applying decisions after the review was completed.
6. Avoided enabling automatic removal without first considering the potential impact on users and business operations.

![Access Reviews](./screenshots/05.JPG)

## Step 6: Review and Create the Access Review

I reviewed the access review configuration to ensure that the correct group, review scope, reviewer, duration, and recurrence had been selected.

1. Reviewed the selected resource, **GG_IT**.
2. Confirmed that the review scope was set to **Everyone**.
3. Verified the assigned reviewer.
4. Confirmed the 14-day review duration.
5. Verified the quarterly recurrence.
6. Reviewed the notification, reminder, and decision-application settings.
7. Created the access review.

![Access Reviews](./screenshots/06.JPG)
![Access Reviews](./screenshots/07.JPG)
![Access Reviews](./screenshots/08.JPG)

## Step 7: Perform the Access Review

I tested the access review process by signing in as the assigned reviewer and evaluating whether each member of the IT group still required access.

1. Signed in using the reviewer account.
2. Opened the access review notification or accessed the review through the My Access portal.
3. Located the active access review.
4. Reviewed each member of the IT group.
5. Evaluated whether each employee still required IT group membership.
6. Approved users who still required access.
7. Denied users who no longer required access.
8. Provided justification for the review decisions.
9. Submitted the completed review decisions.

![Access Reviews](./screenshots/09.JPG)
![Access Reviews](./screenshots/10.JPG)
![Access Reviews](./screenshots/11.JPG)
![Access Reviews](./screenshots/12.JPG)
![Access Reviews](./screenshots/13.JPG)
![Access Reviews](./screenshots/14.JPG)

## What I Found

During the access review, I noticed that cloud-managed groups and groups synced from on-premises Active Directory are managed differently.

- **Synchronised users:** I could review their access in Microsoft Entra, as long as the resource and licence supported it.
- **Synchronised groups:** These groups are managed from the on-premises Active Directory. This means I could not directly change their membership in Entra. Any changes had to be made in Active Directory.
- **Cloud-managed groups:** These groups are managed directly in Microsoft Entra, so supported access review decisions can be applied there.

I learned that where a group is managed determines where its membership must be changed. This is important to make sure access review decisions are applied correctly.
