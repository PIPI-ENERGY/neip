NEIP – Data Management and Admin Workflow

Project: Nigeria Energy Intelligence Platform (NEIP)
Repository: PIPI-ENERGY/neip
Role: Admin/Data Management Developer
Document: "docs/DATA_WORKFLOW.md"
Version: 1.0
Date: 1 January 2027

1. Purpose

This document describes how administrators and authorised staff will upload, validate, review, publish and manage datasets on the Nigeria Energy Intelligence Platform (NEIP).

The objective is to maintain data accuracy, security, accountability and reliability before information becomes publicly accessible.

2. Responsibilities

The Admin/Data Management Developer is responsible for:

- Admin portal functionality.
- Dataset upload interfaces.
- Automated dataset validation.
- Dataset review and approval workflow coordination.
- User roles and permissions.
- Dataset publication and revocation controls.
- Administrative activity tracking and audit logs.
- Clear feedback when uploads or administrative actions fail.

3. Proposed Data Management Workflow

Step 1: Administrator Authentication

Authorised users log in through the NEIP administrative portal.

The system verifies their credentials and permissions before granting access.

Requirements:

- Only authenticated users can access protected administrative functions.
- User permissions determine which actions are available.
- Unauthorised users must not be able to upload, publish, revoke or manage accounts.
- Login and logout activities should be recorded where supported by the audit system.

Step 2: Dataset Upload

An authorised editor or administrator selects a dataset file for upload.

Supported formats:

- CSV (".csv")
- Excel (".xlsx")

The upload interface should collect the dataset file and provide relevant information about its contents.

Upload requirements:

- Maximum file size: 5 MB.
- Unsupported file formats must be rejected.
- Empty or unreadable files must be rejected.
- Users should receive clear upload success or failure messages.
- The original file should be identifiable through its file hash.

Step 3: Automated Dataset Validation

After upload, the system checks the dataset before it can proceed.

Validation should cover:

1. Required columns and field names.
2. Missing or empty values.
3. Valid numerical ranges.
4. State names and state codes.
5. Duplicate records.
6. Geographic coordinates where applicable.
7. Data format and consistency.
8. Other dataset-specific requirements.

The system should classify validation results as:

- Errors: Issues that prevent the dataset from proceeding.
- Warnings: Issues that require attention but may not prevent staging.

If validation fails, the system displays the identified issues and allows the user to correct the file and upload it again.

Step 4: Dataset Staging

A dataset that passes validation is placed in temporary staging storage.

The existing architecture uses the "upload_staging" table to hold validated upload data in JSONB format.

Requirements:

- Staged datasets must not automatically become publicly available.
- The system should retain validation results for review.
- Staging records should expire after the configured one-hour period.
- Users should be able to identify the staged dataset awaiting confirmation.
- The dataset should be revalidated before final publication.

Step 5: Dataset Review

Before publication, an authorised administrator reviews the staged dataset and its metadata.

The review should cover:

- Dataset name and description.
- Source of the data.
- Collection date.
- Methodology used.
- Geographic level.
- Confidence level.
- Validation results.
- Data completeness and consistency.
- Whether the dataset is appropriate for public publication.

The reviewer should confirm that the dataset is correctly described and that its source and methodology are documented.

If corrections are required, the dataset should not be published until the issues are resolved.

Step 6: Approval and Publication

After the review and confirmation process, an authorised user can confirm the staged upload for publication.

The existing API supports committing a staged upload through:

"POST /api/admin/uploads/{id}/commit"

The commit process should:

1. Confirm that the staged upload exists and has not expired.
2. Revalidate the staged data.
3. Check for duplicate file hashes.
4. Verify the required metadata.
5. Save the dataset and its observations within a database transaction.
6. Record the publication activity in the audit log.
7. Make the successfully published dataset available through the public data endpoints.

If the commit fails, the system should return an appropriate error without partially publishing the dataset.

Important workflow distinction: The current repository documentation describes staging followed by authorised administrator confirmation and publication. It does not yet define a separate reviewer role or a mandatory two-person approval mechanism. A formal submitter-reviewer-approver workflow should therefore be treated as a proposed enhancement pending agreement with the Technical Lead and Backend Developer.

Step 7: Dataset Management

Administrators should be able to view and manage uploaded datasets through the admin portal.

The management interface should provide:

- Dataset name.
- Source.
- Upload date.
- Collection date.
- Current publication status.
- User responsible for the upload.
- Validation or review information where available.

The existing API provides:

"GET /api/admin/datasets"

This endpoint retrieves dataset records and upload history.

Step 8: Dataset Revocation and Restoration

An authorised user should be able to remove a published dataset from public access when it is found to be inaccurate, outdated or otherwise unsuitable.

The existing API supports:

"PATCH /api/admin/datasets/{id}"

Supported actions:

- "revoke" – removes the dataset from active public use.
- "restore" – restores a previously revoked dataset, subject to authorisation.

Every revocation or restoration should be recorded in the audit log with the responsible user and action details.

Step 9: User and Permission Management

The administrative system should restrict actions according to user roles.

The current repository defines two roles:

Role| Permissions
Editor| Upload, publish, revoke and restore datasets.
Admin| All editor permissions, plus administrative user management.

