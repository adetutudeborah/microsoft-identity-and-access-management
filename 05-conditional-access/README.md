
# Project 05: Conditional Access in Microsoft Entra ID

## 1. Project Overview

This project demonstrates how to use Microsoft Entra Conditional Access to control employee access to organisational resources based on different security conditions. Conditional Access helps organisations make access decisions using signals such as user identity, location, sign-in risk, and device status.

This project builds on the authentication controls implemented in Project 04, where Multifactor Authentication (MFA) was configured using Microsoft Authenticator.

The implementation covers four Conditional Access areas:

- **Baseline Policies:** Establish basic access security requirements for employees.
- **Risk-Based Access:** Apply additional access controls when a sign-in is identified as risky.
- **Location-Based Access:** Apply different access requirements depending on the user's sign-in location.
- **Device-Based Access:** Restrict access based on the security and compliance status of a device.

The objective is to demonstrate how an organisation can use Conditional Access to strengthen authentication security without introducing unnecessary complexity.

## 2. Project Objective

Adetutu Technologies has implemented Multifactor Authentication and Self-Service Password Reset in Microsoft Entra ID. Although MFA provides additional protection against compromised passwords, the organisation wants to introduce more control over how employees access its cloud resources.

The organisation wants to:

- Require MFA when employees access organisational resources.
- Block authentication attempts using legacy authentication protocols.
- Apply additional security requirements when a sign-in is considered risky.
- Apply different access requirements depending on the user's location.
- Restrict access from devices that do not meet organisational security requirements.

To achieve these objectives, I will configure Conditional Access policies in Microsoft Entra ID.

## 3. Existing Environment and Licensing

This project builds on the infrastructure established in the previous projects:

- `environment-setup/`
- `hybrid-identity/`
- `identity-lifecycle/`
- `authentication/`

**Licensing considerations**

| Feature | Requirement |
|---|---|
| Baseline Conditional Access policies | Microsoft Entra ID P1 or eligible licence |
| Location-based Conditional Access | Microsoft Entra ID P1 or eligible licence |
| Risk-based Conditional Access | Microsoft Entra ID P2 |
| Device compliance policies | Microsoft Entra ID P1 or eligible licence and Microsoft Intune |

**Important:** Do not disable Security Defaults unless you have the appropriate Conditional Access licensing and have planned replacement policies. Security Defaults and enabled Conditional Access policies cannot be used together as equivalent enforcement mechanisms.

---

## 4. Project Structure

```text
authentication/
│
└── conditional-access/
    │
    ├── baseline-policies/
    │
    ├── risk-based-access/
    │
    ├── location-based-access/
    │
    ├── device-based-access/
    │
    ├── screenshots/
    │
    └── README.md
```

---

## 5. Implementation Steps

The implementation is divided into four sections:

1. Baseline Conditional Access Policies
2. Risk-Based Access
3. Location-Based Access
4. Device-Based Access

All policies was initially be configured in Report-only mode where available. This allows their impact was reviewed before enforcement.

## PHASE 1: BASELINE CONDITIONAL ACCESS POLICIES

## Business Scenario

Adetutu Technologies wants to establish basic access security requirements for all employees. The organisation wants to ensure that employees use MFA when accessing organisational resources and that authentication attempts using older protocols that do not support modern authentication security controls are blocked. 

## Step 1: Create a Conditional Access Policy to Require MFA

I created a Conditional Access policy in Microsoft Entra ID to require employees to complete multifactor authentication (MFA) before accessing organisational resources.

### Implementation

1. Navigated to **Entra ID → Conditional Access → Policies**.
2. Selected **New policy**.
3. Named the policy **CA001 - Require MFA for All Employees**.
4. Configured the user assignment to include **All users**, excluding directory synchronisation accounts.
5. Configured the target resources to include **All resources**.
6. Under **Access Controls → Grant**, selected **Grant access** and enabled **Require multifactor authentication**.
7. Set the policy state to **Report-only** and selected **Create**.
8. Tested the policy using a test employee account and reviewed the sign-in logs to confirm whether the policy matched the sign-in attempts.
9. After reviewing the results and confirming that the policy would not cause administrative lockout, changed the policy state to **On**.

![Conditional Access](./screenshots/01.JPG)

> **Note:** Employees are required to complete multifactor authentication when accessing organisational resources covered by the Conditional Access policy.


---

## Step 2: Create a Conditional Access Policy to Block Legacy Authentication

I created a Conditional Access policy in Microsoft Entra ID to block legacy authentication protocols and prevent employees from accessing organisational resources using authentication methods that do not support modern security controls such as MFA.

### Implementation

1. Navigated to **Entra ID → Conditional Access → Policies**.
2. Selected **New policy**.
3. Named the policy **CA002 - Block Legacy Authentication**.
4. Configured the user assignment to include **All users**, excluding directory synchronisation accounts.
5. Configured the target resources to include **All resources**.
6. Navigated to **Conditions → Client apps** and enabled the client apps condition.
7. Selected **Exchange ActiveSync clients** and **Other clients** to identify legacy authentication attempts.
8. Under **Access Controls → Grant**, selected **Block access**.
9. Set the policy state to **Report-only** and selected **Create**.
10. Reviewed the sign-in logs to identify legacy authentication attempts and assess the potential impact of enforcing the policy.
11. After reviewing the results, enabled the policy by changing its state to **On**.

