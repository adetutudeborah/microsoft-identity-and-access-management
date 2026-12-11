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
2. Created a new policy named **Require MFA for cloud applications**.
3. Configured the user assignment to include **All users**.
4. Configured the cloud application assignment to include **All cloud apps**.
5. Under **Access controls → Grant**, selected **Require multifactor authentication**.
6. Initially configured the policy in **Report-only** mode to evaluate its impact without enforcing MFA.
7. Reviewed the sign-in activity to verify that the policy matched the intended sign-in attempts.
8. Changed the policy state to **Enabled** after testing.
9. Performed another sign-in test using an employee account to verify that MFA was successfully enforced.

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