The existing API provides:

- "GET /api/admin/users" – retrieve administrative users.
- "POST /api/admin/users" – create an administrative user.
- "PATCH /api/admin/users" – update user information or permissions.

User management must be restricted to administrators.

The system should prevent unauthorised changes to roles and permissions.

Step 10: Audit Trail and Accountability

Administrative activities should be recorded to provide a history of important data management operations.

Activities to track include:

- Successful and failed administrative actions where supported.
- Dataset uploads.
- Validation results.
- Dataset publication.
- Dataset revocation.
- Dataset restoration.
- User creation and permission changes.

Audit records should identify the responsible user, action, affected dataset or account, and timestamp.

Audit records should be protected from unauthorised modification or deletion.

4. Dataset Lifecycle

The proposed dataset lifecycle is:

Upload → Validation → Staging → Review → Confirmation → Publication → Management → Revocation or Restoration

A dataset must pass validation and the required confirmation process before becoming publicly available.

5. Security Requirements

The admin and data management system should:

- Require authentication for protected administrative endpoints.
- Enforce role-based access control.
- Protect session cookies and authentication credentials.
- Validate uploaded files on the server.
- Prevent unauthorised dataset publication.
- Prevent unauthorised user and permission changes.
- Never expose passwords, secret keys or environment variables.
- Keep ".env" and ".env.local" files out of version control.
- Maintain an audit trail for administrative operations.

6. Error Handling and User Feedback

The admin portal should provide clear messages for common situations, including:

- Invalid login credentials.
- Unsupported file format.
- File exceeding the size limit.
- Missing required columns.
- Invalid data values.
- Duplicate dataset uploads.
- Expired staging records.
- Insufficient permissions.
- Failed publication.
- Dataset not found.

The interface should explain what went wrong and, where possible, what action the user should take next.

7. Testing Requirements

The implementation should be tested to confirm that:

1. Authorised users can log in successfully.
2. Unauthorised users cannot access protected admin functions.
3. Valid CSV and XLSX files can be uploaded.
4. Invalid datasets are rejected with useful validation messages.
5. Valid uploads are staged successfully.
6. Staged uploads can be reviewed and confirmed.
7. Published datasets appear through the appropriate public endpoints.
8. Duplicate uploads are handled correctly.
9. Revoked datasets are no longer available as active public data.
10. Restored datasets return to the appropriate active state.
11. Only administrators can manage user accounts.
12. Administrative actions are recorded in the audit log.

Required project checks should include:

- "npm run lint"
- "npm test"
- "npm run build"

Database tests must use a disposable test database, not a shared development or production database.

8. Implementation Priorities

The work will be approached in the following order:

Phase 1 – Admin Portal

- Review the existing admin pages.
- Confirm login and session handling.
- Review the existing role-based permissions.
- Identify missing administrative interfaces.

Phase 2 – Dataset Upload and Validation

- Review the existing upload endpoint.
- Implement or improve the upload interface.
- Display validation errors and warnings.
- Provide clear upload feedback.

Phase 3 – Review and Publication

- Display staged datasets.
- Present dataset metadata and validation results.
- Implement the confirmation and publication interface.
- Handle publication errors and duplicate uploads.

Phase 4 – Dataset and User Management

- Display dataset history.
- Implement revocation and restoration controls.
- Review user management and permissions.

Phase 5 – Audit and Testing

- Verify audit records.
- Test permissions and administrative actions.
- Test the complete dataset lifecycle.
- Document outstanding issues.

9. Outstanding Technical Decisions

The following points require discussion with the Technical Lead and Backend Developer:

1. Should NEIP introduce a separate reviewer or approver role?
2. Should publication require approval from a second person, or is authorised administrator confirmation sufficient?
3. Should rejected datasets retain a permanent review history?
4. Which audit events should be mandatory?
5. Should administrators be able to edit dataset metadata after publication, and should those changes require review?

These decisions should be agreed upon before introducing changes to the existing database structure or API.

10. Definition of Done

The Admin/Data Management work will be considered complete when:

- The admin portal is accessible to authorised users.
- Role-based permissions are enforced.
- Dataset uploads work for supported formats.
- Validation errors and warnings are clearly displayed.
- Valid datasets are staged and can be reviewed.
- Publication follows the agreed workflow.
- Dataset history and management controls work.
- Revocation and restoration work correctly.
- Administrative actions are auditable.
- Relevant tests pass.
- The implementation is documented and submitted through a pull request into "develop".

11. Development and Collaboration Rules

All implementation work must follow the NEIP team contribution guidelines:

- Start by reviewing "docs/LOCAL_SETUP.md".
- Create a feature branch from "develop".
- Use the branch naming convention "feature/<role>-<topic>".
- Do not commit directly to "main" or "develop".
- Open a pull request into "develop".
- Obtain at least one teammate approval.
- Do not approve your own pull request.
- Ensure required checks pass before merging.
- Do not commit credentials, passwords or environment files.
- Keep synthetic data clearly labelled as demo data, not official statistics.
- Obtain the required technical review for sensitive changes involving authentication, database scripts, configuration or CI workflows.

Proposed branch: "feature/admin-publish-workflow"

---

End of Document