![Conditional Access](./screenshots/02.JPG)

> **Note:** Authentication attempts using the selected legacy authentication client types are blocked from accessing organisational resources when the policy is enabled.


## PHASE 2: RISK-BASED ACCESS

## Business Scenario

Adetutu Technologies wants to apply additional authentication controls when Microsoft Entra ID identifies a sign-in as potentially risky. For example, a sign-in attempt from an unusual location or an unfamiliar sign-in pattern may be identified as risky. 

## Create a Risk-Based Conditional Access Policy

I configured a risk-based Conditional Access policy in Microsoft Entra ID to require employees to complete multifactor authentication (MFA) when Microsoft Entra ID Protection identifies a sign-in attempt as having medium or high risk.

### Implementation

1. Navigated to **Entra ID → Conditional Access → Policies**.
2. Selected **New policy**.
3. Named the policy **CA003 - Require MFA for Risky Sign-ins**.
4. Configured the user assignment to include **All users**, excluding the emergency access account.
5. Configured the target resources to include **All resources**.
6. Navigated to **Conditions → Sign-in risk** and enabled the sign-in risk condition.
7. Selected **Medium** and **High** as the risk levels that would trigger the policy.
8. Under **Access Controls → Grant**, selected **Grant access** and enabled **Require multifactor authentication**.
9. Set the policy state to **Report-only** and selected **Create**.
10. Reviewed the Conditional Access results in the sign-in logs to confirm whether the policy applied to the expected sign-in conditions.
11. After reviewing the results, enabled the policy by changing its state to **On**.


![Conditional Access](./screenshots/03.JPG)

> **Note:** Sign-ins identified as having medium or high risk are subject to the configured multifactor authentication requirement, providing an additional layer of security against potentially compromised accounts.


## PHASE 3: LOCATION-BASED ACCESS

## Business Scenario

Adetutu Technologies wants to apply additional authentication requirements when employees access organisational resources from locations outside the organisation's trusted network. For this project, I configured a named location and create a Conditional Access policy that requires MFA for sign-ins outside that location.

## Step 1: Create a Named Location

I created a named location in Microsoft Entra ID to identify and designate Adetutu Technologies' trusted network using its public IP address.

### Implementation

1. Navigated to **Entra ID → Conditional Access → Named locations**.
2. Selected **IP ranges location**.
3. Entered the location name **Adetutu-Technologies-Trusted-Network**.
4. Entered the public IPv4 address or IP range of the trusted network.
5. Enabled **Mark as trusted location**.
6. Saved the named location.

![Conditional Access](./screenshots/04.JPG)

![Conditional Access](./screenshots/05.JPG)

**Note:** A trusted network location was created in Microsoft Entra ID to support location-based Conditional Access policies.

## Step 2: Create a Location-Based Conditional Access Policy

I created a location-based Conditional Access policy in Microsoft Entra ID to require employees to complete multifactor authentication (MFA) whenever they attempt to access organisational resources from outside Adetutu Technologies' trusted network.

### Implementation

1. Navigated to **Entra ID → Conditional Access → Policies**.
2. Selected **New policy**.
3. Named the policy **CA004 - Require MFA Outside Trusted Location**.
4. Configured the user assignment to include **All users**, excluding the emergency access account.
5. Configured the target resources to include **All resources**.
6. Navigated to **Conditions → Locations** and enabled the locations condition.
7. Under **Include**, selected **Any location**.
8. Under **Exclude**, selected **Selected locations**.
9. Selected the previously created named location **Adetutu-Trusted-Network**.
10. Under **Access Controls → Grant**, selected **Grant access** and enabled **Require multifactor authentication**.
11. Set the policy state to **Report-only** and saved the policy.
12. Tested the policy using a test employee account and reviewed the sign-in logs to verify whether the policy applied based on the sign-in location.
13. After reviewing the results, enabled the policy by changing its state to **On**.


![Conditional Access](./screenshots/06.JPG)

> **Note:** Employees signing in from locations outside the configured trusted network are required to complete multifactor authentication before accessing organisational resources.

# PHASE 4: DEVICE-BASED ACCESS

Adetutu Technologies wants to ensure that employees access organisational resources using devices that meet the organisation's security requirements. For example, the organisation may want to prevent access from unmanaged or non-compliant devices. I demonstrated how Conditional Access can require a device to be marked as compliant before granting access.

## Create a Device-Based Conditional Access Policy

I created a device-based Conditional Access policy in Microsoft Entra ID to ensure that employees access organisational resources using devices that meet Adetutu Technologies' security and compliance requirements.

### Implementation

1. Navigated to **Entra ID → Conditional Access → Policies**.
2. Selected **New policy**.
3. Named the policy **CA005 - Require Compliant Devices**.
4. Configured the user assignment to include the selected test employee or test group, excluding the emergency access account.
5. Configured the target resources to include **All resources**.
6. Under **Access Controls → Grant**, selected **Grant access**.
7. Enabled **Require device to be marked as compliant**.
8. Saved the configuration.
9. Set the policy state to **Report-only** and saved the policy.
10. Enabled the policy for the intended group by changing its state to **On**.

![Conditional Access](./screenshots/07.JPG)

> **Note:** Access to the selected organisational resources is restricted to devices that are enrolled in the device management environment and satisfy the configured compliance requirements.

