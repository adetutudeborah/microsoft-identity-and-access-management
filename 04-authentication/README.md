# Project 04: Authentication in Microsoft Entra ID | MFA & Self-Service Password Reset

## 1. Project Overview

This project demonstrates the implementation of authentication security controls in Microsoft Entra ID to protect employee identities and secure access to organisational resources.

The implementation covers three major authentication components:

- **Multifactor Authentication (MFA):** Adds an additional layer of authentication to protect employee accounts against unauthorised access.
- **Self-Service Password Reset (SSPR):** Allows employees to independently reset forgotten passwords or unlock their accounts without contacting the IT helpdesk.


## 2. Project Objective

Adetutu Technologies has expanded its workforce and implemented a hybrid identity environment by synchronising employee accounts from its on-premises Active Directory to Microsoft Entra ID. However, the organisation needs to strengthen its authentication security to protect employee accounts and reduce the risk of compromised credentials.

Previously, employees primarily relied on their usernames and passwords to access organisational resources. This creates security risks because compromised passwords could potentially allow unauthorised individuals to access employee accounts Additionally, employees who forget their passwords have to depend on the IT department for assistance, increasing administrative workload and account recovery delays.

The organisation therefore wants to implement a centralised authentication security solution where:

- Employees are required to complete additional verification during sign-in.
- Microsoft Authenticator is available as an authentication method.
- Employees can reset forgotten passwords without contacting the IT department.
- Employees can unlock their accounts through self-service password reset.
- Password resets performed in Microsoft Entra ID can be written back to on-premises Active Directory.


## 3. Environment and Licensing Requirements

### 3.1 Existing Environment

This project builds on the infrastructure established in:
- `environment-setup/`
- `hybrid-identity/`
- `identity-lifecycle/`

### 3.2 Licensing Requirements

- Conditional Access requires an eligible Microsoft Entra ID P1 or higher licence.
- Hybrid SSPR password writeback requires appropriate Microsoft Entra ID P1 or applicable trial licensing.
- Microsoft Authenticator and the available authentication methods have their own feature and licensing considerations.

## 4. Implementation Steps

The implementation is divided into two phases.

