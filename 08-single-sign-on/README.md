# Project 08: Single Sign-On (SSO) in Microsoft Entra ID

## Project Overview

This project demonstrates the implementation of Single Sign-On (SSO) using Microsoft Entra ID. Single Sign-On allows users to authenticate once using their organizational credentials and access multiple applications without repeatedly entering their login credentials.

The project explores two authentication protocols supported by Microsoft Entra ID:

- **SAML 2.0:** Security Assertion Markup Language used for exchanging authentication information between an Identity Provider (IdP) and a Service Provider (SP).
- **OpenID Connect (OIDC):** An identity layer built on OAuth 2.0 that enables applications to authenticate users using ID tokens.

## Project Objectives

- Understand how Single Sign-On works in Microsoft Entra ID.
- Configure SAML-based SSO for an enterprise application.
- Configure an application registration for OpenID Connect.
- Assign users to enterprise applications.
- Test authentication using a Microsoft Entra test account.
- Inspect authentication results and validate successful sign-ins.

## Project Structure

```text
single-sign-on/
├── README.md
├── saml-sso/
│   
├── oidc-sso/
│ 
```

## Phase 1: Configure SAML Single Sign-On

### Business Scenario

Adetutu Technologies wanted employees to access an enterprise application using their existing Microsoft Entra credentials instead of maintaining separate login credentials for the application.

To achieve this, SAML-based Single Sign-On was configured using the Microsoft Entra SAML Toolkit.


## Step 1: Add the SAML Test Application

I added the Microsoft Entra SAML Toolkit application from the Microsoft Entra application gallery to the tenant to demonstrate the configuration and implementation of SAML-based Single Sign-On (SSO).

1. Signed in to the Microsoft Entra admin center at https://entra.microsoft.com.
2. Navigated to **Entra ID → Enterprise apps → All applications**.
3. Selected **New application**.
4. Searched for **Microsoft Entra SAML Toolkit** in the application gallery.
5. Selected the application and clicked **Create**.
6. Opened the newly created enterprise application.

![SSO](./screenshots/01.JPG)
![SSO](./screenshots/02.JPG)
![SSO](./screenshots/03.JPG)
![SSO](./screenshots/04.JPG)


## Step 2: Configure SAML Single Sign-On

I configured SAML-based Single Sign-On for the Microsoft Entra SAML Toolkit application to enable users to authenticate through Microsoft Entra ID.

1. Navigated to **Manage → Single sign-on** within the enterprise application.
2. Selected **SAML** as the single sign-on method.
3. Opened **Basic SAML Configuration** and selected **Edit**.
4. Configured the Identifier (Entity ID) using the value generated or specified for the SAML Toolkit.
5. Configured the Reply URL (Assertion Consumer Service URL) as `https://samltoolkit.azurewebsites.net/SAML/Consume`.
6. Configured the Sign-on URL as `https://samltoolkit.azurewebsites.net/`.
7. Saved the SAML configuration.

![SSO](./screenshots/05.JPG)
![SSO](./screenshots/06.JPG)
![SSO](./screenshots/07.JPG)
![SSO](./screenshots/08.JPG)

## Step 3: Download the SAML Signing Certificate

I downloaded the SAML signing certificate from Microsoft Entra ID to enable the SAML Toolkit application to validate authentication responses issued by the identity provider.

1. Returned to the SAML-based Single Sign-On configuration page.
2. Located the **SAML Certificates** section.
3. Selected **Download** beside **Certificate (Raw)**.
4. Saved the downloaded certificate for use during the SAML Toolkit configuration.


## Step 4: Record the Microsoft Entra SAML Configuration

I retrieved and recorded the Microsoft Entra SAML configuration details required to establish communication between Microsoft Entra ID and the SAML Toolkit application.

1. Located the **Set up Microsoft Entra SAML Toolkit** section.
2. Retrieved the **Login URL**.
3. Retrieved the **Microsoft Entra Identifier**.
4. Retrieved the **Logout URL**.
5. Recorded the configuration values for use when setting up the SAML Toolkit application.

![SSO](./screenshots/09.JPG)

## Step 5: Assign a Test User

I assigned a test user to the Microsoft Entra SAML Toolkit enterprise application to ensure that only authorised users could access the application during SSO testing.

1. Opened the enterprise application in Microsoft Entra ID.
2. Navigated to **Manage → Users and groups**.
3. Selected **Add user/group**.
4. Selected a test user from the Microsoft Entra directory.
5. Selected **Assign** to complete the assignment.

![SSO](./screenshots/10.JPG)
![SSO](./screenshots/11.JPG)

## Step 6: Configure the SAML Toolkit Application

I configured the SAML Toolkit application with the Microsoft Entra identity provider details and downloaded signing certificate to establish the required trust relationship for SAML authentication.

1. Opened https://samltoolkit.azurewebsites.net.
2. Selected **Register**.
3. Entered the email address of the assigned Microsoft Entra test user.
4. Created a password for the toolkit application and completed registration.
5. Signed in to the SAML Toolkit application.
6. Opened **SAML Configuration** and selected **Create**.
7. Entered the Microsoft Entra Login URL, Identifier, and Logout URL.
8. Uploaded the downloaded SAML signing certificate.
9. Selected **Create** to save the configuration.
10. Recorded the generated Service Provider (SP) Initiated Login URL and Assertion Consumer Service (ACS) URL.
11. Returned to the Microsoft Entra admin center.
12. Updated the Basic SAML Configuration with the generated SP Initiated Login URL and ACS URL where required.
13. Saved the updated configuration.

