# Entitlement Management and Access Packages

## Business Scenario: Controlled Access to a Project

Adetutu Technologies has launched a new internal project called the Finance Modernisation Project. The project requires employees from IT, Finance, and Operations to collaborate.

The project team needs access to:

- Finance project resources.
- A dedicated project security group.

Previously, the IT administrator would manually add each employee to the relevant groups and grant permissions. Management wants to replace this process with a controlled access request system. Employees should request access through the My Access portal. The request must be approved by an authorised manager before access is granted. Access should expire after 90 days unless an extension is approved.


## Step 1: Sign in to Microsoft Entra Admin Center

I signed in to the Microsoft Entra admin center using an administrator account and accessed Identity Governance to begin configuring entitlement management for the Finance Modernisation Project.

1. Opened a web browser and navigated to https://entra.microsoft.com.
2. Signed in using an administrator account.
3. Navigated to **Identity Governance**.

## Step 2: Create a Cloud Security Group for the Project

I created a dedicated cloud-managed security group to manage access for employees participating in the Finance Modernisation Project.

1. Navigated to **Identity → Groups → All groups**.
2. Selected **New group**.
3. Configured the group type as **Security**.
4. Entered the group name **SG_Finance_Modernisation_Project**.
5. Added the description **Access group for the Finance Modernisation Project**.
6. Set the membership type to **Assigned**.
7. Set Microsoft Entra roles to **No**.
8. Added the Finance Project Manager as a suitable group owner.
9. Created the security group.

![Identity Governance](./screenshots/01.JPG)

## Step 3: Create an Entitlement Management Catalog

I created an Entitlement Management catalog to serve as a central container for the Finance Modernisation Project resources and access packages.

### Implementation

1. Navigated to **Identity Governance → Entitlement Management → Catalogs**.
2. Selected **New catalog**.
3. Entered the catalog name **CAT_Finance_Projects**.
4. Added the description **Catalog for Finance project resources**.
5. Enabled the catalog.
6. Disabled external user access for the initial internal-user scenario.
7. Created the catalog.

![Identity Governance](./screenshots/02.JPG)

## Step 4: Configure Catalog Ownership

I configured catalog ownership to delegate responsibility for managing project resources and access packages to the appropriate business stakeholders.

### Implementation

1. Opened the newly created **CAT_Finance_Projects** catalog.
2. Navigated to **Owners**.
3. Added the Finance Project Manager and Global Admin as a catalog owner.
5. Saved the configuration.

![Identity Governance](./screenshots/03.JPG)

## Step 5: Add Resources to the Catalog

I added the Finance Modernisation Project security group to the entitlement management catalog to make it available for inclusion in access packages.

1. Navigated to **Identity Governance → Entitlement Management → Catalogs**.
2. Opened **CAT_Finance_Projects**.
3. Navigated to **Resources**.
4. Selected **Add resources**.
5. Selected **Groups and Teams**.
6. Located and selected **SG_Finance_Modernisation_Project**.
7. Added the security group to the catalog.
8. Verified that the resource appeared in the catalog.

![Identity Governance](./screenshots/04.JPG)

## Step 6: Create the Access Package

I created an access package to provide employees with a structured and controlled method of requesting access to Finance Modernisation Project resources.

1. Navigated to **Identity Governance → Entitlement Management → Access Packages**.
2. Selected **New access package**.
3. Entered the access package name **AP_Finance_Modernisation**.
4. Added the description **Provides approved access to Finance Modernisation Project resources**.
5. Selected **CAT_Finance_Projects** as the catalog.
6. Selected **Next**.
7. Under Resource roles, selected **Add resources**.
8. Added the Finance Modernisation Project security group.
9. Selected **Member** as the appropriate resource role.
10. Added the SharePoint project site resource where available.
11. Selected **Next**.

![Identity Governance](./screenshots/05.JPG)
![Identity Governance](./screenshots/06.JPG)

## Step 7: Configure the Access Request Policy

I configured the access request policy to allow eligible internal employees within the organisation to request access to the Finance Modernisation Project resources.

