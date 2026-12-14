-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.

ALTER TABLE [edfi].[AcademicWeek] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[AccountabilityRating] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[ApplicantProfile] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Application] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[ApplicationEvent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Assessment] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[AssessmentAdministration] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[AssessmentAdministrationParticipation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[AssessmentBatteryPart] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[AssessmentItem] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[AssessmentScoreRangeLearningStandard] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[BalanceSheetDimension] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[BellSchedule] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Calendar] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[CalendarDate] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Candidate] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[CandidateEducatorPreparationProgramAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[CandidateIdentificationCode] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[CandidateRelationshipToStaffAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Certification] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[CertificationExam] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[CertificationExamResult] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[ChartOfAccount] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[ClassPeriod] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Cohort] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[CommunityProviderLicense] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[CompetencyObjective] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Contact] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[ContactIdentificationCode] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Course] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[CourseOffering] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[CourseTranscript] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Credential] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[CredentialEvent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[CrisisEvent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Descriptor] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[DescriptorMapping] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[DisciplineAction] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[DisciplineIncident] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[EducationContent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[EducationOrganization] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[EducationOrganizationIdentificationCode] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[EducationOrganizationInterventionPrescriptionAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[EducationOrganizationNetworkAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[EducationOrganizationPeerAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[EducatorPreparationProgram] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Evaluation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[EvaluationElement] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[EvaluationElementRating] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[EvaluationObjective] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[EvaluationObjectiveRating] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[EvaluationRating] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[EvaluationRubricDimension] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[FeederSchoolAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[FieldworkExperience] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[FieldworkExperienceSectionAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[FinancialAid] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[FunctionDimension] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[FundDimension] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[GeneralStudentProgramAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Goal] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Grade] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[GradebookEntry] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[GradingPeriod] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[GraduationPlan] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[IDEAEvent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Intervention] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[InterventionPrescription] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[InterventionStudy] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[LearningStandard] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[LearningStandardEquivalenceAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[LocalAccount] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[LocalActual] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[LocalBudget] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[LocalContractedStaff] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[LocalEncumbrance] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[LocalPayroll] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Location] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[ObjectDimension] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[ObjectiveAssessment] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[OpenStaffPosition] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[OpenStaffPositionEvent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[OperationalUnitDimension] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Path] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[PathMilestone] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[PathPhase] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[PerformanceEvaluation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[PerformanceEvaluationRating] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Person] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[PostSecondaryEvent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[ProfessionalDevelopmentEvent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[ProfessionalDevelopmentEventAttendance] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Program] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[ProgramDimension] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[ProgramEvaluation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[ProgramEvaluationElement] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[ProgramEvaluationObjective] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[ProjectDimension] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[QuantitativeMeasure] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[QuantitativeMeasureScore] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[RecruitmentEvent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[RecruitmentEventAttendance] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[ReportCard] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[RestraintEvent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[RubricDimension] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SchoolYearType] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Section] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SectionAttendanceTakenEvent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Session] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SourceDimension] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Staff] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StaffAbsenceEvent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StaffCohortAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StaffDemographic] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StaffDirectory] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StaffDisciplineIncidentAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StaffEducationOrganizationAssignmentAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StaffEducationOrganizationEmploymentAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StaffEducatorPreparationProgramAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StaffIdentificationCode] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StaffLeave] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StaffProgramAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StaffSchoolAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StaffSectionAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Student] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentAcademicRecord] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentAssessment] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentAssessmentEducationOrganizationAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentAssessmentRegistration] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentAssessmentRegistrationBatteryPartAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentCohortAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentCompetencyObjective] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentContactAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentDemographic] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentDirectory] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentDisciplineIncidentBehaviorAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentDisciplineIncidentNonOffenderAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentEducationOrganizationAssessmentAccommodation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentEducationOrganizationAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentEducationOrganizationResponsibilityAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentGradebookEntry] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentGraduationPlan] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentHealth] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentIdentificationCode] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentIEP] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentIEPGoal] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentIEPResponsibleContactAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentIEPServiceDelivery] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentIEPServicePrescription] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentInterventionAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentInterventionAttendanceEvent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentPath] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentPathMilestoneStatus] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentPathPhaseStatus] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentProgramAttendanceEvent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentProgramEvaluation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentSchoolAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentSchoolAttendanceEvent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentSectionAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentSectionAttendanceEvent] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentSpecialEducationProgramEligibilityAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[StudentTransportation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[Survey] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SurveyCourseAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SurveyProgramAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SurveyQuestion] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SurveyQuestionResponse] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SurveyResponse] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SurveyResponseEducationOrganizationTargetAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SurveyResponsePersonTargetAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SurveyResponseStaffTargetAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SurveySection] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SurveySectionAggregateResponse] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SurveySectionAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SurveySectionResponse] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SurveySectionResponseEducationOrganizationTargetAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SurveySectionResponsePersonTargetAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

ALTER TABLE [edfi].[SurveySectionResponseStaffTargetAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;

