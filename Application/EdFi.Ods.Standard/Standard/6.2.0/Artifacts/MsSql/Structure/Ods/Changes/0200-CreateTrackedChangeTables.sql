-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.

IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = N'tracked_changes_edfi')
EXEC sys.sp_executesql N'CREATE SCHEMA [tracked_changes_edfi]'
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[AcademicWeek]'))
CREATE TABLE [tracked_changes_edfi].[AcademicWeek]
(
       OldSchoolId [BIGINT] NOT NULL,
       OldWeekIdentifier [NVARCHAR](80) NOT NULL,
       NewSchoolId [BIGINT] NULL,
       NewWeekIdentifier [NVARCHAR](80) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_AcademicWeek PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[AccountabilityRating]'))
CREATE TABLE [tracked_changes_edfi].[AccountabilityRating]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldRatingTitle [NVARCHAR](60) NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewRatingTitle [NVARCHAR](60) NULL,
       NewSchoolYear [SMALLINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_AccountabilityRating PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[ApplicantProfile]'))
CREATE TABLE [tracked_changes_edfi].[ApplicantProfile]
(
       OldApplicantProfileIdentifier [NVARCHAR](32) NOT NULL,
       NewApplicantProfileIdentifier [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_ApplicantProfile PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Application]'))
CREATE TABLE [tracked_changes_edfi].[Application]
(
       OldApplicantProfileIdentifier [NVARCHAR](32) NOT NULL,
       OldApplicationIdentifier [NVARCHAR](20) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       NewApplicantProfileIdentifier [NVARCHAR](32) NULL,
       NewApplicationIdentifier [NVARCHAR](20) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Application PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[ApplicationEvent]'))
CREATE TABLE [tracked_changes_edfi].[ApplicationEvent]
(
       OldApplicantProfileIdentifier [NVARCHAR](32) NOT NULL,
       OldApplicationEventTypeDescriptorId [INT] NOT NULL,
       OldApplicationEventTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldApplicationEventTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldApplicationIdentifier [NVARCHAR](20) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEventDate [DATE] NOT NULL,
       OldSequenceNumber [INT] NOT NULL,
       NewApplicantProfileIdentifier [NVARCHAR](32) NULL,
       NewApplicationEventTypeDescriptorId [INT] NULL,
       NewApplicationEventTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewApplicationEventTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewApplicationIdentifier [NVARCHAR](20) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEventDate [DATE] NULL,
       NewSequenceNumber [INT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_ApplicationEvent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Assessment]'))
CREATE TABLE [tracked_changes_edfi].[Assessment]
(
       OldAssessmentIdentifier [NVARCHAR](120) NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       NewAssessmentIdentifier [NVARCHAR](120) NULL,
       NewNamespace [NVARCHAR](255) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Assessment PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[AssessmentAdministration]'))
CREATE TABLE [tracked_changes_edfi].[AssessmentAdministration]
(
       OldAdministrationIdentifier [NVARCHAR](255) NOT NULL,
       OldAssessmentIdentifier [NVARCHAR](120) NOT NULL,
       OldAssigningEducationOrganizationId [BIGINT] NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       NewAdministrationIdentifier [NVARCHAR](255) NULL,
       NewAssessmentIdentifier [NVARCHAR](120) NULL,
       NewAssigningEducationOrganizationId [BIGINT] NULL,
       NewNamespace [NVARCHAR](255) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_AssessmentAdministration PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[AssessmentAdministrationParticipation]'))
CREATE TABLE [tracked_changes_edfi].[AssessmentAdministrationParticipation]
(
       OldAdministrationIdentifier [NVARCHAR](255) NOT NULL,
       OldAssessmentIdentifier [NVARCHAR](120) NOT NULL,
       OldAssigningEducationOrganizationId [BIGINT] NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldParticipatingEducationOrganizationId [BIGINT] NOT NULL,
       NewAdministrationIdentifier [NVARCHAR](255) NULL,
       NewAssessmentIdentifier [NVARCHAR](120) NULL,
       NewAssigningEducationOrganizationId [BIGINT] NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewParticipatingEducationOrganizationId [BIGINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_AssessmentAdministrationParticipation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[AssessmentBatteryPart]'))
CREATE TABLE [tracked_changes_edfi].[AssessmentBatteryPart]
(
       OldAssessmentBatteryPartName [NVARCHAR](65) NOT NULL,
       OldAssessmentIdentifier [NVARCHAR](120) NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       NewAssessmentBatteryPartName [NVARCHAR](65) NULL,
       NewAssessmentIdentifier [NVARCHAR](120) NULL,
       NewNamespace [NVARCHAR](255) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_AssessmentBatteryPart PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[AssessmentItem]'))
CREATE TABLE [tracked_changes_edfi].[AssessmentItem]
(
       OldAssessmentIdentifier [NVARCHAR](120) NOT NULL,
       OldIdentificationCode [NVARCHAR](120) NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       NewAssessmentIdentifier [NVARCHAR](120) NULL,
       NewIdentificationCode [NVARCHAR](120) NULL,
       NewNamespace [NVARCHAR](255) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_AssessmentItem PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[AssessmentScoreRangeLearningStandard]'))
CREATE TABLE [tracked_changes_edfi].[AssessmentScoreRangeLearningStandard]
(
       OldAssessmentIdentifier [NVARCHAR](120) NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldScoreRangeId [NVARCHAR](120) NOT NULL,
       NewAssessmentIdentifier [NVARCHAR](120) NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewScoreRangeId [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_AssessmentScoreRangeLearningStandard PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[BalanceSheetDimension]'))
CREATE TABLE [tracked_changes_edfi].[BalanceSheetDimension]
(
       OldCode [NVARCHAR](16) NOT NULL,
       OldFiscalYear [INT] NOT NULL,
       NewCode [NVARCHAR](16) NULL,
       NewFiscalYear [INT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_BalanceSheetDimension PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[BellSchedule]'))
CREATE TABLE [tracked_changes_edfi].[BellSchedule]
(
       OldBellScheduleName [NVARCHAR](60) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       NewBellScheduleName [NVARCHAR](60) NULL,
       NewSchoolId [BIGINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_BellSchedule PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Calendar]'))
CREATE TABLE [tracked_changes_edfi].[Calendar]
(
       OldCalendarCode [NVARCHAR](120) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       NewCalendarCode [NVARCHAR](120) NULL,
       NewSchoolId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Calendar PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[CalendarDate]'))
CREATE TABLE [tracked_changes_edfi].[CalendarDate]
(
       OldCalendarCode [NVARCHAR](120) NOT NULL,
       OldDate [DATE] NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       NewCalendarCode [NVARCHAR](120) NULL,
       NewDate [DATE] NULL,
       NewSchoolId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_CalendarDate PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Candidate]'))
CREATE TABLE [tracked_changes_edfi].[Candidate]
(
       OldCandidateIdentifier [NVARCHAR](32) NOT NULL,
       NewCandidateIdentifier [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Candidate PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[CandidateEducatorPreparationProgramAssociation]'))
CREATE TABLE [tracked_changes_edfi].[CandidateEducatorPreparationProgramAssociation]
(
       OldBeginDate [DATE] NOT NULL,
       OldCandidateIdentifier [NVARCHAR](32) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldProgramName [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorId [INT] NOT NULL,
       OldProgramTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewBeginDate [DATE] NULL,
       NewCandidateIdentifier [NVARCHAR](32) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewProgramName [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorId [INT] NULL,
       NewProgramTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_CandidateEducatorPreparationProgramAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[CandidateIdentificationCode]'))
CREATE TABLE [tracked_changes_edfi].[CandidateIdentificationCode]
(
       OldCandidateIdentificationSystemDescriptorId [INT] NOT NULL,
       OldCandidateIdentificationSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldCandidateIdentificationSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldCandidateIdentifier [NVARCHAR](32) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       NewCandidateIdentificationSystemDescriptorId [INT] NULL,
       NewCandidateIdentificationSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewCandidateIdentificationSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       NewCandidateIdentifier [NVARCHAR](32) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_CandidateIdentificationCode PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[CandidateRelationshipToStaffAssociation]'))
CREATE TABLE [tracked_changes_edfi].[CandidateRelationshipToStaffAssociation]
(
       OldCandidateIdentifier [NVARCHAR](32) NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewCandidateIdentifier [NVARCHAR](32) NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_CandidateRelationshipToStaffAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Certification]'))
CREATE TABLE [tracked_changes_edfi].[Certification]
(
       OldCertificationIdentifier [NVARCHAR](120) NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       NewCertificationIdentifier [NVARCHAR](120) NULL,
       NewNamespace [NVARCHAR](255) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Certification PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[CertificationExam]'))
CREATE TABLE [tracked_changes_edfi].[CertificationExam]
(
       OldCertificationExamIdentifier [NVARCHAR](120) NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       NewCertificationExamIdentifier [NVARCHAR](120) NULL,
       NewNamespace [NVARCHAR](255) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_CertificationExam PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[CertificationExamResult]'))
CREATE TABLE [tracked_changes_edfi].[CertificationExamResult]
(
       OldCertificationExamDate [DATE] NOT NULL,
       OldCertificationExamIdentifier [NVARCHAR](120) NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldPersonId [NVARCHAR](32) NOT NULL,
       OldSourceSystemDescriptorId [INT] NOT NULL,
       OldSourceSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldSourceSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewCertificationExamDate [DATE] NULL,
       NewCertificationExamIdentifier [NVARCHAR](120) NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewPersonId [NVARCHAR](32) NULL,
       NewSourceSystemDescriptorId [INT] NULL,
       NewSourceSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewSourceSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_CertificationExamResult PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[ChartOfAccount]'))
CREATE TABLE [tracked_changes_edfi].[ChartOfAccount]
(
       OldAccountIdentifier [NVARCHAR](50) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldFiscalYear [INT] NOT NULL,
       NewAccountIdentifier [NVARCHAR](50) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewFiscalYear [INT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_ChartOfAccount PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[ClassPeriod]'))
CREATE TABLE [tracked_changes_edfi].[ClassPeriod]
(
       OldClassPeriodName [NVARCHAR](60) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       NewClassPeriodName [NVARCHAR](60) NULL,
       NewSchoolId [BIGINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_ClassPeriod PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Cohort]'))
CREATE TABLE [tracked_changes_edfi].[Cohort]
(
       OldCohortIdentifier [NVARCHAR](36) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       NewCohortIdentifier [NVARCHAR](36) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Cohort PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[CommunityProviderLicense]'))
CREATE TABLE [tracked_changes_edfi].[CommunityProviderLicense]
(
       OldCommunityProviderId [BIGINT] NOT NULL,
       OldLicenseIdentifier [NVARCHAR](36) NOT NULL,
       OldLicensingOrganization [NVARCHAR](75) NOT NULL,
       NewCommunityProviderId [BIGINT] NULL,
       NewLicenseIdentifier [NVARCHAR](36) NULL,
       NewLicensingOrganization [NVARCHAR](75) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_CommunityProviderLicense PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[CompetencyObjective]'))
CREATE TABLE [tracked_changes_edfi].[CompetencyObjective]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldObjective [NVARCHAR](60) NOT NULL,
       OldObjectiveGradeLevelDescriptorId [INT] NOT NULL,
       OldObjectiveGradeLevelDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldObjectiveGradeLevelDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewObjective [NVARCHAR](60) NULL,
       NewObjectiveGradeLevelDescriptorId [INT] NULL,
       NewObjectiveGradeLevelDescriptorNamespace [NVARCHAR](255) NULL,
       NewObjectiveGradeLevelDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_CompetencyObjective PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Contact]'))
CREATE TABLE [tracked_changes_edfi].[Contact]
(
       OldContactUSI [INT] NOT NULL,
       OldContactUniqueId [NVARCHAR](32) NOT NULL,
       NewContactUSI [INT] NULL,
       NewContactUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Contact PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[ContactIdentificationCode]'))
CREATE TABLE [tracked_changes_edfi].[ContactIdentificationCode]
(
       OldContactIdentificationSystemDescriptorId [INT] NOT NULL,
       OldContactIdentificationSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldContactIdentificationSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldContactUSI [INT] NOT NULL,
       OldContactUniqueId [NVARCHAR](32) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       NewContactIdentificationSystemDescriptorId [INT] NULL,
       NewContactIdentificationSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewContactIdentificationSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       NewContactUSI [INT] NULL,
       NewContactUniqueId [NVARCHAR](32) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_ContactIdentificationCode PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Course]'))
CREATE TABLE [tracked_changes_edfi].[Course]
(
       OldCourseCode [NVARCHAR](120) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       NewCourseCode [NVARCHAR](120) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Course PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[CourseOffering]'))
CREATE TABLE [tracked_changes_edfi].[CourseOffering]
(
       OldLocalCourseCode [NVARCHAR](60) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSessionName [NVARCHAR](120) NOT NULL,
       NewLocalCourseCode [NVARCHAR](60) NULL,
       NewSchoolId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSessionName [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_CourseOffering PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[CourseTranscript]'))
CREATE TABLE [tracked_changes_edfi].[CourseTranscript]
(
       OldCourseAttemptResultDescriptorId [INT] NOT NULL,
       OldCourseAttemptResultDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldCourseAttemptResultDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldCourseCode [NVARCHAR](120) NOT NULL,
       OldCourseEducationOrganizationId [BIGINT] NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       OldTermDescriptorId [INT] NOT NULL,
       OldTermDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldTermDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewCourseAttemptResultDescriptorId [INT] NULL,
       NewCourseAttemptResultDescriptorNamespace [NVARCHAR](255) NULL,
       NewCourseAttemptResultDescriptorCodeValue [NVARCHAR](50) NULL,
       NewCourseCode [NVARCHAR](120) NULL,
       NewCourseEducationOrganizationId [BIGINT] NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       NewTermDescriptorId [INT] NULL,
       NewTermDescriptorNamespace [NVARCHAR](255) NULL,
       NewTermDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_CourseTranscript PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Credential]'))
CREATE TABLE [tracked_changes_edfi].[Credential]
(
       OldCredentialIdentifier [NVARCHAR](120) NOT NULL,
       OldStateOfIssueStateAbbreviationDescriptorId [INT] NOT NULL,
       OldStateOfIssueStateAbbreviationDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldStateOfIssueStateAbbreviationDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewCredentialIdentifier [NVARCHAR](120) NULL,
       NewStateOfIssueStateAbbreviationDescriptorId [INT] NULL,
       NewStateOfIssueStateAbbreviationDescriptorNamespace [NVARCHAR](255) NULL,
       NewStateOfIssueStateAbbreviationDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Credential PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[CredentialEvent]'))
CREATE TABLE [tracked_changes_edfi].[CredentialEvent]
(
       OldCredentialEventDate [DATE] NOT NULL,
       OldCredentialEventTypeDescriptorId [INT] NOT NULL,
       OldCredentialEventTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldCredentialEventTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldCredentialIdentifier [NVARCHAR](120) NOT NULL,
       OldStateOfIssueStateAbbreviationDescriptorId [INT] NOT NULL,
       OldStateOfIssueStateAbbreviationDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldStateOfIssueStateAbbreviationDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewCredentialEventDate [DATE] NULL,
       NewCredentialEventTypeDescriptorId [INT] NULL,
       NewCredentialEventTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewCredentialEventTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewCredentialIdentifier [NVARCHAR](120) NULL,
       NewStateOfIssueStateAbbreviationDescriptorId [INT] NULL,
       NewStateOfIssueStateAbbreviationDescriptorNamespace [NVARCHAR](255) NULL,
       NewStateOfIssueStateAbbreviationDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_CredentialEvent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[CrisisEvent]'))
CREATE TABLE [tracked_changes_edfi].[CrisisEvent]
(
       OldCrisisEventName [NVARCHAR](100) NOT NULL,
       NewCrisisEventName [NVARCHAR](100) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_CrisisEvent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Descriptor]'))
CREATE TABLE [tracked_changes_edfi].[Descriptor]
(
       OldDescriptorId [INT] NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldCodeValue [NVARCHAR](50) NOT NULL,
       NewDescriptorId [INT] NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Descriptor PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[DescriptorMapping]'))
CREATE TABLE [tracked_changes_edfi].[DescriptorMapping]
(
       OldMappedNamespace [NVARCHAR](255) NOT NULL,
       OldMappedValue [NVARCHAR](50) NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldValue [NVARCHAR](50) NOT NULL,
       NewMappedNamespace [NVARCHAR](255) NULL,
       NewMappedValue [NVARCHAR](50) NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_DescriptorMapping PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[DisciplineAction]'))
CREATE TABLE [tracked_changes_edfi].[DisciplineAction]
(
       OldDisciplineActionIdentifier [NVARCHAR](36) NOT NULL,
       OldDisciplineDate [DATE] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       OldResponsibilitySchoolId [BIGINT] NOT NULL,
       NewDisciplineActionIdentifier [NVARCHAR](36) NULL,
       NewDisciplineDate [DATE] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_DisciplineAction PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[DisciplineIncident]'))
CREATE TABLE [tracked_changes_edfi].[DisciplineIncident]
(
       OldIncidentIdentifier [NVARCHAR](36) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       NewIncidentIdentifier [NVARCHAR](36) NULL,
       NewSchoolId [BIGINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_DisciplineIncident PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[EducationContent]'))
CREATE TABLE [tracked_changes_edfi].[EducationContent]
(
       OldContentIdentifier [NVARCHAR](225) NOT NULL,
       NewContentIdentifier [NVARCHAR](225) NULL,
       Id uniqueidentifier NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_EducationContent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[EducationOrganization]'))
CREATE TABLE [tracked_changes_edfi].[EducationOrganization]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_EducationOrganization PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[EducationOrganizationIdentificationCode]'))
CREATE TABLE [tracked_changes_edfi].[EducationOrganizationIdentificationCode]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEducationOrganizationIdentificationSystemDescriptorId [INT] NOT NULL,
       OldEducationOrganizationIdentificationSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldEducationOrganizationIdentificationSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEducationOrganizationIdentificationSystemDescriptorId [INT] NULL,
       NewEducationOrganizationIdentificationSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewEducationOrganizationIdentificationSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_EducationOrganizationIdentificationCode PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[EducationOrganizationInterventionPrescriptionAssociation]'))
CREATE TABLE [tracked_changes_edfi].[EducationOrganizationInterventionPrescriptionAssociation]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldInterventionPrescriptionEducationOrganizationId [BIGINT] NOT NULL,
       OldInterventionPrescriptionIdentificationCode [NVARCHAR](120) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewInterventionPrescriptionEducationOrganizationId [BIGINT] NULL,
       NewInterventionPrescriptionIdentificationCode [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_EducationOrganizationInterventionPrescriptionAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[EducationOrganizationNetworkAssociation]'))
CREATE TABLE [tracked_changes_edfi].[EducationOrganizationNetworkAssociation]
(
       OldEducationOrganizationNetworkId [BIGINT] NOT NULL,
       OldMemberEducationOrganizationId [BIGINT] NOT NULL,
       NewEducationOrganizationNetworkId [BIGINT] NULL,
       NewMemberEducationOrganizationId [BIGINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_EducationOrganizationNetworkAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[EducationOrganizationPeerAssociation]'))
CREATE TABLE [tracked_changes_edfi].[EducationOrganizationPeerAssociation]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldPeerEducationOrganizationId [BIGINT] NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewPeerEducationOrganizationId [BIGINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_EducationOrganizationPeerAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[EducatorPreparationProgram]'))
CREATE TABLE [tracked_changes_edfi].[EducatorPreparationProgram]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldProgramName [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorId [INT] NOT NULL,
       OldProgramTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewProgramName [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorId [INT] NULL,
       NewProgramTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_EducatorPreparationProgram PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Evaluation]'))
CREATE TABLE [tracked_changes_edfi].[Evaluation]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorId [INT] NOT NULL,
       OldPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldTermDescriptorId [INT] NOT NULL,
       OldTermDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldTermDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEvaluationPeriodDescriptorId [INT] NULL,
       NewEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTypeDescriptorId [INT] NULL,
       NewPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewTermDescriptorId [INT] NULL,
       NewTermDescriptorNamespace [NVARCHAR](255) NULL,
       NewTermDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Evaluation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[EvaluationElement]'))
CREATE TABLE [tracked_changes_edfi].[EvaluationElement]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEvaluationElementTitle [NVARCHAR](255) NOT NULL,
       OldEvaluationObjectiveTitle [NVARCHAR](50) NOT NULL,
       OldEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorId [INT] NOT NULL,
       OldPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldTermDescriptorId [INT] NOT NULL,
       OldTermDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldTermDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEvaluationElementTitle [NVARCHAR](255) NULL,
       NewEvaluationObjectiveTitle [NVARCHAR](50) NULL,
       NewEvaluationPeriodDescriptorId [INT] NULL,
       NewEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTypeDescriptorId [INT] NULL,
       NewPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewTermDescriptorId [INT] NULL,
       NewTermDescriptorNamespace [NVARCHAR](255) NULL,
       NewTermDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_EvaluationElement PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[EvaluationElementRating]'))
CREATE TABLE [tracked_changes_edfi].[EvaluationElementRating]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEvaluationDate [DATETIME2](7) NOT NULL,
       OldEvaluationElementTitle [NVARCHAR](255) NOT NULL,
       OldEvaluationObjectiveTitle [NVARCHAR](50) NOT NULL,
       OldEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorId [INT] NOT NULL,
       OldPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldPersonId [NVARCHAR](32) NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSourceSystemDescriptorId [INT] NOT NULL,
       OldSourceSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldSourceSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldTermDescriptorId [INT] NOT NULL,
       OldTermDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldTermDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEvaluationDate [DATETIME2](7) NULL,
       NewEvaluationElementTitle [NVARCHAR](255) NULL,
       NewEvaluationObjectiveTitle [NVARCHAR](50) NULL,
       NewEvaluationPeriodDescriptorId [INT] NULL,
       NewEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTypeDescriptorId [INT] NULL,
       NewPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewPersonId [NVARCHAR](32) NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSourceSystemDescriptorId [INT] NULL,
       NewSourceSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewSourceSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       NewTermDescriptorId [INT] NULL,
       NewTermDescriptorNamespace [NVARCHAR](255) NULL,
       NewTermDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_EvaluationElementRating PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[EvaluationObjective]'))
CREATE TABLE [tracked_changes_edfi].[EvaluationObjective]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEvaluationObjectiveTitle [NVARCHAR](50) NOT NULL,
       OldEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorId [INT] NOT NULL,
       OldPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldTermDescriptorId [INT] NOT NULL,
       OldTermDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldTermDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEvaluationObjectiveTitle [NVARCHAR](50) NULL,
       NewEvaluationPeriodDescriptorId [INT] NULL,
       NewEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTypeDescriptorId [INT] NULL,
       NewPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewTermDescriptorId [INT] NULL,
       NewTermDescriptorNamespace [NVARCHAR](255) NULL,
       NewTermDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_EvaluationObjective PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[EvaluationObjectiveRating]'))
CREATE TABLE [tracked_changes_edfi].[EvaluationObjectiveRating]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEvaluationDate [DATETIME2](7) NOT NULL,
       OldEvaluationObjectiveTitle [NVARCHAR](50) NOT NULL,
       OldEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorId [INT] NOT NULL,
       OldPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldPersonId [NVARCHAR](32) NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSourceSystemDescriptorId [INT] NOT NULL,
       OldSourceSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldSourceSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldTermDescriptorId [INT] NOT NULL,
       OldTermDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldTermDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEvaluationDate [DATETIME2](7) NULL,
       NewEvaluationObjectiveTitle [NVARCHAR](50) NULL,
       NewEvaluationPeriodDescriptorId [INT] NULL,
       NewEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTypeDescriptorId [INT] NULL,
       NewPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewPersonId [NVARCHAR](32) NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSourceSystemDescriptorId [INT] NULL,
       NewSourceSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewSourceSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       NewTermDescriptorId [INT] NULL,
       NewTermDescriptorNamespace [NVARCHAR](255) NULL,
       NewTermDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_EvaluationObjectiveRating PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[EvaluationRating]'))
CREATE TABLE [tracked_changes_edfi].[EvaluationRating]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEvaluationDate [DATETIME2](7) NOT NULL,
       OldEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorId [INT] NOT NULL,
       OldPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldPersonId [NVARCHAR](32) NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSourceSystemDescriptorId [INT] NOT NULL,
       OldSourceSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldSourceSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldTermDescriptorId [INT] NOT NULL,
       OldTermDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldTermDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEvaluationDate [DATETIME2](7) NULL,
       NewEvaluationPeriodDescriptorId [INT] NULL,
       NewEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTypeDescriptorId [INT] NULL,
       NewPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewPersonId [NVARCHAR](32) NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSourceSystemDescriptorId [INT] NULL,
       NewSourceSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewSourceSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       NewTermDescriptorId [INT] NULL,
       NewTermDescriptorNamespace [NVARCHAR](255) NULL,
       NewTermDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_EvaluationRating PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[EvaluationRubricDimension]'))
CREATE TABLE [tracked_changes_edfi].[EvaluationRubricDimension]
(
       OldEvaluationRubricRating [INT] NOT NULL,
       OldProgramEducationOrganizationId [BIGINT] NOT NULL,
       OldProgramEvaluationElementTitle [NVARCHAR](50) NOT NULL,
       OldProgramEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldProgramEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldProgramEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldProgramEvaluationTypeDescriptorId [INT] NOT NULL,
       OldProgramEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldProgramName [NVARCHAR](60) NOT NULL,
       OldProgramTypeDescriptorId [INT] NOT NULL,
       OldProgramTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEvaluationRubricRating [INT] NULL,
       NewProgramEducationOrganizationId [BIGINT] NULL,
       NewProgramEvaluationElementTitle [NVARCHAR](50) NULL,
       NewProgramEvaluationPeriodDescriptorId [INT] NULL,
       NewProgramEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewProgramEvaluationTitle [NVARCHAR](50) NULL,
       NewProgramEvaluationTypeDescriptorId [INT] NULL,
       NewProgramEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewProgramName [NVARCHAR](60) NULL,
       NewProgramTypeDescriptorId [INT] NULL,
       NewProgramTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_EvaluationRubricDimension PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[FeederSchoolAssociation]'))
CREATE TABLE [tracked_changes_edfi].[FeederSchoolAssociation]
(
       OldBeginDate [DATE] NOT NULL,
       OldFeederSchoolId [BIGINT] NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       NewBeginDate [DATE] NULL,
       NewFeederSchoolId [BIGINT] NULL,
       NewSchoolId [BIGINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_FeederSchoolAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[FieldworkExperience]'))
CREATE TABLE [tracked_changes_edfi].[FieldworkExperience]
(
       OldBeginDate [DATE] NOT NULL,
       OldFieldworkIdentifier [NVARCHAR](64) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewBeginDate [DATE] NULL,
       NewFieldworkIdentifier [NVARCHAR](64) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_FieldworkExperience PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[FieldworkExperienceSectionAssociation]'))
CREATE TABLE [tracked_changes_edfi].[FieldworkExperienceSectionAssociation]
(
       OldBeginDate [DATE] NOT NULL,
       OldFieldworkIdentifier [NVARCHAR](64) NOT NULL,
       OldLocalCourseCode [NVARCHAR](60) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSectionIdentifier [NVARCHAR](255) NOT NULL,
       OldSessionName [NVARCHAR](120) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewBeginDate [DATE] NULL,
       NewFieldworkIdentifier [NVARCHAR](64) NULL,
       NewLocalCourseCode [NVARCHAR](60) NULL,
       NewSchoolId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSectionIdentifier [NVARCHAR](255) NULL,
       NewSessionName [NVARCHAR](120) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_FieldworkExperienceSectionAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[FinancialAid]'))
CREATE TABLE [tracked_changes_edfi].[FinancialAid]
(
       OldAidTypeDescriptorId [INT] NOT NULL,
       OldAidTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldAidTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldBeginDate [DATE] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewAidTypeDescriptorId [INT] NULL,
       NewAidTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewAidTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewBeginDate [DATE] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_FinancialAid PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[FunctionDimension]'))
CREATE TABLE [tracked_changes_edfi].[FunctionDimension]
(
       OldCode [NVARCHAR](16) NOT NULL,
       OldFiscalYear [INT] NOT NULL,
       NewCode [NVARCHAR](16) NULL,
       NewFiscalYear [INT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_FunctionDimension PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[FundDimension]'))
CREATE TABLE [tracked_changes_edfi].[FundDimension]
(
       OldCode [NVARCHAR](16) NOT NULL,
       OldFiscalYear [INT] NOT NULL,
       NewCode [NVARCHAR](16) NULL,
       NewFiscalYear [INT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_FundDimension PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[GeneralStudentProgramAssociation]'))
CREATE TABLE [tracked_changes_edfi].[GeneralStudentProgramAssociation]
(
       OldBeginDate [DATE] NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldProgramEducationOrganizationId [BIGINT] NOT NULL,
       OldProgramName [NVARCHAR](60) NOT NULL,
       OldProgramTypeDescriptorId [INT] NOT NULL,
       OldProgramTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewBeginDate [DATE] NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewProgramEducationOrganizationId [BIGINT] NULL,
       NewProgramName [NVARCHAR](60) NULL,
       NewProgramTypeDescriptorId [INT] NULL,
       NewProgramTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_GeneralStudentProgramAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Goal]'))
CREATE TABLE [tracked_changes_edfi].[Goal]
(
       OldAssignmentDate [DATE] NOT NULL,
       OldGoalTitle [NVARCHAR](255) NOT NULL,
       OldPersonId [NVARCHAR](32) NOT NULL,
       OldSourceSystemDescriptorId [INT] NOT NULL,
       OldSourceSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldSourceSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewAssignmentDate [DATE] NULL,
       NewGoalTitle [NVARCHAR](255) NULL,
       NewPersonId [NVARCHAR](32) NULL,
       NewSourceSystemDescriptorId [INT] NULL,
       NewSourceSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewSourceSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Goal PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Grade]'))
CREATE TABLE [tracked_changes_edfi].[Grade]
(
       OldBeginDate [DATE] NOT NULL,
       OldGradeTypeDescriptorId [INT] NOT NULL,
       OldGradeTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldGradeTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldGradingPeriodDescriptorId [INT] NOT NULL,
       OldGradingPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldGradingPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldGradingPeriodName [NVARCHAR](60) NOT NULL,
       OldGradingPeriodSchoolYear [SMALLINT] NOT NULL,
       OldLocalCourseCode [NVARCHAR](60) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSectionIdentifier [NVARCHAR](255) NOT NULL,
       OldSessionName [NVARCHAR](120) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewBeginDate [DATE] NULL,
       NewGradeTypeDescriptorId [INT] NULL,
       NewGradeTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewGradeTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewGradingPeriodDescriptorId [INT] NULL,
       NewGradingPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewGradingPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewGradingPeriodName [NVARCHAR](60) NULL,
       NewGradingPeriodSchoolYear [SMALLINT] NULL,
       NewLocalCourseCode [NVARCHAR](60) NULL,
       NewSchoolId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSectionIdentifier [NVARCHAR](255) NULL,
       NewSessionName [NVARCHAR](120) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Grade PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[GradebookEntry]'))
CREATE TABLE [tracked_changes_edfi].[GradebookEntry]
(
       OldGradebookEntryIdentifier [NVARCHAR](60) NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       NewGradebookEntryIdentifier [NVARCHAR](60) NULL,
       NewNamespace [NVARCHAR](255) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_GradebookEntry PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[GradingPeriod]'))
CREATE TABLE [tracked_changes_edfi].[GradingPeriod]
(
       OldGradingPeriodDescriptorId [INT] NOT NULL,
       OldGradingPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldGradingPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldGradingPeriodName [NVARCHAR](60) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       NewGradingPeriodDescriptorId [INT] NULL,
       NewGradingPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewGradingPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewGradingPeriodName [NVARCHAR](60) NULL,
       NewSchoolId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_GradingPeriod PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[GraduationPlan]'))
CREATE TABLE [tracked_changes_edfi].[GraduationPlan]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldGraduationPlanTypeDescriptorId [INT] NOT NULL,
       OldGraduationPlanTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldGraduationPlanTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldGraduationSchoolYear [SMALLINT] NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewGraduationPlanTypeDescriptorId [INT] NULL,
       NewGraduationPlanTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewGraduationPlanTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewGraduationSchoolYear [SMALLINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_GraduationPlan PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[IDEAEvent]'))
CREATE TABLE [tracked_changes_edfi].[IDEAEvent]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldIDEAEventIdentifier [NVARCHAR](120) NOT NULL,
       OldIDEAEventTypeDescriptorId [INT] NOT NULL,
       OldIDEAEventTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldIDEAEventTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewIDEAEventIdentifier [NVARCHAR](120) NULL,
       NewIDEAEventTypeDescriptorId [INT] NULL,
       NewIDEAEventTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewIDEAEventTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_IDEAEvent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Intervention]'))
CREATE TABLE [tracked_changes_edfi].[Intervention]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldInterventionIdentificationCode [NVARCHAR](120) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewInterventionIdentificationCode [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Intervention PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[InterventionPrescription]'))
CREATE TABLE [tracked_changes_edfi].[InterventionPrescription]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldInterventionPrescriptionIdentificationCode [NVARCHAR](120) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewInterventionPrescriptionIdentificationCode [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_InterventionPrescription PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[InterventionStudy]'))
CREATE TABLE [tracked_changes_edfi].[InterventionStudy]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldInterventionStudyIdentificationCode [NVARCHAR](120) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewInterventionStudyIdentificationCode [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_InterventionStudy PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[LearningStandard]'))
CREATE TABLE [tracked_changes_edfi].[LearningStandard]
(
       OldLearningStandardId [NVARCHAR](60) NOT NULL,
       NewLearningStandardId [NVARCHAR](60) NULL,
       Id uniqueidentifier NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_LearningStandard PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[LearningStandardEquivalenceAssociation]'))
CREATE TABLE [tracked_changes_edfi].[LearningStandardEquivalenceAssociation]
(
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldSourceLearningStandardId [NVARCHAR](60) NOT NULL,
       OldTargetLearningStandardId [NVARCHAR](60) NOT NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewSourceLearningStandardId [NVARCHAR](60) NULL,
       NewTargetLearningStandardId [NVARCHAR](60) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_LearningStandardEquivalenceAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[LocalAccount]'))
CREATE TABLE [tracked_changes_edfi].[LocalAccount]
(
       OldAccountIdentifier [NVARCHAR](50) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldFiscalYear [INT] NOT NULL,
       NewAccountIdentifier [NVARCHAR](50) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewFiscalYear [INT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_LocalAccount PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[LocalActual]'))
CREATE TABLE [tracked_changes_edfi].[LocalActual]
(
       OldAccountIdentifier [NVARCHAR](50) NOT NULL,
       OldAsOfDate [DATE] NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldFiscalYear [INT] NOT NULL,
       NewAccountIdentifier [NVARCHAR](50) NULL,
       NewAsOfDate [DATE] NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewFiscalYear [INT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_LocalActual PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[LocalBudget]'))
CREATE TABLE [tracked_changes_edfi].[LocalBudget]
(
       OldAccountIdentifier [NVARCHAR](50) NOT NULL,
       OldAsOfDate [DATE] NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldFiscalYear [INT] NOT NULL,
       NewAccountIdentifier [NVARCHAR](50) NULL,
       NewAsOfDate [DATE] NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewFiscalYear [INT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_LocalBudget PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[LocalContractedStaff]'))
CREATE TABLE [tracked_changes_edfi].[LocalContractedStaff]
(
       OldAccountIdentifier [NVARCHAR](50) NOT NULL,
       OldAsOfDate [DATE] NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldFiscalYear [INT] NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewAccountIdentifier [NVARCHAR](50) NULL,
       NewAsOfDate [DATE] NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewFiscalYear [INT] NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_LocalContractedStaff PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[LocalEncumbrance]'))
CREATE TABLE [tracked_changes_edfi].[LocalEncumbrance]
(
       OldAccountIdentifier [NVARCHAR](50) NOT NULL,
       OldAsOfDate [DATE] NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldFiscalYear [INT] NOT NULL,
       NewAccountIdentifier [NVARCHAR](50) NULL,
       NewAsOfDate [DATE] NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewFiscalYear [INT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_LocalEncumbrance PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[LocalPayroll]'))
CREATE TABLE [tracked_changes_edfi].[LocalPayroll]
(
       OldAccountIdentifier [NVARCHAR](50) NOT NULL,
       OldAsOfDate [DATE] NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldFiscalYear [INT] NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewAccountIdentifier [NVARCHAR](50) NULL,
       NewAsOfDate [DATE] NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewFiscalYear [INT] NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_LocalPayroll PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Location]'))
CREATE TABLE [tracked_changes_edfi].[Location]
(
       OldClassroomIdentificationCode [NVARCHAR](60) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       NewClassroomIdentificationCode [NVARCHAR](60) NULL,
       NewSchoolId [BIGINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Location PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[ObjectDimension]'))
CREATE TABLE [tracked_changes_edfi].[ObjectDimension]
(
       OldCode [NVARCHAR](16) NOT NULL,
       OldFiscalYear [INT] NOT NULL,
       NewCode [NVARCHAR](16) NULL,
       NewFiscalYear [INT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_ObjectDimension PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[ObjectiveAssessment]'))
CREATE TABLE [tracked_changes_edfi].[ObjectiveAssessment]
(
       OldAssessmentIdentifier [NVARCHAR](120) NOT NULL,
       OldIdentificationCode [NVARCHAR](120) NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       NewAssessmentIdentifier [NVARCHAR](120) NULL,
       NewIdentificationCode [NVARCHAR](120) NULL,
       NewNamespace [NVARCHAR](255) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_ObjectiveAssessment PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[OpenStaffPosition]'))
CREATE TABLE [tracked_changes_edfi].[OpenStaffPosition]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldRequisitionNumber [NVARCHAR](20) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewRequisitionNumber [NVARCHAR](20) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_OpenStaffPosition PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[OpenStaffPositionEvent]'))
CREATE TABLE [tracked_changes_edfi].[OpenStaffPositionEvent]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEventDate [DATE] NOT NULL,
       OldOpenStaffPositionEventTypeDescriptorId [INT] NOT NULL,
       OldOpenStaffPositionEventTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldOpenStaffPositionEventTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldRequisitionNumber [NVARCHAR](20) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEventDate [DATE] NULL,
       NewOpenStaffPositionEventTypeDescriptorId [INT] NULL,
       NewOpenStaffPositionEventTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewOpenStaffPositionEventTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewRequisitionNumber [NVARCHAR](20) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_OpenStaffPositionEvent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[OperationalUnitDimension]'))
CREATE TABLE [tracked_changes_edfi].[OperationalUnitDimension]
(
       OldCode [NVARCHAR](16) NOT NULL,
       OldFiscalYear [INT] NOT NULL,
       NewCode [NVARCHAR](16) NULL,
       NewFiscalYear [INT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_OperationalUnitDimension PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Path]'))
CREATE TABLE [tracked_changes_edfi].[Path]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldPathName [NVARCHAR](60) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewPathName [NVARCHAR](60) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Path PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[PathMilestone]'))
CREATE TABLE [tracked_changes_edfi].[PathMilestone]
(
       OldPathMilestoneName [NVARCHAR](60) NOT NULL,
       OldPathMilestoneTypeDescriptorId [INT] NOT NULL,
       OldPathMilestoneTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldPathMilestoneTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewPathMilestoneName [NVARCHAR](60) NULL,
       NewPathMilestoneTypeDescriptorId [INT] NULL,
       NewPathMilestoneTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewPathMilestoneTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_PathMilestone PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[PathPhase]'))
CREATE TABLE [tracked_changes_edfi].[PathPhase]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldPathName [NVARCHAR](60) NOT NULL,
       OldPathPhaseName [NVARCHAR](60) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewPathName [NVARCHAR](60) NULL,
       NewPathPhaseName [NVARCHAR](60) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_PathPhase PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[PerformanceEvaluation]'))
CREATE TABLE [tracked_changes_edfi].[PerformanceEvaluation]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorId [INT] NOT NULL,
       OldPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldTermDescriptorId [INT] NOT NULL,
       OldTermDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldTermDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEvaluationPeriodDescriptorId [INT] NULL,
       NewEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTypeDescriptorId [INT] NULL,
       NewPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewTermDescriptorId [INT] NULL,
       NewTermDescriptorNamespace [NVARCHAR](255) NULL,
       NewTermDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_PerformanceEvaluation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[PerformanceEvaluationRating]'))
CREATE TABLE [tracked_changes_edfi].[PerformanceEvaluationRating]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorId [INT] NOT NULL,
       OldPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldPersonId [NVARCHAR](32) NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSourceSystemDescriptorId [INT] NOT NULL,
       OldSourceSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldSourceSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldTermDescriptorId [INT] NOT NULL,
       OldTermDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldTermDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEvaluationPeriodDescriptorId [INT] NULL,
       NewEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTypeDescriptorId [INT] NULL,
       NewPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewPersonId [NVARCHAR](32) NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSourceSystemDescriptorId [INT] NULL,
       NewSourceSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewSourceSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       NewTermDescriptorId [INT] NULL,
       NewTermDescriptorNamespace [NVARCHAR](255) NULL,
       NewTermDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_PerformanceEvaluationRating PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Person]'))
CREATE TABLE [tracked_changes_edfi].[Person]
(
       OldPersonId [NVARCHAR](32) NOT NULL,
       OldSourceSystemDescriptorId [INT] NOT NULL,
       OldSourceSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldSourceSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewPersonId [NVARCHAR](32) NULL,
       NewSourceSystemDescriptorId [INT] NULL,
       NewSourceSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewSourceSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Person PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[PostSecondaryEvent]'))
CREATE TABLE [tracked_changes_edfi].[PostSecondaryEvent]
(
       OldEventDate [DATE] NOT NULL,
       OldPostSecondaryEventCategoryDescriptorId [INT] NOT NULL,
       OldPostSecondaryEventCategoryDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldPostSecondaryEventCategoryDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEventDate [DATE] NULL,
       NewPostSecondaryEventCategoryDescriptorId [INT] NULL,
       NewPostSecondaryEventCategoryDescriptorNamespace [NVARCHAR](255) NULL,
       NewPostSecondaryEventCategoryDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_PostSecondaryEvent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[ProfessionalDevelopmentEvent]'))
CREATE TABLE [tracked_changes_edfi].[ProfessionalDevelopmentEvent]
(
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldProfessionalDevelopmentTitle [NVARCHAR](60) NOT NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewProfessionalDevelopmentTitle [NVARCHAR](60) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_ProfessionalDevelopmentEvent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[ProfessionalDevelopmentEventAttendance]'))
CREATE TABLE [tracked_changes_edfi].[ProfessionalDevelopmentEventAttendance]
(
       OldAttendanceDate [DATE] NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldPersonId [NVARCHAR](32) NOT NULL,
       OldProfessionalDevelopmentTitle [NVARCHAR](60) NOT NULL,
       OldSourceSystemDescriptorId [INT] NOT NULL,
       OldSourceSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldSourceSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewAttendanceDate [DATE] NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewPersonId [NVARCHAR](32) NULL,
       NewProfessionalDevelopmentTitle [NVARCHAR](60) NULL,
       NewSourceSystemDescriptorId [INT] NULL,
       NewSourceSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewSourceSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_ProfessionalDevelopmentEventAttendance PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Program]'))
CREATE TABLE [tracked_changes_edfi].[Program]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldProgramName [NVARCHAR](60) NOT NULL,
       OldProgramTypeDescriptorId [INT] NOT NULL,
       OldProgramTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewProgramName [NVARCHAR](60) NULL,
       NewProgramTypeDescriptorId [INT] NULL,
       NewProgramTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Program PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[ProgramDimension]'))
CREATE TABLE [tracked_changes_edfi].[ProgramDimension]
(
       OldCode [NVARCHAR](16) NOT NULL,
       OldFiscalYear [INT] NOT NULL,
       NewCode [NVARCHAR](16) NULL,
       NewFiscalYear [INT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_ProgramDimension PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[ProgramEvaluation]'))
CREATE TABLE [tracked_changes_edfi].[ProgramEvaluation]
(
       OldProgramEducationOrganizationId [BIGINT] NOT NULL,
       OldProgramEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldProgramEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldProgramEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldProgramEvaluationTypeDescriptorId [INT] NOT NULL,
       OldProgramEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldProgramName [NVARCHAR](60) NOT NULL,
       OldProgramTypeDescriptorId [INT] NOT NULL,
       OldProgramTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewProgramEducationOrganizationId [BIGINT] NULL,
       NewProgramEvaluationPeriodDescriptorId [INT] NULL,
       NewProgramEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewProgramEvaluationTitle [NVARCHAR](50) NULL,
       NewProgramEvaluationTypeDescriptorId [INT] NULL,
       NewProgramEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewProgramName [NVARCHAR](60) NULL,
       NewProgramTypeDescriptorId [INT] NULL,
       NewProgramTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_ProgramEvaluation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[ProgramEvaluationElement]'))
CREATE TABLE [tracked_changes_edfi].[ProgramEvaluationElement]
(
       OldProgramEducationOrganizationId [BIGINT] NOT NULL,
       OldProgramEvaluationElementTitle [NVARCHAR](50) NOT NULL,
       OldProgramEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldProgramEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldProgramEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldProgramEvaluationTypeDescriptorId [INT] NOT NULL,
       OldProgramEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldProgramName [NVARCHAR](60) NOT NULL,
       OldProgramTypeDescriptorId [INT] NOT NULL,
       OldProgramTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewProgramEducationOrganizationId [BIGINT] NULL,
       NewProgramEvaluationElementTitle [NVARCHAR](50) NULL,
       NewProgramEvaluationPeriodDescriptorId [INT] NULL,
       NewProgramEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewProgramEvaluationTitle [NVARCHAR](50) NULL,
       NewProgramEvaluationTypeDescriptorId [INT] NULL,
       NewProgramEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewProgramName [NVARCHAR](60) NULL,
       NewProgramTypeDescriptorId [INT] NULL,
       NewProgramTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_ProgramEvaluationElement PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[ProgramEvaluationObjective]'))
CREATE TABLE [tracked_changes_edfi].[ProgramEvaluationObjective]
(
       OldProgramEducationOrganizationId [BIGINT] NOT NULL,
       OldProgramEvaluationObjectiveTitle [NVARCHAR](50) NOT NULL,
       OldProgramEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldProgramEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldProgramEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldProgramEvaluationTypeDescriptorId [INT] NOT NULL,
       OldProgramEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldProgramName [NVARCHAR](60) NOT NULL,
       OldProgramTypeDescriptorId [INT] NOT NULL,
       OldProgramTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewProgramEducationOrganizationId [BIGINT] NULL,
       NewProgramEvaluationObjectiveTitle [NVARCHAR](50) NULL,
       NewProgramEvaluationPeriodDescriptorId [INT] NULL,
       NewProgramEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewProgramEvaluationTitle [NVARCHAR](50) NULL,
       NewProgramEvaluationTypeDescriptorId [INT] NULL,
       NewProgramEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewProgramName [NVARCHAR](60) NULL,
       NewProgramTypeDescriptorId [INT] NULL,
       NewProgramTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_ProgramEvaluationObjective PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[ProjectDimension]'))
CREATE TABLE [tracked_changes_edfi].[ProjectDimension]
(
       OldCode [NVARCHAR](16) NOT NULL,
       OldFiscalYear [INT] NOT NULL,
       NewCode [NVARCHAR](16) NULL,
       NewFiscalYear [INT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_ProjectDimension PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[QuantitativeMeasure]'))
CREATE TABLE [tracked_changes_edfi].[QuantitativeMeasure]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEvaluationElementTitle [NVARCHAR](255) NOT NULL,
       OldEvaluationObjectiveTitle [NVARCHAR](50) NOT NULL,
       OldEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorId [INT] NOT NULL,
       OldPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldQuantitativeMeasureIdentifier [NVARCHAR](64) NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldTermDescriptorId [INT] NOT NULL,
       OldTermDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldTermDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEvaluationElementTitle [NVARCHAR](255) NULL,
       NewEvaluationObjectiveTitle [NVARCHAR](50) NULL,
       NewEvaluationPeriodDescriptorId [INT] NULL,
       NewEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTypeDescriptorId [INT] NULL,
       NewPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewQuantitativeMeasureIdentifier [NVARCHAR](64) NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewTermDescriptorId [INT] NULL,
       NewTermDescriptorNamespace [NVARCHAR](255) NULL,
       NewTermDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_QuantitativeMeasure PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[QuantitativeMeasureScore]'))
CREATE TABLE [tracked_changes_edfi].[QuantitativeMeasureScore]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEvaluationDate [DATETIME2](7) NOT NULL,
       OldEvaluationElementTitle [NVARCHAR](255) NOT NULL,
       OldEvaluationObjectiveTitle [NVARCHAR](50) NOT NULL,
       OldEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorId [INT] NOT NULL,
       OldPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldPersonId [NVARCHAR](32) NOT NULL,
       OldQuantitativeMeasureIdentifier [NVARCHAR](64) NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSourceSystemDescriptorId [INT] NOT NULL,
       OldSourceSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldSourceSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldTermDescriptorId [INT] NOT NULL,
       OldTermDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldTermDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEvaluationDate [DATETIME2](7) NULL,
       NewEvaluationElementTitle [NVARCHAR](255) NULL,
       NewEvaluationObjectiveTitle [NVARCHAR](50) NULL,
       NewEvaluationPeriodDescriptorId [INT] NULL,
       NewEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTypeDescriptorId [INT] NULL,
       NewPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewPersonId [NVARCHAR](32) NULL,
       NewQuantitativeMeasureIdentifier [NVARCHAR](64) NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSourceSystemDescriptorId [INT] NULL,
       NewSourceSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewSourceSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       NewTermDescriptorId [INT] NULL,
       NewTermDescriptorNamespace [NVARCHAR](255) NULL,
       NewTermDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_QuantitativeMeasureScore PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[RecruitmentEvent]'))
CREATE TABLE [tracked_changes_edfi].[RecruitmentEvent]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEventDate [DATE] NOT NULL,
       OldEventTitle [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEventDate [DATE] NULL,
       NewEventTitle [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_RecruitmentEvent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[RecruitmentEventAttendance]'))
CREATE TABLE [tracked_changes_edfi].[RecruitmentEventAttendance]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEventDate [DATE] NOT NULL,
       OldEventTitle [NVARCHAR](50) NOT NULL,
       OldRecruitmentEventAttendeeIdentifier [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEventDate [DATE] NULL,
       NewEventTitle [NVARCHAR](50) NULL,
       NewRecruitmentEventAttendeeIdentifier [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_RecruitmentEventAttendance PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[ReportCard]'))
CREATE TABLE [tracked_changes_edfi].[ReportCard]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldGradingPeriodDescriptorId [INT] NOT NULL,
       OldGradingPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldGradingPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldGradingPeriodName [NVARCHAR](60) NOT NULL,
       OldGradingPeriodSchoolId [BIGINT] NOT NULL,
       OldGradingPeriodSchoolYear [SMALLINT] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewGradingPeriodDescriptorId [INT] NULL,
       NewGradingPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewGradingPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewGradingPeriodName [NVARCHAR](60) NULL,
       NewGradingPeriodSchoolId [BIGINT] NULL,
       NewGradingPeriodSchoolYear [SMALLINT] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_ReportCard PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[RestraintEvent]'))
CREATE TABLE [tracked_changes_edfi].[RestraintEvent]
(
       OldRestraintEventIdentifier [NVARCHAR](36) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewRestraintEventIdentifier [NVARCHAR](36) NULL,
       NewSchoolId [BIGINT] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_RestraintEvent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[RubricDimension]'))
CREATE TABLE [tracked_changes_edfi].[RubricDimension]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEvaluationElementTitle [NVARCHAR](255) NOT NULL,
       OldEvaluationObjectiveTitle [NVARCHAR](50) NOT NULL,
       OldEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorId [INT] NOT NULL,
       OldPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldRubricRating [INT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldTermDescriptorId [INT] NOT NULL,
       OldTermDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldTermDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEvaluationElementTitle [NVARCHAR](255) NULL,
       NewEvaluationObjectiveTitle [NVARCHAR](50) NULL,
       NewEvaluationPeriodDescriptorId [INT] NULL,
       NewEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTypeDescriptorId [INT] NULL,
       NewPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewRubricRating [INT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewTermDescriptorId [INT] NULL,
       NewTermDescriptorNamespace [NVARCHAR](255) NULL,
       NewTermDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_RubricDimension PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SchoolYearType]'))
CREATE TABLE [tracked_changes_edfi].[SchoolYearType]
(
       OldSchoolYear [SMALLINT] NOT NULL,
       NewSchoolYear [SMALLINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SchoolYearType PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Section]'))
CREATE TABLE [tracked_changes_edfi].[Section]
(
       OldLocalCourseCode [NVARCHAR](60) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSectionIdentifier [NVARCHAR](255) NOT NULL,
       OldSessionName [NVARCHAR](120) NOT NULL,
       NewLocalCourseCode [NVARCHAR](60) NULL,
       NewSchoolId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSectionIdentifier [NVARCHAR](255) NULL,
       NewSessionName [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Section PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SectionAttendanceTakenEvent]'))
CREATE TABLE [tracked_changes_edfi].[SectionAttendanceTakenEvent]
(
       OldCalendarCode [NVARCHAR](120) NOT NULL,
       OldDate [DATE] NOT NULL,
       OldLocalCourseCode [NVARCHAR](60) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSectionIdentifier [NVARCHAR](255) NOT NULL,
       OldSessionName [NVARCHAR](120) NOT NULL,
       NewCalendarCode [NVARCHAR](120) NULL,
       NewDate [DATE] NULL,
       NewLocalCourseCode [NVARCHAR](60) NULL,
       NewSchoolId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSectionIdentifier [NVARCHAR](255) NULL,
       NewSessionName [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SectionAttendanceTakenEvent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Session]'))
CREATE TABLE [tracked_changes_edfi].[Session]
(
       OldSchoolId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSessionName [NVARCHAR](120) NOT NULL,
       NewSchoolId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSessionName [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Session PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SourceDimension]'))
CREATE TABLE [tracked_changes_edfi].[SourceDimension]
(
       OldCode [NVARCHAR](16) NOT NULL,
       OldFiscalYear [INT] NOT NULL,
       NewCode [NVARCHAR](16) NULL,
       NewFiscalYear [INT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SourceDimension PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Staff]'))
CREATE TABLE [tracked_changes_edfi].[Staff]
(
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Staff PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StaffAbsenceEvent]'))
CREATE TABLE [tracked_changes_edfi].[StaffAbsenceEvent]
(
       OldAbsenceEventCategoryDescriptorId [INT] NOT NULL,
       OldAbsenceEventCategoryDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldAbsenceEventCategoryDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEventDate [DATE] NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewAbsenceEventCategoryDescriptorId [INT] NULL,
       NewAbsenceEventCategoryDescriptorNamespace [NVARCHAR](255) NULL,
       NewAbsenceEventCategoryDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEventDate [DATE] NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StaffAbsenceEvent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StaffCohortAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StaffCohortAssociation]
(
       OldBeginDate [DATE] NOT NULL,
       OldCohortIdentifier [NVARCHAR](36) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewBeginDate [DATE] NULL,
       NewCohortIdentifier [NVARCHAR](36) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StaffCohortAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StaffDemographic]'))
CREATE TABLE [tracked_changes_edfi].[StaffDemographic]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StaffDemographic PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StaffDirectory]'))
CREATE TABLE [tracked_changes_edfi].[StaffDirectory]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StaffDirectory PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StaffDisciplineIncidentAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StaffDisciplineIncidentAssociation]
(
       OldIncidentIdentifier [NVARCHAR](36) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewIncidentIdentifier [NVARCHAR](36) NULL,
       NewSchoolId [BIGINT] NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StaffDisciplineIncidentAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StaffEducationOrganizationAssignmentAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StaffEducationOrganizationAssignmentAssociation]
(
       OldBeginDate [DATE] NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldStaffClassificationDescriptorId [INT] NOT NULL,
       OldStaffClassificationDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldStaffClassificationDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewBeginDate [DATE] NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewStaffClassificationDescriptorId [INT] NULL,
       NewStaffClassificationDescriptorNamespace [NVARCHAR](255) NULL,
       NewStaffClassificationDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StaffEducationOrganizationAssignmentAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StaffEducationOrganizationEmploymentAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StaffEducationOrganizationEmploymentAssociation]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEmploymentStatusDescriptorId [INT] NOT NULL,
       OldEmploymentStatusDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldEmploymentStatusDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldHireDate [DATE] NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEmploymentStatusDescriptorId [INT] NULL,
       NewEmploymentStatusDescriptorNamespace [NVARCHAR](255) NULL,
       NewEmploymentStatusDescriptorCodeValue [NVARCHAR](50) NULL,
       NewHireDate [DATE] NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StaffEducationOrganizationEmploymentAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StaffEducatorPreparationProgramAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StaffEducatorPreparationProgramAssociation]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldProgramName [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorId [INT] NOT NULL,
       OldProgramTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewProgramName [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorId [INT] NULL,
       NewProgramTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StaffEducatorPreparationProgramAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StaffIdentificationCode]'))
CREATE TABLE [tracked_changes_edfi].[StaffIdentificationCode]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldStaffIdentificationSystemDescriptorId [INT] NOT NULL,
       OldStaffIdentificationSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldStaffIdentificationSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewStaffIdentificationSystemDescriptorId [INT] NULL,
       NewStaffIdentificationSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewStaffIdentificationSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StaffIdentificationCode PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StaffLeave]'))
CREATE TABLE [tracked_changes_edfi].[StaffLeave]
(
       OldBeginDate [DATE] NOT NULL,
       OldStaffLeaveEventCategoryDescriptorId [INT] NOT NULL,
       OldStaffLeaveEventCategoryDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldStaffLeaveEventCategoryDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewBeginDate [DATE] NULL,
       NewStaffLeaveEventCategoryDescriptorId [INT] NULL,
       NewStaffLeaveEventCategoryDescriptorNamespace [NVARCHAR](255) NULL,
       NewStaffLeaveEventCategoryDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StaffLeave PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StaffProgramAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StaffProgramAssociation]
(
       OldBeginDate [DATE] NOT NULL,
       OldProgramEducationOrganizationId [BIGINT] NOT NULL,
       OldProgramName [NVARCHAR](60) NOT NULL,
       OldProgramTypeDescriptorId [INT] NOT NULL,
       OldProgramTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewBeginDate [DATE] NULL,
       NewProgramEducationOrganizationId [BIGINT] NULL,
       NewProgramName [NVARCHAR](60) NULL,
       NewProgramTypeDescriptorId [INT] NULL,
       NewProgramTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StaffProgramAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StaffSchoolAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StaffSchoolAssociation]
(
       OldProgramAssignmentDescriptorId [INT] NOT NULL,
       OldProgramAssignmentDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramAssignmentDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewProgramAssignmentDescriptorId [INT] NULL,
       NewProgramAssignmentDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramAssignmentDescriptorCodeValue [NVARCHAR](50) NULL,
       NewSchoolId [BIGINT] NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StaffSchoolAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StaffSectionAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StaffSectionAssociation]
(
       OldBeginDate [DATE] NOT NULL,
       OldLocalCourseCode [NVARCHAR](60) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSectionIdentifier [NVARCHAR](255) NOT NULL,
       OldSessionName [NVARCHAR](120) NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       NewBeginDate [DATE] NULL,
       NewLocalCourseCode [NVARCHAR](60) NULL,
       NewSchoolId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSectionIdentifier [NVARCHAR](255) NULL,
       NewSessionName [NVARCHAR](120) NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StaffSectionAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Student]'))
CREATE TABLE [tracked_changes_edfi].[Student]
(
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Student PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentAcademicRecord]'))
CREATE TABLE [tracked_changes_edfi].[StudentAcademicRecord]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       OldTermDescriptorId [INT] NOT NULL,
       OldTermDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldTermDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       NewTermDescriptorId [INT] NULL,
       NewTermDescriptorNamespace [NVARCHAR](255) NULL,
       NewTermDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentAcademicRecord PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentAssessment]'))
CREATE TABLE [tracked_changes_edfi].[StudentAssessment]
(
       OldAssessmentIdentifier [NVARCHAR](120) NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldStudentAssessmentIdentifier [NVARCHAR](120) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewAssessmentIdentifier [NVARCHAR](120) NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewStudentAssessmentIdentifier [NVARCHAR](120) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentAssessment PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentAssessmentEducationOrganizationAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StudentAssessmentEducationOrganizationAssociation]
(
       OldAssessmentIdentifier [NVARCHAR](120) NOT NULL,
       OldEducationOrganizationAssociationTypeDescriptorId [INT] NOT NULL,
       OldEducationOrganizationAssociationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldEducationOrganizationAssociationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldStudentAssessmentIdentifier [NVARCHAR](120) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewAssessmentIdentifier [NVARCHAR](120) NULL,
       NewEducationOrganizationAssociationTypeDescriptorId [INT] NULL,
       NewEducationOrganizationAssociationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewEducationOrganizationAssociationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewStudentAssessmentIdentifier [NVARCHAR](120) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentAssessmentEducationOrganizationAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentAssessmentRegistration]'))
CREATE TABLE [tracked_changes_edfi].[StudentAssessmentRegistration]
(
       OldAdministrationIdentifier [NVARCHAR](255) NOT NULL,
       OldAssessmentIdentifier [NVARCHAR](120) NOT NULL,
       OldAssigningEducationOrganizationId [BIGINT] NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewAdministrationIdentifier [NVARCHAR](255) NULL,
       NewAssessmentIdentifier [NVARCHAR](120) NULL,
       NewAssigningEducationOrganizationId [BIGINT] NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentAssessmentRegistration PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentAssessmentRegistrationBatteryPartAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StudentAssessmentRegistrationBatteryPartAssociation]
(
       OldAdministrationIdentifier [NVARCHAR](255) NOT NULL,
       OldAssessmentBatteryPartName [NVARCHAR](65) NOT NULL,
       OldAssessmentIdentifier [NVARCHAR](120) NOT NULL,
       OldAssigningEducationOrganizationId [BIGINT] NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewAdministrationIdentifier [NVARCHAR](255) NULL,
       NewAssessmentBatteryPartName [NVARCHAR](65) NULL,
       NewAssessmentIdentifier [NVARCHAR](120) NULL,
       NewAssigningEducationOrganizationId [BIGINT] NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentAssessmentRegistrationBatteryPartAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentCohortAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StudentCohortAssociation]
(
       OldBeginDate [DATE] NOT NULL,
       OldCohortIdentifier [NVARCHAR](36) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewBeginDate [DATE] NULL,
       NewCohortIdentifier [NVARCHAR](36) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentCohortAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentCompetencyObjective]'))
CREATE TABLE [tracked_changes_edfi].[StudentCompetencyObjective]
(
       OldGradingPeriodDescriptorId [INT] NOT NULL,
       OldGradingPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldGradingPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldGradingPeriodName [NVARCHAR](60) NOT NULL,
       OldGradingPeriodSchoolId [BIGINT] NOT NULL,
       OldGradingPeriodSchoolYear [SMALLINT] NOT NULL,
       OldObjectiveEducationOrganizationId [BIGINT] NOT NULL,
       OldObjective [NVARCHAR](60) NOT NULL,
       OldObjectiveGradeLevelDescriptorId [INT] NOT NULL,
       OldObjectiveGradeLevelDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldObjectiveGradeLevelDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewGradingPeriodDescriptorId [INT] NULL,
       NewGradingPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewGradingPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewGradingPeriodName [NVARCHAR](60) NULL,
       NewGradingPeriodSchoolId [BIGINT] NULL,
       NewGradingPeriodSchoolYear [SMALLINT] NULL,
       NewObjectiveEducationOrganizationId [BIGINT] NULL,
       NewObjective [NVARCHAR](60) NULL,
       NewObjectiveGradeLevelDescriptorId [INT] NULL,
       NewObjectiveGradeLevelDescriptorNamespace [NVARCHAR](255) NULL,
       NewObjectiveGradeLevelDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentCompetencyObjective PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentContactAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StudentContactAssociation]
(
       OldContactUSI [INT] NOT NULL,
       OldContactUniqueId [NVARCHAR](32) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewContactUSI [INT] NULL,
       NewContactUniqueId [NVARCHAR](32) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentContactAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentDemographic]'))
CREATE TABLE [tracked_changes_edfi].[StudentDemographic]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentDemographic PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentDirectory]'))
CREATE TABLE [tracked_changes_edfi].[StudentDirectory]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentDirectory PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentDisciplineIncidentBehaviorAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StudentDisciplineIncidentBehaviorAssociation]
(
       OldBehaviorDescriptorId [INT] NOT NULL,
       OldBehaviorDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldBehaviorDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldIncidentIdentifier [NVARCHAR](36) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewBehaviorDescriptorId [INT] NULL,
       NewBehaviorDescriptorNamespace [NVARCHAR](255) NULL,
       NewBehaviorDescriptorCodeValue [NVARCHAR](50) NULL,
       NewIncidentIdentifier [NVARCHAR](36) NULL,
       NewSchoolId [BIGINT] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentDisciplineIncidentBehaviorAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentDisciplineIncidentNonOffenderAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StudentDisciplineIncidentNonOffenderAssociation]
(
       OldIncidentIdentifier [NVARCHAR](36) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewIncidentIdentifier [NVARCHAR](36) NULL,
       NewSchoolId [BIGINT] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentDisciplineIncidentNonOffenderAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentEducationOrganizationAssessmentAccommodation]'))
CREATE TABLE [tracked_changes_edfi].[StudentEducationOrganizationAssessmentAccommodation]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentEducationOrganizationAssessmentAccommodation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentEducationOrganizationAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StudentEducationOrganizationAssociation]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentEducationOrganizationAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentEducationOrganizationResponsibilityAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StudentEducationOrganizationResponsibilityAssociation]
(
       OldBeginDate [DATE] NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldResponsibilityDescriptorId [INT] NOT NULL,
       OldResponsibilityDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldResponsibilityDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewBeginDate [DATE] NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewResponsibilityDescriptorId [INT] NULL,
       NewResponsibilityDescriptorNamespace [NVARCHAR](255) NULL,
       NewResponsibilityDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentEducationOrganizationResponsibilityAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentGradebookEntry]'))
CREATE TABLE [tracked_changes_edfi].[StudentGradebookEntry]
(
       OldGradebookEntryIdentifier [NVARCHAR](60) NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewGradebookEntryIdentifier [NVARCHAR](60) NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentGradebookEntry PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentGraduationPlan]'))
CREATE TABLE [tracked_changes_edfi].[StudentGraduationPlan]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldGraduationPlanTypeDescriptorId [INT] NOT NULL,
       OldGraduationPlanTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldGraduationPlanTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldGraduationSchoolYear [SMALLINT] NOT NULL,
       OldPlanBeginDate [DATE] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewGraduationPlanTypeDescriptorId [INT] NULL,
       NewGraduationPlanTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewGraduationPlanTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewGraduationSchoolYear [SMALLINT] NULL,
       NewPlanBeginDate [DATE] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentGraduationPlan PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentHealth]'))
CREATE TABLE [tracked_changes_edfi].[StudentHealth]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentHealth PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentIdentificationCode]'))
CREATE TABLE [tracked_changes_edfi].[StudentIdentificationCode]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldStudentIdentificationSystemDescriptorId [INT] NOT NULL,
       OldStudentIdentificationSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldStudentIdentificationSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewStudentIdentificationSystemDescriptorId [INT] NULL,
       NewStudentIdentificationSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewStudentIdentificationSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentIdentificationCode PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentIEP]'))
CREATE TABLE [tracked_changes_edfi].[StudentIEP]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldIEPFinalizedDate [DATE] NOT NULL,
       OldStudentIEPIdentifier [NVARCHAR](120) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewIEPFinalizedDate [DATE] NULL,
       NewStudentIEPIdentifier [NVARCHAR](120) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentIEP PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentIEPGoal]'))
CREATE TABLE [tracked_changes_edfi].[StudentIEPGoal]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldIEPFinalizedDate [DATE] NOT NULL,
       OldIEPGoalIdentifier [NVARCHAR](120) NOT NULL,
       OldStudentIEPIdentifier [NVARCHAR](120) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewIEPFinalizedDate [DATE] NULL,
       NewIEPGoalIdentifier [NVARCHAR](120) NULL,
       NewStudentIEPIdentifier [NVARCHAR](120) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentIEPGoal PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentIEPResponsibleContactAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StudentIEPResponsibleContactAssociation]
(
       OldContactResponsibilityBeginDate [DATE] NOT NULL,
       OldContactResponsibilityDescriptorId [INT] NOT NULL,
       OldContactResponsibilityDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldContactResponsibilityDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldContactUSI [INT] NOT NULL,
       OldContactUniqueId [NVARCHAR](32) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldIEPFinalizedDate [DATE] NOT NULL,
       OldStudentIEPIdentifier [NVARCHAR](120) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewContactResponsibilityBeginDate [DATE] NULL,
       NewContactResponsibilityDescriptorId [INT] NULL,
       NewContactResponsibilityDescriptorNamespace [NVARCHAR](255) NULL,
       NewContactResponsibilityDescriptorCodeValue [NVARCHAR](50) NULL,
       NewContactUSI [INT] NULL,
       NewContactUniqueId [NVARCHAR](32) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewIEPFinalizedDate [DATE] NULL,
       NewStudentIEPIdentifier [NVARCHAR](120) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentIEPResponsibleContactAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentIEPServiceDelivery]'))
CREATE TABLE [tracked_changes_edfi].[StudentIEPServiceDelivery]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldIEPFinalizedDate [DATE] NOT NULL,
       OldIEPServiceDeliveryIdentifier [NVARCHAR](120) NOT NULL,
       OldServiceDeliveryDate [DATE] NOT NULL,
       OldServiceDeliveryDescriptorId [INT] NOT NULL,
       OldServiceDeliveryDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldServiceDeliveryDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStudentIEPIdentifier [NVARCHAR](120) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewIEPFinalizedDate [DATE] NULL,
       NewIEPServiceDeliveryIdentifier [NVARCHAR](120) NULL,
       NewServiceDeliveryDate [DATE] NULL,
       NewServiceDeliveryDescriptorId [INT] NULL,
       NewServiceDeliveryDescriptorNamespace [NVARCHAR](255) NULL,
       NewServiceDeliveryDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStudentIEPIdentifier [NVARCHAR](120) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentIEPServiceDelivery PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentIEPServicePrescription]'))
CREATE TABLE [tracked_changes_edfi].[StudentIEPServicePrescription]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldIEPFinalizedDate [DATE] NOT NULL,
       OldServicePrescriptionDate [DATE] NOT NULL,
       OldServicePrescriptionDescriptorId [INT] NOT NULL,
       OldServicePrescriptionDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldServicePrescriptionDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStudentIEPIdentifier [NVARCHAR](120) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewIEPFinalizedDate [DATE] NULL,
       NewServicePrescriptionDate [DATE] NULL,
       NewServicePrescriptionDescriptorId [INT] NULL,
       NewServicePrescriptionDescriptorNamespace [NVARCHAR](255) NULL,
       NewServicePrescriptionDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStudentIEPIdentifier [NVARCHAR](120) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentIEPServicePrescription PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentInterventionAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StudentInterventionAssociation]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldInterventionIdentificationCode [NVARCHAR](120) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewInterventionIdentificationCode [NVARCHAR](120) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentInterventionAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentInterventionAttendanceEvent]'))
CREATE TABLE [tracked_changes_edfi].[StudentInterventionAttendanceEvent]
(
       OldAttendanceEventCategoryDescriptorId [INT] NOT NULL,
       OldAttendanceEventCategoryDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldAttendanceEventCategoryDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEventDate [DATE] NOT NULL,
       OldInterventionIdentificationCode [NVARCHAR](120) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewAttendanceEventCategoryDescriptorId [INT] NULL,
       NewAttendanceEventCategoryDescriptorNamespace [NVARCHAR](255) NULL,
       NewAttendanceEventCategoryDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEventDate [DATE] NULL,
       NewInterventionIdentificationCode [NVARCHAR](120) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentInterventionAttendanceEvent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentPath]'))
CREATE TABLE [tracked_changes_edfi].[StudentPath]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldPathName [NVARCHAR](60) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewPathName [NVARCHAR](60) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentPath PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentPathMilestoneStatus]'))
CREATE TABLE [tracked_changes_edfi].[StudentPathMilestoneStatus]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldPathMilestoneName [NVARCHAR](60) NOT NULL,
       OldPathMilestoneTypeDescriptorId [INT] NOT NULL,
       OldPathMilestoneTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldPathMilestoneTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldPathName [NVARCHAR](60) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewPathMilestoneName [NVARCHAR](60) NULL,
       NewPathMilestoneTypeDescriptorId [INT] NULL,
       NewPathMilestoneTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewPathMilestoneTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewPathName [NVARCHAR](60) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentPathMilestoneStatus PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentPathPhaseStatus]'))
CREATE TABLE [tracked_changes_edfi].[StudentPathPhaseStatus]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldPathName [NVARCHAR](60) NOT NULL,
       OldPathPhaseName [NVARCHAR](60) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewPathName [NVARCHAR](60) NULL,
       NewPathPhaseName [NVARCHAR](60) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentPathPhaseStatus PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentProgramAttendanceEvent]'))
CREATE TABLE [tracked_changes_edfi].[StudentProgramAttendanceEvent]
(
       OldAttendanceEventCategoryDescriptorId [INT] NOT NULL,
       OldAttendanceEventCategoryDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldAttendanceEventCategoryDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEventDate [DATE] NOT NULL,
       OldProgramEducationOrganizationId [BIGINT] NOT NULL,
       OldProgramName [NVARCHAR](60) NOT NULL,
       OldProgramTypeDescriptorId [INT] NOT NULL,
       OldProgramTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewAttendanceEventCategoryDescriptorId [INT] NULL,
       NewAttendanceEventCategoryDescriptorNamespace [NVARCHAR](255) NULL,
       NewAttendanceEventCategoryDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEventDate [DATE] NULL,
       NewProgramEducationOrganizationId [BIGINT] NULL,
       NewProgramName [NVARCHAR](60) NULL,
       NewProgramTypeDescriptorId [INT] NULL,
       NewProgramTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentProgramAttendanceEvent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentProgramEvaluation]'))
CREATE TABLE [tracked_changes_edfi].[StudentProgramEvaluation]
(
       OldEvaluationDate [DATE] NOT NULL,
       OldProgramEducationOrganizationId [BIGINT] NOT NULL,
       OldProgramEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldProgramEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldProgramEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldProgramEvaluationTypeDescriptorId [INT] NOT NULL,
       OldProgramEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldProgramName [NVARCHAR](60) NOT NULL,
       OldProgramTypeDescriptorId [INT] NOT NULL,
       OldProgramTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEvaluationDate [DATE] NULL,
       NewProgramEducationOrganizationId [BIGINT] NULL,
       NewProgramEvaluationPeriodDescriptorId [INT] NULL,
       NewProgramEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewProgramEvaluationTitle [NVARCHAR](50) NULL,
       NewProgramEvaluationTypeDescriptorId [INT] NULL,
       NewProgramEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewProgramName [NVARCHAR](60) NULL,
       NewProgramTypeDescriptorId [INT] NULL,
       NewProgramTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentProgramEvaluation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentSchoolAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StudentSchoolAssociation]
(
       OldEntryDate [DATE] NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEntryDate [DATE] NULL,
       NewSchoolId [BIGINT] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentSchoolAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentSchoolAttendanceEvent]'))
CREATE TABLE [tracked_changes_edfi].[StudentSchoolAttendanceEvent]
(
       OldAttendanceEventCategoryDescriptorId [INT] NOT NULL,
       OldAttendanceEventCategoryDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldAttendanceEventCategoryDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEventDate [DATE] NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSessionName [NVARCHAR](120) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewAttendanceEventCategoryDescriptorId [INT] NULL,
       NewAttendanceEventCategoryDescriptorNamespace [NVARCHAR](255) NULL,
       NewAttendanceEventCategoryDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEventDate [DATE] NULL,
       NewSchoolId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSessionName [NVARCHAR](120) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentSchoolAttendanceEvent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentSectionAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StudentSectionAssociation]
(
       OldBeginDate [DATE] NOT NULL,
       OldLocalCourseCode [NVARCHAR](60) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSectionIdentifier [NVARCHAR](255) NOT NULL,
       OldSessionName [NVARCHAR](120) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewBeginDate [DATE] NULL,
       NewLocalCourseCode [NVARCHAR](60) NULL,
       NewSchoolId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSectionIdentifier [NVARCHAR](255) NULL,
       NewSessionName [NVARCHAR](120) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentSectionAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentSectionAttendanceEvent]'))
CREATE TABLE [tracked_changes_edfi].[StudentSectionAttendanceEvent]
(
       OldAttendanceEventCategoryDescriptorId [INT] NOT NULL,
       OldAttendanceEventCategoryDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldAttendanceEventCategoryDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEventDate [DATE] NOT NULL,
       OldLocalCourseCode [NVARCHAR](60) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSectionIdentifier [NVARCHAR](255) NOT NULL,
       OldSessionName [NVARCHAR](120) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewAttendanceEventCategoryDescriptorId [INT] NULL,
       NewAttendanceEventCategoryDescriptorNamespace [NVARCHAR](255) NULL,
       NewAttendanceEventCategoryDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEventDate [DATE] NULL,
       NewLocalCourseCode [NVARCHAR](60) NULL,
       NewSchoolId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSectionIdentifier [NVARCHAR](255) NULL,
       NewSessionName [NVARCHAR](120) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentSectionAttendanceEvent PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentSpecialEducationProgramEligibilityAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StudentSpecialEducationProgramEligibilityAssociation]
(
       OldConsentToEvaluationReceivedDate [DATE] NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldProgramEducationOrganizationId [BIGINT] NOT NULL,
       OldProgramName [NVARCHAR](60) NOT NULL,
       OldProgramTypeDescriptorId [INT] NOT NULL,
       OldProgramTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewConsentToEvaluationReceivedDate [DATE] NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewProgramEducationOrganizationId [BIGINT] NULL,
       NewProgramName [NVARCHAR](60) NULL,
       NewProgramTypeDescriptorId [INT] NULL,
       NewProgramTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentSpecialEducationProgramEligibilityAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentTransportation]'))
CREATE TABLE [tracked_changes_edfi].[StudentTransportation]
(
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       OldTransportationEducationOrganizationId [BIGINT] NOT NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       NewTransportationEducationOrganizationId [BIGINT] NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentTransportation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[Survey]'))
CREATE TABLE [tracked_changes_edfi].[Survey]
(
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_Survey PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SurveyCourseAssociation]'))
CREATE TABLE [tracked_changes_edfi].[SurveyCourseAssociation]
(
       OldCourseCode [NVARCHAR](120) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       NewCourseCode [NVARCHAR](120) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SurveyCourseAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SurveyProgramAssociation]'))
CREATE TABLE [tracked_changes_edfi].[SurveyProgramAssociation]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldProgramName [NVARCHAR](60) NOT NULL,
       OldProgramTypeDescriptorId [INT] NOT NULL,
       OldProgramTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldProgramTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewProgramName [NVARCHAR](60) NULL,
       NewProgramTypeDescriptorId [INT] NULL,
       NewProgramTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewProgramTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SurveyProgramAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SurveyQuestion]'))
CREATE TABLE [tracked_changes_edfi].[SurveyQuestion]
(
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldQuestionCode [NVARCHAR](120) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewQuestionCode [NVARCHAR](120) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SurveyQuestion PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SurveyQuestionResponse]'))
CREATE TABLE [tracked_changes_edfi].[SurveyQuestionResponse]
(
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldQuestionCode [NVARCHAR](120) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       OldSurveyResponseIdentifier [NVARCHAR](120) NOT NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewQuestionCode [NVARCHAR](120) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       NewSurveyResponseIdentifier [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SurveyQuestionResponse PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SurveyResponse]'))
CREATE TABLE [tracked_changes_edfi].[SurveyResponse]
(
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       OldSurveyResponseIdentifier [NVARCHAR](120) NOT NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       NewSurveyResponseIdentifier [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SurveyResponse PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SurveyResponseEducationOrganizationTargetAssociation]'))
CREATE TABLE [tracked_changes_edfi].[SurveyResponseEducationOrganizationTargetAssociation]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       OldSurveyResponseIdentifier [NVARCHAR](120) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       NewSurveyResponseIdentifier [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SurveyResponseEducationOrganizationTargetAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SurveyResponsePersonTargetAssociation]'))
CREATE TABLE [tracked_changes_edfi].[SurveyResponsePersonTargetAssociation]
(
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldPersonId [NVARCHAR](32) NOT NULL,
       OldSourceSystemDescriptorId [INT] NOT NULL,
       OldSourceSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldSourceSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       OldSurveyResponseIdentifier [NVARCHAR](120) NOT NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewPersonId [NVARCHAR](32) NULL,
       NewSourceSystemDescriptorId [INT] NULL,
       NewSourceSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewSourceSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       NewSurveyResponseIdentifier [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SurveyResponsePersonTargetAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SurveyResponseStaffTargetAssociation]'))
CREATE TABLE [tracked_changes_edfi].[SurveyResponseStaffTargetAssociation]
(
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       OldSurveyResponseIdentifier [NVARCHAR](120) NOT NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       NewSurveyResponseIdentifier [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SurveyResponseStaffTargetAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SurveySection]'))
CREATE TABLE [tracked_changes_edfi].[SurveySection]
(
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       OldSurveySectionTitle [NVARCHAR](255) NOT NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       NewSurveySectionTitle [NVARCHAR](255) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SurveySection PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SurveySectionAggregateResponse]'))
CREATE TABLE [tracked_changes_edfi].[SurveySectionAggregateResponse]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldEvaluationDate [DATETIME2](7) NOT NULL,
       OldEvaluationElementTitle [NVARCHAR](255) NOT NULL,
       OldEvaluationObjectiveTitle [NVARCHAR](50) NOT NULL,
       OldEvaluationPeriodDescriptorId [INT] NOT NULL,
       OldEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldPerformanceEvaluationTitle [NVARCHAR](50) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorId [INT] NOT NULL,
       OldPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldPersonId [NVARCHAR](32) NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSourceSystemDescriptorId [INT] NOT NULL,
       OldSourceSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldSourceSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       OldSurveySectionTitle [NVARCHAR](255) NOT NULL,
       OldTermDescriptorId [INT] NOT NULL,
       OldTermDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldTermDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewEvaluationDate [DATETIME2](7) NULL,
       NewEvaluationElementTitle [NVARCHAR](255) NULL,
       NewEvaluationObjectiveTitle [NVARCHAR](50) NULL,
       NewEvaluationPeriodDescriptorId [INT] NULL,
       NewEvaluationPeriodDescriptorNamespace [NVARCHAR](255) NULL,
       NewEvaluationPeriodDescriptorCodeValue [NVARCHAR](50) NULL,
       NewEvaluationTitle [NVARCHAR](50) NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewPerformanceEvaluationTitle [NVARCHAR](50) NULL,
       NewPerformanceEvaluationTypeDescriptorId [INT] NULL,
       NewPerformanceEvaluationTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewPerformanceEvaluationTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewPersonId [NVARCHAR](32) NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSourceSystemDescriptorId [INT] NULL,
       NewSourceSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewSourceSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       NewSurveySectionTitle [NVARCHAR](255) NULL,
       NewTermDescriptorId [INT] NULL,
       NewTermDescriptorNamespace [NVARCHAR](255) NULL,
       NewTermDescriptorCodeValue [NVARCHAR](50) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SurveySectionAggregateResponse PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SurveySectionAssociation]'))
CREATE TABLE [tracked_changes_edfi].[SurveySectionAssociation]
(
       OldLocalCourseCode [NVARCHAR](60) NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldSchoolId [BIGINT] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldSectionIdentifier [NVARCHAR](255) NOT NULL,
       OldSessionName [NVARCHAR](120) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       NewLocalCourseCode [NVARCHAR](60) NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewSchoolId [BIGINT] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewSectionIdentifier [NVARCHAR](255) NULL,
       NewSessionName [NVARCHAR](120) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SurveySectionAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SurveySectionResponse]'))
CREATE TABLE [tracked_changes_edfi].[SurveySectionResponse]
(
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       OldSurveyResponseIdentifier [NVARCHAR](120) NOT NULL,
       OldSurveySectionTitle [NVARCHAR](255) NOT NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       NewSurveyResponseIdentifier [NVARCHAR](120) NULL,
       NewSurveySectionTitle [NVARCHAR](255) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SurveySectionResponse PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SurveySectionResponseEducationOrganizationTargetAssociation]'))
CREATE TABLE [tracked_changes_edfi].[SurveySectionResponseEducationOrganizationTargetAssociation]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       OldSurveyResponseIdentifier [NVARCHAR](120) NOT NULL,
       OldSurveySectionTitle [NVARCHAR](255) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       NewSurveyResponseIdentifier [NVARCHAR](120) NULL,
       NewSurveySectionTitle [NVARCHAR](255) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SurveySectionResponseEducationOrganizationTargetAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SurveySectionResponsePersonTargetAssociation]'))
CREATE TABLE [tracked_changes_edfi].[SurveySectionResponsePersonTargetAssociation]
(
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldPersonId [NVARCHAR](32) NOT NULL,
       OldSourceSystemDescriptorId [INT] NOT NULL,
       OldSourceSystemDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldSourceSystemDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       OldSurveyResponseIdentifier [NVARCHAR](120) NOT NULL,
       OldSurveySectionTitle [NVARCHAR](255) NOT NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewPersonId [NVARCHAR](32) NULL,
       NewSourceSystemDescriptorId [INT] NULL,
       NewSourceSystemDescriptorNamespace [NVARCHAR](255) NULL,
       NewSourceSystemDescriptorCodeValue [NVARCHAR](50) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       NewSurveyResponseIdentifier [NVARCHAR](120) NULL,
       NewSurveySectionTitle [NVARCHAR](255) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SurveySectionResponsePersonTargetAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[SurveySectionResponseStaffTargetAssociation]'))
CREATE TABLE [tracked_changes_edfi].[SurveySectionResponseStaffTargetAssociation]
(
       OldNamespace [NVARCHAR](255) NOT NULL,
       OldStaffUSI [INT] NOT NULL,
       OldStaffUniqueId [NVARCHAR](32) NOT NULL,
       OldSurveyIdentifier [NVARCHAR](120) NOT NULL,
       OldSurveyResponseIdentifier [NVARCHAR](120) NOT NULL,
       OldSurveySectionTitle [NVARCHAR](255) NOT NULL,
       NewNamespace [NVARCHAR](255) NULL,
       NewStaffUSI [INT] NULL,
       NewStaffUniqueId [NVARCHAR](32) NULL,
       NewSurveyIdentifier [NVARCHAR](120) NULL,
       NewSurveyResponseIdentifier [NVARCHAR](120) NULL,
       NewSurveySectionTitle [NVARCHAR](255) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_SurveySectionResponseStaffTargetAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