1. Navigated to the **Requests** tab.
2. Selected the option allowing users in the organisation's directory to request access.
3. Configured the request scope to include the intended internal employees.
4. Restricted access requests to the appropriate target users rather than making the package available to everyone.
5. Continued to the approval settings.

![Identity Governance](./screenshots/07.JPG)
![Identity Governance](./screenshots/08.JPG)

## Step 8: Configure Approval Requirements

I configured an approval workflow to ensure that access requests for the Finance Modernisation Project were reviewed and authorised by the appropriate business stakeholder before access was granted.

### Implementation

1. Enabled the approval requirement.
2. Configured the first-stage approver.
3. Selected the Finance Project Manager as the designated approver.
4. Configured the approval requirements.
5. Added a fallback approver where appropriate.
6. Configured the approval decision timeout.
7. Saved the approval settings.

![Identity Governance](./screenshots/09.JPG)

## Step 9: Configure Assignment Lifecycle

I configured the access package lifecycle settings to ensure that project access was temporary and automatically expired after the required period.

1. Navigated to the **Lifecycle** tab.
2. Configured the assignment expiration settings.
3. Selected the fixed-duration option.
4. Set the access duration to **90 days**.
5. Configured the access review.
6. Saved the lifecycle configuration.

![Identity Governance](./screenshots/10.JPG)
![Identity Governance](./screenshots/11.JPG)

## Step 10: Review and Create the Access Package

I reviewed the access package configuration to ensure that the correct resources, request settings, approval requirements, and lifecycle controls were configured before creating the package.

1. Reviewed the selected catalog.
2. Verified the Finance Modernisation Project security group.
3. Confirmed the access request scope.
4. Reviewed the approval settings.
5. Verified the 90-day assignment expiration.
6. Confirmed the renewal configuration.
7. Created the access package.

![Identity Governance](./screenshots/12.JPG)
![Identity Governance](./screenshots/13.JPG)

## Step 11: Submit an Access Request

I tested the access package by signing in as Daniel James and submitting a request for access to the Finance Modernisation Project resources through the My Access portal.

1. Opened a web browser and navigated to https://myaccess.microsoft.com.
2. Signed in using Daniel James's employee account.
3. Browsed the available access packages.
4. Located **AP_Finance_Modernisation**.
5. Opened the access package.
6. Reviewed the package description and requested resources.
7. Selected the option to request access.
8. Provided a business justification explaining the need for access to the Finance Modernisation Project.
9. Submitted the access request.

![Identity Governance](./screenshots/14.JPG)
![Identity Governance](./screenshots/15.jpeg)

## Step 12: Complete the Approval Process

I tested the approval workflow by signing in as Mia Ward, the Finance Project Manager, and reviewing Daniel James's pending access request.

1. Signed out of Daniel James's employee account.
2. Signed in using the Finance Project Manager account.
3. Opened the approval notification or the My Access approval area.
4. Located Daniel James's pending access request.
5. Reviewed the request details and requested resources.
6. Examined the business justification provided by the employee.
7. Approved the access request.
8. Confirmed the approval result.

![Identity Governance](./screenshots/16.JPG)
![Identity Governance](./screenshots/17.JPG)
![Identity Governance](./screenshots/18.JPG)
![Identity Governance](./screenshots/19.jpeg)

## Step 13: Validate the Access Assignment

I verified that the approved access request resulted in Daniel James being assigned to the Finance Modernisation Project security group and that the access package recorded the assignment details.

1. Returned to the Microsoft Entra admin center.
2. Navigated to the **SG_Finance_Modernisation_Project** security group.
3. Opened **Members**.
4. Confirmed that Daniel James appeared as a group member following the access package approval.
5. Returned to **Identity Governance → Entitlement Management**.
6. Opened **AP_Finance_Modernisation**.
7. Navigated to **Assignments**.
8. Reviewed the assignment details.
9. Confirmed the assignment status and expiration date.

![Identity Governance](./screenshots/20.JPG)
![Identity Governance](./screenshots/21.JPG)