1. [Configure Multifactor Authentication](#phase-1-multifactor-authentication-mfa)
2. [Configure Self-Service Password Reset](#phase-2-self-service-password-reset-sspr)


## PHASE 1: MULTIFACTOR AUTHENTICATION (MFA)

## Business Scenario

Adetutu Technologies wants to improve the security of employee accounts by introducing an additional verification requirement during sign-in. Previously, an employee could authenticate using only their username and password. If an attacker obtained these credentials, they could potentially access the employee's Microsoft 365 applications and other cloud resources. The organisation therefore wants to implement Multifactor Authentication to ensure that employees provide an additional verification factor before accessing protected resources.


## Step 1: Configure Microsoft Authenticator in the Authentication Methods Policy

I configured Microsoft Authenticator as an available authentication method in Microsoft Entra ID to provide employees with an additional layer of security during sign-in.

### Implementation

1. Navigated to **Entra ID → Authentication methods → Policies**.
2. Selected **Microsoft Authenticator** from the available authentication methods.
3. Changed the policy state to **Enabled**.
4. Configured the policy to apply to **All users and groups**.
5. Saved the configuration.

![Authentication](./screenshots/01.JPG)

**Result:** Microsoft Authenticator is now enabled as an authentication method for employees, allowing them to use push notifications or time-based one-time passwords (TOTP) for additional sign-in verification.


## Step 2: Configure a Conditional Access Policy to Require MFA

I created a Conditional Access policy to enforce multifactor authentication when employees access cloud applications.

### Implementation

1. Navigated to **Entra ID → Security → Conditional Access**.
2. Created a new policy named **Require MFA for Members of the IT Department (GG-IT) for Cloud Applications**.
3. Configured the user assignment:
   - Include: Select users and groups.
   - Select: `GG-IT
4. Configured the cloud application assignment to include **All cloud apps**.
5. Under **Access controls → Grant**, selected **Require multifactor authentication**.
6. Initially configured the policy in **Report-only** mode to evaluate its impact without enforcing MFA.
7. Reviewed the sign-in activity to verify that the policy matched the intended sign-in attempts.
8. Changed the policy state to **Enabled** after testing.
9. Performed another sign-in test using an employee account to verify that MFA was successfully enforced.

![Authentication](./screenshots/09.JPG)

**Result:** Conditional Access now requires employees to complete multifactor authentication before accessing cloud applications covered by the policy.

## Note: Difference Between Authentication Methods Policy and Conditional Access Policy

Although both configurations contribute to MFA security, they serve different purposes.

| Configuration | Purpose |
|---|---|
| **Authentication Methods Policy** | Determines which authentication methods users are allowed to register and use, such as Microsoft Authenticator, SMS, or FIDO2 security keys. |
| **Conditional Access Policy** | Determines when users must provide additional authentication based on defined conditions, such as user assignments, cloud applications, device state, or sign-in risk. |

### In Summary
- **Authentication Methods Policy:** Makes Microsoft Authenticator available for employees to use.
- **Conditional Access Policy:** Enforces when MFA is required during sign-in.

Both configurations work together: the first provides the available authentication method, while the second determines when employees must use MFA to access organisational resources.


## PHASE 2: SELF-SERVICE PASSWORD RESET (SSPR)

## Business Scenario

Adetutu Technologies wants to reduce the number of password reset requests handled by the IT department. Previously, employees who forgot their passwords had to contact IT administrators to regain access to their accounts. The organisation wants to introduce Self-Service Password Reset so employees can independently verify their identities and reset forgotten passwords.

Because the organisation operates a hybrid identity environment, password resets must also be synchronised with the on-premises Active Directory environment. This will be achieved through Microsoft Entra Cloud Sync password writeback.

### Implementation

## Step 1: Enable Self-Service Password Reset

I enabled Self-Service Password Reset (SSPR) in the Microsoft Entra admin center.

- Navigated to **Entra ID > Password reset > Properties**.
- Set **Self-service password reset enabled** to `ALL`.
- Saved the configuration.
- Verified that the intended users were included in the SSPR scope.

![Authentication](./screenshots/02.JPG)

## Step 2: Configure SSPR Authentication Requirements

I configured SSPR authentication requirements to ensure employees verify their identities before resetting their passwords.

- Set the required number of authentication methods to `2`.
- Reviewed the available authentication methods.
- Confirmed compatibility with the central Authentication Methods policy.
- Saved the configuration.

![Authentication](./screenshots/03.JPG)

> **Note:** Used the central Authentication Methods policy for supported authentication methods instead of the deprecated legacy MFA and SSPR method policies.

## Step 3: Configure SSPR Notifications

I configured password reset notifications to improve security awareness and help employees identify unexpected password reset activities.

- Enabled **Notify users on password resets**.
- Set **Notify all administrators when other administrators reset their passwords** to `NO`.
- Saved and verified the notification settings.

![Authentication](./screenshots/04.JPG)

## Step 4: Configure Password Writeback for Microsoft Entra Cloud Sync

I configured password writeback to allow supported password resets initiated in Microsoft Entra ID to synchronize back to the corresponding on-premises Active Directory accounts. The environment uses Microsoft Entra Cloud Sync to synchronize employee identities from the `adetutu.local` domain.

### 4.1 Verify the Cloud Sync Provisioning Agent Version

I verified that the Microsoft Entra Cloud Sync provisioning agent installed on `AD-SYNC01` met the minimum version requirement of `1.1.977.0`.

- Opened PowerShell as Administrator.
- Retrieved the installed provisioning agent version using the Windows registry.
- Confirmed that the installed version met the minimum requirement.

```powershell
Get-ItemProperty `
    "HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*" |
    Where-Object {
        $_.DisplayName -match "Provisioning Agent"
    } |
    Select-Object DisplayName, DisplayVersion
```

### 4.2 Enable Password Writeback on the Cloud Sync Provisioning Agent

I enabled password writeback on the provisioning agent installed on `AD-SYNC01`.

- Imported the Microsoft Cloud Sync PowerShell module.
- Executed the password writeback configuration command.
- Authenticated using an appropriately privileged Hybrid Identity Administrator account belonging to the new Entra tenant.
- Verified that the configuration completed without errors.

```powershell
Import-Module "C:\Program Files\Microsoft Azure AD Connect Provisioning Agent\Microsoft.CloudSync.Powershell.dll"

Set-AADCloudSyncPasswordWritebackConfiguration -Enable $true -Credential $(Get-Credential)
```

![Authentication](./screenshots/05.JPG)

> **Important:** I used an account belonging to the `AdetutuTechnologies.onmicrosoft.com` tenant to ensure the configuration was applied to the correct Entra environment.

### 4.3 Verify and Configure Active Directory Permissions

I verified that the Cloud Sync provisioning agent had the required Active Directory permissions for password writeback.

Where permission repair was necessary:

- Imported the Cloud Sync PowerShell module.
- Executed the documented permission configuration command.
- Authenticated using appropriately privileged on-premises Enterprise Administrator credentials.
- Allowed the permission changes to replicate.
- Verified the required permissions.

```powershell
Import-Module "C:\Program Files\Microsoft Azure AD Connect Provisioning Agent\Microsoft.CloudSync.Powershell.dll"

Set-AADCloudSyncPermissions -PermissionType PasswordWriteBack -EACredential $(Get-Credential)
```

![Authentication](./screenshots/06.JPG)

> **Note:** Permission repair was only necessary where the required permissions were missing. The Cloud Sync provisioning agent on `AD-SYNC01` was configured to support password writeback operations to the on-premises Active Directory environment.

## Step 5: Enable Password Writeback in Microsoft Entra SSPR

I enabled password writeback in the Microsoft Entra admin center after configuring the Cloud Sync provisioning agent.

### 5.1 Configure On-Premises Integration

- Opened the Microsoft Entra admin center at [https://entra.microsoft.com](https://entra.microsoft.com).
- Navigated to **Entra ID > Password reset > On-premises integration**.
- Located the password writeback configuration.

### 5.2 Enable Password Writeback

I configured the following settings:

- Enabled **Write back passwords to your on-premises directory**.
- Enabled **Write back passwords with Microsoft Entra Connect cloud sync**.
- Enabled **Enable password writeback for cloud users provisioned to active directory**.
- Uncheck **Allow users to unlock accounts without resetting their password**.
- Saved the configuration.

![Authentication](./screenshots/07.JPG)

> **Important:** Password Hash Synchronization (PHS) and password writeback are separate capabilities. PHS sends password updates from on-premises Active Directory to Microsoft Entra ID, while Password writeback sends password changes made in Microsoft Entra ID back to on-premises Active Directory. Enabling PHS does not automatically enable password writeback.


## Step 6: Register Security Information for the Test Employee

Registered the required authentication methods for a test employee account synchronized from the on-premises Active Directory environment.

### 6.1 Open the Security Information Portal

- Opened a new InPrivate browser window.
- Navigated to [https://mysignins.microsoft.com/security-info](https://mysignins.microsoft.com/security-info)
- Signed in using the test employee account.
- Completed the initial sign-in and identity verification requirements.

### 6.2 Register Authentication Methods

- Selected **Add sign-in method**.
- Selected **Microsoft Authenticator**.
- Followed the setup instructions and scanned the displayed QR code.
- Completed the Authenticator verification test.
- Registered an additional authentication method required by the SSPR policy.
- Confirmed that the registered methods appeared on the Security Info page.

![Authentication](./screenshots/08.JPG)

