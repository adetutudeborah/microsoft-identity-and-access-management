# Project 09: Identity Governance with Microsoft Entra ID

## Project Overview

This project demonstrates how to implement Identity Governance in Microsoft Entra ID for a hybrid organisation. The objective is to establish a structured process for managing access throughout an employee's or external user's relationship with the organisation.

The project focuses on two key areas:

1. **Entitlement Management and Access Packages** – Allow users to request access to approved resources through a controlled approval process.
2. **Access Reviews** – Regularly review group memberships and resource access to confirm that users still require their permissions.

## Business Scenario

Adetutu Technologies has expanded its operations and now works with employees, project teams, contractors, and external business partners. As the organisation grows, users require access to different resources depending on their departments, responsibilities, and project assignments.

The IT department currently manages access through individual requests and manual group membership changes. Management has requested an Identity Governance solution that introduces controlled access requests, approval workflows, time-limited access, and recurring access reviews. The organisation wants to ensure that every user has the right access, for the right reason, and only for the required period.

# Repository Structure

```text
identity-governance/
│
├── README.md
│
├── access-packages/
│
└── access-reviews/
```