![SSO](./screenshots/12.JPG)
![SSO](./screenshots/13.JPG)

## Step 7: Test SAML Single Sign-On

I tested the SAML Single Sign-On configuration to verify that the assigned test user could successfully authenticate through Microsoft Entra ID and access the SAML Toolkit application.

1. Returned to the SAML Single Sign-On configuration page in Microsoft Entra ID.
2. Located the **Test single sign-on** section.
3. Selected **Test**.
4. Selected the option to sign in as the currently signed-in user or used the assigned test account.
5. Completed authentication using the Microsoft Entra test account.
6. Verified that the user was successfully redirected to the SAML Toolkit application.
7. Reviewed the Microsoft Entra sign-in logs to verify the authentication activity.

![SSO](./screenshots/14.JPG)
![SSO](./screenshots/15.JPG)

**Result:** The assigned test user successfully authenticated through Microsoft Entra ID and accessed the SAML Toolkit application using SAML-based Single Sign-On (SSO).


## Phase 2: Configure OpenID Connect Single Sign-On

### Business Scenario

Adetutu Technologies also wanted to demonstrate modern application authentication using OpenID Connect. An application registration was created in Microsoft Entra ID, and an OIDC sign-in configuration was established. The `jwt.ms` website was used to inspect the ID token returned during the demonstration.

## Step 1: Register an Application

I registered a new application in Microsoft Entra ID to demonstrate OpenID Connect (OIDC) authentication and token issuance.

1. Signed in to the Microsoft Entra admin center at https://entra.microsoft.com.
2. Navigated to **Entra ID → App registrations → All applications**.
3. Selected **New registration**.
4. Entered the application name **Adetutu Technologies OIDC Test Application**.
5. Selected **Accounts in this organizational directory only (Single tenant)** under Supported account types.
6. Selected **Register** to complete the application registration.

![SSO](./screenshots/16.JPG)
![SSO](./screenshots/17.JPG)
![SSO](./screenshots/18.JPG)

## Step 2: Record Application Details

I retrieved and recorded the application registration details required to configure and test the OIDC authentication flow.

1. Opened the application's **Overview** page.
2. Retrieved the **Application (client) ID**.
3. Retrieved the **Directory (tenant) ID**.
4. Recorded both values for use during the OIDC configuration and testing process.

![SSO](./screenshots/18b.JPG)

## Step 3: Configure the Redirect URI

I configured the application's redirect URI to allow Microsoft Entra ID to redirect users to the JWT.ms website after successful authentication.

1. Navigated to **Manage → Authentication**.
2. Selected **Add a platform**.
3. Selected **Single-page application**.
4. Added `https://jwt.ms` as the Redirect URI.
5. Selected **Configure**.
6. Verified that the redirect URI appeared under the application's authentication settings.

![SSO](./screenshots/19.JPG)
![SSO](./screenshots/20.JPG)

## Step 4: Enable ID Token Issuance for the Demonstration

I enabled ID token issuance in the application's authentication settings to support the simplified OIDC token inspection demonstration.

1. Opened the application's **Authentication** settings.
2. Located the **Implicit grant and hybrid flows** section.
3. Enabled **ID tokens (used for implicit and hybrid flows)**.
4. Saved the configuration.

![SSO](./screenshots/21.JPG)

**Note:** Implicit flow was enabled only for this simplified demonstration. Authorization code flow with PKCE is recommended for production applications.

## Step 5: Configure User Access

I configured user access to the registered application to ensure that only authorised users could access the application during the OIDC authentication test.

1. Navigated to **Entra ID → Enterprise apps → All applications**.
2. Located and opened the enterprise application associated with the app registration.
3. Navigated to **Manage → Properties**.
4. Set **Assignment required?** to Yes where access restriction was required.
5. Saved the changes.
6. Navigated to **Manage → Users and groups**.
7. Selected **Add user/group**.
8. Selected the test user from the Microsoft Entra directory.
9. Selected **Assign** to complete the assignment.

![SSO](./screenshots/22.JPG)
![SSO](./screenshots/23.JPG)
![SSO](./screenshots/24.JPG)

## Step 6: Test the OIDC Sign-In Flow

I tested the OIDC authentication flow using the Microsoft Entra authorisation endpoint and JWT.ms to verify that the registered application could authenticate a test user and issue an ID token.

1. Prepared the Microsoft Entra authorisation URL using the actual Directory (tenant) ID and Application (client) ID.
2. Configured the authorisation request with the required parameters, including `response_type=id_token`, the registered redirect URI, the `openid profile` scopes, and a nonce.
3. Opened the completed authorisation URL in a web browser.
4. Signed in using the assigned Microsoft Entra test account.
5. Completed any additional authentication prompts presented by Microsoft Entra ID.
6. Verified that the browser redirected to `https://jwt.ms`.
7. Reviewed the decoded ID token displayed on the JWT.ms website.

![SSO](./screenshots/25.JPG)

![SSO](./screenshots/26.JPG)

> **Note:** After completing authentication, Microsoft Entra ID successfully redirected the browser to `https://jwt.ms` with an ID token in the URL. However, the website returned an **HTTP 403 – This web app is stopped** error, preventing the token from being displayed and decoded on the page. The ID token was present in the browser URL, indicating that Microsoft Entra ID returned an authentication response. Therefore, the issue was with the destination website (`jwt.ms`), not necessarily the OIDC authentication process. The returned ID token should be decoded and its claims inspected using an alternative method if further verification is required.




