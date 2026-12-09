# Project 04: Authentication in Microsoft Entra ID | MFA, Self-Service Password Reset and Authentication Methods

## 1. Project Overview

This project demonstrates the implementation of authentication security controls in Microsoft Entra ID to protect employee identities and secure access to organisational resources.

The implementation covers three major authentication components:

- **Multifactor Authentication (MFA):** Adds an additional layer of authentication to protect employee accounts against unauthorised access.
- **Self-Service Password Reset (SSPR):** Allows employees to independently reset forgotten passwords or unlock their accounts without contacting the IT helpdesk.
- **Authentication Methods:** Defines and manages the authentication methods employees can register and use when signing in to Microsoft Entra ID.

## 2. Project Objective

Adetutu Technologies has expanded its workforce and implemented a hybrid identity environment by synchronising employee accounts from its on-premises Active Directory to Microsoft Entra ID. However, the organisation needs to strengthen its authentication security to protect employee accounts and reduce the risk of compromised credentials.

Previously, employees primarily relied on their usernames and passwords to access organisational resources. This creates security risks because compromised passwords could potentially allow unauthorised individuals to access employee accounts.

Additionally, employees who forget their passwords have to depend on the IT department for assistance, increasing administrative workload and account recovery delays.

The organisation therefore wants to implement a centralised authentication security solution where:

- Employees are required to complete additional verification during sign-in.
- Microsoft Authenticator is available as an authentication method.
- Employees can securely register and manage their authentication methods.
- Employees can reset forgotten passwords without contacting the IT department.
- Employees can unlock their accounts through self-service password reset.
- Password resets performed in Microsoft Entra ID can be written back to on-premises Active Directory.
- Administrators can manage authentication policies centrally.
- Authentication configurations are tested and validated before wider deployment.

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

The implementation is divided into three phases.

1. Configure Multifactor Authentication.
2. Configure Self-Service Password Reset.
3. Configure Authentication Methods.


## PHASE 1: MULTIFACTOR AUTHENTICATION (MFA)

## Business Scenario

Adetutu Technologies wants to improve the security of employee accounts by introducing an additional verification requirement during sign-in.

Previously, an employee could authenticate using only their username and password. If an attacker obtained these credentials, they could potentially access the employee's Microsoft 365 applications and other cloud resources.

The organisation therefore wants to implement Multifactor Authentication to ensure that employees provide an additional verification factor before accessing protected resources.