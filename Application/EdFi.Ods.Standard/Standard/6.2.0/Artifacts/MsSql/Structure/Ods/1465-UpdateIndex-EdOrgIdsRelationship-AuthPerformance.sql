-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.


DROP INDEX IF EXISTS IX_AcademicWeek_SchoolId ON [edfi].[AcademicWeek];
CREATE INDEX IX_AcademicWeek_SchoolId ON [edfi].[AcademicWeek](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_AccountabilityRating_EducationOrganizationId ON [edfi].[AccountabilityRating];
CREATE INDEX IX_AccountabilityRating_EducationOrganizationId ON [edfi].[AccountabilityRating](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_Application_EducationOrganizationId ON [edfi].[Application];
CREATE INDEX IX_Application_EducationOrganizationId ON [edfi].[Application](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_ApplicationEvent_EducationOrganizationId ON [edfi].[ApplicationEvent];
CREATE INDEX IX_ApplicationEvent_EducationOrganizationId ON [edfi].[ApplicationEvent](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_Assessment_EducationOrganizationId ON [edfi].[Assessment];
CREATE INDEX IX_Assessment_EducationOrganizationId ON [edfi].[Assessment](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_AssessmentAdministrationParticipation_AssigningEducationOrganizationId ON [edfi].[AssessmentAdministrationParticipation];
CREATE INDEX IX_AssessmentAdministrationParticipation_AssigningEducationOrganizationId ON [edfi].[AssessmentAdministrationParticipation](AssigningEducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_BellSchedule_SchoolId ON [edfi].[BellSchedule];
CREATE INDEX IX_BellSchedule_SchoolId ON [edfi].[BellSchedule](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_Calendar_SchoolId ON [edfi].[Calendar];
CREATE INDEX IX_Calendar_SchoolId ON [edfi].[Calendar](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_CalendarDate_SchoolId ON [edfi].[CalendarDate];
CREATE INDEX IX_CalendarDate_SchoolId ON [edfi].[CalendarDate](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_CandidateEducatorPreparationProgramAssociation_EducationOrganizationId ON [edfi].[CandidateEducatorPreparationProgramAssociation];
CREATE INDEX IX_CandidateEducatorPreparationProgramAssociation_EducationOrganizationId ON [edfi].[CandidateEducatorPreparationProgramAssociation](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_CandidateIdentificationCode_EducationOrganizationId ON [edfi].[CandidateIdentificationCode];
CREATE INDEX IX_CandidateIdentificationCode_EducationOrganizationId ON [edfi].[CandidateIdentificationCode](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_CandidateRelationshipToStaffAssociation_StaffUSI' AND object_id = OBJECT_ID('edfi.CandidateRelationshipToStaffAssociation')) 
BEGIN
    CREATE INDEX IX_CandidateRelationshipToStaffAssociation_StaffUSI ON [edfi].[CandidateRelationshipToStaffAssociation](StaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_Certification_EducationOrganizationId ON [edfi].[Certification];
CREATE INDEX IX_Certification_EducationOrganizationId ON [edfi].[Certification](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_CertificationExam_EducationOrganizationId ON [edfi].[CertificationExam];
CREATE INDEX IX_CertificationExam_EducationOrganizationId ON [edfi].[CertificationExam](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_CertificationExamResult_CertificationExamStudentUSI' AND object_id = OBJECT_ID('edfi.CertificationExamResult')) 
BEGIN
    CREATE INDEX IX_CertificationExamResult_CertificationExamStudentUSI ON [edfi].[CertificationExamResult](CertificationExamStudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_ChartOfAccount_EducationOrganizationId ON [edfi].[ChartOfAccount];
CREATE INDEX IX_ChartOfAccount_EducationOrganizationId ON [edfi].[ChartOfAccount](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_ClassPeriod_SchoolId ON [edfi].[ClassPeriod];
CREATE INDEX IX_ClassPeriod_SchoolId ON [edfi].[ClassPeriod](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_Cohort_EducationOrganizationId ON [edfi].[Cohort];
CREATE INDEX IX_Cohort_EducationOrganizationId ON [edfi].[Cohort](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_CommunityProviderLicense_CommunityProviderId ON [edfi].[CommunityProviderLicense];
CREATE INDEX IX_CommunityProviderLicense_CommunityProviderId ON [edfi].[CommunityProviderLicense](CommunityProviderId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_CompetencyObjective_EducationOrganizationId ON [edfi].[CompetencyObjective];
CREATE INDEX IX_CompetencyObjective_EducationOrganizationId ON [edfi].[CompetencyObjective](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_Contact_ContactUSI' AND object_id = OBJECT_ID('edfi.Contact')) 
BEGIN
    CREATE INDEX IX_Contact_ContactUSI ON [edfi].[Contact](ContactUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_ContactIdentificationCode_EducationOrganizationId ON [edfi].[ContactIdentificationCode];
CREATE INDEX IX_ContactIdentificationCode_EducationOrganizationId ON [edfi].[ContactIdentificationCode](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_ContactIdentificationCode_ContactUSI' AND object_id = OBJECT_ID('edfi.ContactIdentificationCode')) 
BEGIN
    CREATE INDEX IX_ContactIdentificationCode_ContactUSI ON [edfi].[ContactIdentificationCode](ContactUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_Course_EducationOrganizationId ON [edfi].[Course];
CREATE INDEX IX_Course_EducationOrganizationId ON [edfi].[Course](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_CourseOffering_SchoolId ON [edfi].[CourseOffering];
CREATE INDEX IX_CourseOffering_SchoolId ON [edfi].[CourseOffering](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_CourseOffering_EducationOrganizationId ON [edfi].[CourseOffering];
CREATE INDEX IX_CourseOffering_EducationOrganizationId ON [edfi].[CourseOffering](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_CourseTranscript_EducationOrganizationId ON [edfi].[CourseTranscript];
CREATE INDEX IX_CourseTranscript_EducationOrganizationId ON [edfi].[CourseTranscript](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_CourseTranscript_StudentUSI' AND object_id = OBJECT_ID('edfi.CourseTranscript')) 
BEGIN
    CREATE INDEX IX_CourseTranscript_StudentUSI ON [edfi].[CourseTranscript](StudentUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_CourseTranscript_ResponsibleTeacherStaffUSI' AND object_id = OBJECT_ID('edfi.CourseTranscript')) 
BEGIN
    CREATE INDEX IX_CourseTranscript_ResponsibleTeacherStaffUSI ON [edfi].[CourseTranscript](ResponsibleTeacherStaffUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_DisciplineAction_StudentUSI' AND object_id = OBJECT_ID('edfi.DisciplineAction')) 
BEGIN
    CREATE INDEX IX_DisciplineAction_StudentUSI ON [edfi].[DisciplineAction](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_DisciplineIncident_SchoolId ON [edfi].[DisciplineIncident];
CREATE INDEX IX_DisciplineIncident_SchoolId ON [edfi].[DisciplineIncident](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_EducationOrganization_EducationOrganizationId ON [edfi].[EducationOrganization];
CREATE INDEX IX_EducationOrganization_EducationOrganizationId ON [edfi].[EducationOrganization](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_EducationOrganizationIdentificationCode_EducationOrganizationId ON [edfi].[EducationOrganizationIdentificationCode];
CREATE INDEX IX_EducationOrganizationIdentificationCode_EducationOrganizationId ON [edfi].[EducationOrganizationIdentificationCode](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_EducationOrganizationInterventionPrescriptionAssociation_EducationOrganizationId ON [edfi].[EducationOrganizationInterventionPrescriptionAssociation];
CREATE INDEX IX_EducationOrganizationInterventionPrescriptionAssociation_EducationOrganizationId ON [edfi].[EducationOrganizationInterventionPrescriptionAssociation](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_EducationOrganizationNetworkAssociation_EducationOrganizationNetworkId ON [edfi].[EducationOrganizationNetworkAssociation];
CREATE INDEX IX_EducationOrganizationNetworkAssociation_EducationOrganizationNetworkId ON [edfi].[EducationOrganizationNetworkAssociation](EducationOrganizationNetworkId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_EducationOrganizationPeerAssociation_EducationOrganizationId ON [edfi].[EducationOrganizationPeerAssociation];
CREATE INDEX IX_EducationOrganizationPeerAssociation_EducationOrganizationId ON [edfi].[EducationOrganizationPeerAssociation](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_EducatorPreparationProgram_EducationOrganizationId ON [edfi].[EducatorPreparationProgram];
CREATE INDEX IX_EducatorPreparationProgram_EducationOrganizationId ON [edfi].[EducatorPreparationProgram](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_Evaluation_EducationOrganizationId ON [edfi].[Evaluation];
CREATE INDEX IX_Evaluation_EducationOrganizationId ON [edfi].[Evaluation](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_EvaluationElement_EducationOrganizationId ON [edfi].[EvaluationElement];
CREATE INDEX IX_EvaluationElement_EducationOrganizationId ON [edfi].[EvaluationElement](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_EvaluationElementRating_EducationOrganizationId ON [edfi].[EvaluationElementRating];
CREATE INDEX IX_EvaluationElementRating_EducationOrganizationId ON [edfi].[EvaluationElementRating](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_EvaluationObjective_EducationOrganizationId ON [edfi].[EvaluationObjective];
CREATE INDEX IX_EvaluationObjective_EducationOrganizationId ON [edfi].[EvaluationObjective](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_EvaluationObjectiveRating_EducationOrganizationId ON [edfi].[EvaluationObjectiveRating];
CREATE INDEX IX_EvaluationObjectiveRating_EducationOrganizationId ON [edfi].[EvaluationObjectiveRating](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_EvaluationRating_EducationOrganizationId ON [edfi].[EvaluationRating];
CREATE INDEX IX_EvaluationRating_EducationOrganizationId ON [edfi].[EvaluationRating](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_EvaluationRating_SchoolId ON [edfi].[EvaluationRating];
CREATE INDEX IX_EvaluationRating_SchoolId ON [edfi].[EvaluationRating](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_EvaluationRubricDimension_ProgramEducationOrganizationId ON [edfi].[EvaluationRubricDimension];
CREATE INDEX IX_EvaluationRubricDimension_ProgramEducationOrganizationId ON [edfi].[EvaluationRubricDimension](ProgramEducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_FeederSchoolAssociation_SchoolId ON [edfi].[FeederSchoolAssociation];
CREATE INDEX IX_FeederSchoolAssociation_SchoolId ON [edfi].[FeederSchoolAssociation](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_FieldworkExperience_EducationOrganizationId ON [edfi].[FieldworkExperience];
CREATE INDEX IX_FieldworkExperience_EducationOrganizationId ON [edfi].[FieldworkExperience](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_FieldworkExperience_SchoolId ON [edfi].[FieldworkExperience];
CREATE INDEX IX_FieldworkExperience_SchoolId ON [edfi].[FieldworkExperience](SchoolId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_FieldworkExperience_StudentUSI' AND object_id = OBJECT_ID('edfi.FieldworkExperience')) 
BEGIN
    CREATE INDEX IX_FieldworkExperience_StudentUSI ON [edfi].[FieldworkExperience](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_FieldworkExperienceSectionAssociation_SchoolId ON [edfi].[FieldworkExperienceSectionAssociation];
CREATE INDEX IX_FieldworkExperienceSectionAssociation_SchoolId ON [edfi].[FieldworkExperienceSectionAssociation](SchoolId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_FieldworkExperienceSectionAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.FieldworkExperienceSectionAssociation')) 
BEGIN
    CREATE INDEX IX_FieldworkExperienceSectionAssociation_StudentUSI ON [edfi].[FieldworkExperienceSectionAssociation](StudentUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_FinancialAid_StudentUSI' AND object_id = OBJECT_ID('edfi.FinancialAid')) 
BEGIN
    CREATE INDEX IX_FinancialAid_StudentUSI ON [edfi].[FinancialAid](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_GeneralStudentProgramAssociation_EducationOrganizationId ON [edfi].[GeneralStudentProgramAssociation];
CREATE INDEX IX_GeneralStudentProgramAssociation_EducationOrganizationId ON [edfi].[GeneralStudentProgramAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_GeneralStudentProgramAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.GeneralStudentProgramAssociation')) 
BEGIN
    CREATE INDEX IX_GeneralStudentProgramAssociation_StudentUSI ON [edfi].[GeneralStudentProgramAssociation](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_Goal_EducationOrganizationId ON [edfi].[Goal];
CREATE INDEX IX_Goal_EducationOrganizationId ON [edfi].[Goal](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_Grade_SchoolId ON [edfi].[Grade];
CREATE INDEX IX_Grade_SchoolId ON [edfi].[Grade](SchoolId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_Grade_StudentUSI' AND object_id = OBJECT_ID('edfi.Grade')) 
BEGIN
    CREATE INDEX IX_Grade_StudentUSI ON [edfi].[Grade](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_GradebookEntry_SchoolId ON [edfi].[GradebookEntry];
CREATE INDEX IX_GradebookEntry_SchoolId ON [edfi].[GradebookEntry](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_GradingPeriod_SchoolId ON [edfi].[GradingPeriod];
CREATE INDEX IX_GradingPeriod_SchoolId ON [edfi].[GradingPeriod](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_GraduationPlan_EducationOrganizationId ON [edfi].[GraduationPlan];
CREATE INDEX IX_GraduationPlan_EducationOrganizationId ON [edfi].[GraduationPlan](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_IDEAEvent_EducationOrganizationId ON [edfi].[IDEAEvent];
CREATE INDEX IX_IDEAEvent_EducationOrganizationId ON [edfi].[IDEAEvent](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_IDEAEvent_StudentUSI' AND object_id = OBJECT_ID('edfi.IDEAEvent')) 
BEGIN
    CREATE INDEX IX_IDEAEvent_StudentUSI ON [edfi].[IDEAEvent](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_Intervention_EducationOrganizationId ON [edfi].[Intervention];
CREATE INDEX IX_Intervention_EducationOrganizationId ON [edfi].[Intervention](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_InterventionPrescription_EducationOrganizationId ON [edfi].[InterventionPrescription];
CREATE INDEX IX_InterventionPrescription_EducationOrganizationId ON [edfi].[InterventionPrescription](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_InterventionStudy_EducationOrganizationId ON [edfi].[InterventionStudy];
CREATE INDEX IX_InterventionStudy_EducationOrganizationId ON [edfi].[InterventionStudy](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_LocalAccount_EducationOrganizationId ON [edfi].[LocalAccount];
CREATE INDEX IX_LocalAccount_EducationOrganizationId ON [edfi].[LocalAccount](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_LocalActual_EducationOrganizationId ON [edfi].[LocalActual];
CREATE INDEX IX_LocalActual_EducationOrganizationId ON [edfi].[LocalActual](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_LocalBudget_EducationOrganizationId ON [edfi].[LocalBudget];
CREATE INDEX IX_LocalBudget_EducationOrganizationId ON [edfi].[LocalBudget](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_LocalContractedStaff_EducationOrganizationId ON [edfi].[LocalContractedStaff];
CREATE INDEX IX_LocalContractedStaff_EducationOrganizationId ON [edfi].[LocalContractedStaff](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_LocalContractedStaff_StaffUSI' AND object_id = OBJECT_ID('edfi.LocalContractedStaff')) 
BEGIN
    CREATE INDEX IX_LocalContractedStaff_StaffUSI ON [edfi].[LocalContractedStaff](StaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_LocalEncumbrance_EducationOrganizationId ON [edfi].[LocalEncumbrance];
CREATE INDEX IX_LocalEncumbrance_EducationOrganizationId ON [edfi].[LocalEncumbrance](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_LocalPayroll_EducationOrganizationId ON [edfi].[LocalPayroll];
CREATE INDEX IX_LocalPayroll_EducationOrganizationId ON [edfi].[LocalPayroll](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_LocalPayroll_StaffUSI' AND object_id = OBJECT_ID('edfi.LocalPayroll')) 
BEGIN
    CREATE INDEX IX_LocalPayroll_StaffUSI ON [edfi].[LocalPayroll](StaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_Location_SchoolId ON [edfi].[Location];
CREATE INDEX IX_Location_SchoolId ON [edfi].[Location](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_OpenStaffPosition_EducationOrganizationId ON [edfi].[OpenStaffPosition];
CREATE INDEX IX_OpenStaffPosition_EducationOrganizationId ON [edfi].[OpenStaffPosition](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_OpenStaffPositionEvent_EducationOrganizationId ON [edfi].[OpenStaffPositionEvent];
CREATE INDEX IX_OpenStaffPositionEvent_EducationOrganizationId ON [edfi].[OpenStaffPositionEvent](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_Path_EducationOrganizationId ON [edfi].[Path];
CREATE INDEX IX_Path_EducationOrganizationId ON [edfi].[Path](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_PathPhase_EducationOrganizationId ON [edfi].[PathPhase];
CREATE INDEX IX_PathPhase_EducationOrganizationId ON [edfi].[PathPhase](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_PerformanceEvaluation_EducationOrganizationId ON [edfi].[PerformanceEvaluation];
CREATE INDEX IX_PerformanceEvaluation_EducationOrganizationId ON [edfi].[PerformanceEvaluation](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_PerformanceEvaluationRating_EducationOrganizationId ON [edfi].[PerformanceEvaluationRating];
CREATE INDEX IX_PerformanceEvaluationRating_EducationOrganizationId ON [edfi].[PerformanceEvaluationRating](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_PostSecondaryEvent_PostSecondaryInstitutionId ON [edfi].[PostSecondaryEvent];
CREATE INDEX IX_PostSecondaryEvent_PostSecondaryInstitutionId ON [edfi].[PostSecondaryEvent](PostSecondaryInstitutionId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_PostSecondaryEvent_StudentUSI' AND object_id = OBJECT_ID('edfi.PostSecondaryEvent')) 
BEGIN
    CREATE INDEX IX_PostSecondaryEvent_StudentUSI ON [edfi].[PostSecondaryEvent](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_Program_EducationOrganizationId ON [edfi].[Program];
CREATE INDEX IX_Program_EducationOrganizationId ON [edfi].[Program](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_ProgramEvaluationElement_ProgramEducationOrganizationId ON [edfi].[ProgramEvaluationElement];
CREATE INDEX IX_ProgramEvaluationElement_ProgramEducationOrganizationId ON [edfi].[ProgramEvaluationElement](ProgramEducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_ProgramEvaluationObjective_ProgramEducationOrganizationId ON [edfi].[ProgramEvaluationObjective];
CREATE INDEX IX_ProgramEvaluationObjective_ProgramEducationOrganizationId ON [edfi].[ProgramEvaluationObjective](ProgramEducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_QuantitativeMeasure_EducationOrganizationId ON [edfi].[QuantitativeMeasure];
CREATE INDEX IX_QuantitativeMeasure_EducationOrganizationId ON [edfi].[QuantitativeMeasure](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_QuantitativeMeasureScore_EducationOrganizationId ON [edfi].[QuantitativeMeasureScore];
CREATE INDEX IX_QuantitativeMeasureScore_EducationOrganizationId ON [edfi].[QuantitativeMeasureScore](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_RecruitmentEvent_EducationOrganizationId ON [edfi].[RecruitmentEvent];
CREATE INDEX IX_RecruitmentEvent_EducationOrganizationId ON [edfi].[RecruitmentEvent](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_RecruitmentEventAttendance_EducationOrganizationId ON [edfi].[RecruitmentEventAttendance];
CREATE INDEX IX_RecruitmentEventAttendance_EducationOrganizationId ON [edfi].[RecruitmentEventAttendance](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_ReportCard_EducationOrganizationId ON [edfi].[ReportCard];
CREATE INDEX IX_ReportCard_EducationOrganizationId ON [edfi].[ReportCard](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_ReportCard_StudentUSI' AND object_id = OBJECT_ID('edfi.ReportCard')) 
BEGIN
    CREATE INDEX IX_ReportCard_StudentUSI ON [edfi].[ReportCard](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_RestraintEvent_SchoolId ON [edfi].[RestraintEvent];
CREATE INDEX IX_RestraintEvent_SchoolId ON [edfi].[RestraintEvent](SchoolId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_RestraintEvent_StudentUSI' AND object_id = OBJECT_ID('edfi.RestraintEvent')) 
BEGIN
    CREATE INDEX IX_RestraintEvent_StudentUSI ON [edfi].[RestraintEvent](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_RubricDimension_EducationOrganizationId ON [edfi].[RubricDimension];
CREATE INDEX IX_RubricDimension_EducationOrganizationId ON [edfi].[RubricDimension](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_Section_SchoolId ON [edfi].[Section];
CREATE INDEX IX_Section_SchoolId ON [edfi].[Section](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_SectionAttendanceTakenEvent_SchoolId ON [edfi].[SectionAttendanceTakenEvent];
CREATE INDEX IX_SectionAttendanceTakenEvent_SchoolId ON [edfi].[SectionAttendanceTakenEvent](SchoolId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_SectionAttendanceTakenEvent_StaffUSI' AND object_id = OBJECT_ID('edfi.SectionAttendanceTakenEvent')) 
BEGIN
    CREATE INDEX IX_SectionAttendanceTakenEvent_StaffUSI ON [edfi].[SectionAttendanceTakenEvent](StaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_Session_SchoolId ON [edfi].[Session];
CREATE INDEX IX_Session_SchoolId ON [edfi].[Session](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_Staff_EducationOrganizationId ON [edfi].[Staff];
CREATE INDEX IX_Staff_EducationOrganizationId ON [edfi].[Staff](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_Staff_StaffUSI' AND object_id = OBJECT_ID('edfi.Staff')) 
BEGIN
    CREATE INDEX IX_Staff_StaffUSI ON [edfi].[Staff](StaffUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StaffAbsenceEvent_StaffUSI' AND object_id = OBJECT_ID('edfi.StaffAbsenceEvent')) 
BEGIN
    CREATE INDEX IX_StaffAbsenceEvent_StaffUSI ON [edfi].[StaffAbsenceEvent](StaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StaffCohortAssociation_EducationOrganizationId ON [edfi].[StaffCohortAssociation];
CREATE INDEX IX_StaffCohortAssociation_EducationOrganizationId ON [edfi].[StaffCohortAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StaffCohortAssociation_StaffUSI' AND object_id = OBJECT_ID('edfi.StaffCohortAssociation')) 
BEGIN
    CREATE INDEX IX_StaffCohortAssociation_StaffUSI ON [edfi].[StaffCohortAssociation](StaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StaffDemographic_EducationOrganizationId ON [edfi].[StaffDemographic];
CREATE INDEX IX_StaffDemographic_EducationOrganizationId ON [edfi].[StaffDemographic](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StaffDemographic_StaffUSI' AND object_id = OBJECT_ID('edfi.StaffDemographic')) 
BEGIN
    CREATE INDEX IX_StaffDemographic_StaffUSI ON [edfi].[StaffDemographic](StaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StaffDirectory_EducationOrganizationId ON [edfi].[StaffDirectory];
CREATE INDEX IX_StaffDirectory_EducationOrganizationId ON [edfi].[StaffDirectory](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StaffDirectory_StaffUSI' AND object_id = OBJECT_ID('edfi.StaffDirectory')) 
BEGIN
    CREATE INDEX IX_StaffDirectory_StaffUSI ON [edfi].[StaffDirectory](StaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StaffDisciplineIncidentAssociation_SchoolId ON [edfi].[StaffDisciplineIncidentAssociation];
CREATE INDEX IX_StaffDisciplineIncidentAssociation_SchoolId ON [edfi].[StaffDisciplineIncidentAssociation](SchoolId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StaffDisciplineIncidentAssociation_StaffUSI' AND object_id = OBJECT_ID('edfi.StaffDisciplineIncidentAssociation')) 
BEGIN
    CREATE INDEX IX_StaffDisciplineIncidentAssociation_StaffUSI ON [edfi].[StaffDisciplineIncidentAssociation](StaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StaffEducationOrganizationAssignmentAssociation_EducationOrganizationId ON [edfi].[StaffEducationOrganizationAssignmentAssociation];
CREATE INDEX IX_StaffEducationOrganizationAssignmentAssociation_EducationOrganizationId ON [edfi].[StaffEducationOrganizationAssignmentAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StaffEducationOrganizationAssignmentAssociation_StaffUSI' AND object_id = OBJECT_ID('edfi.StaffEducationOrganizationAssignmentAssociation')) 
BEGIN
    CREATE INDEX IX_StaffEducationOrganizationAssignmentAssociation_StaffUSI ON [edfi].[StaffEducationOrganizationAssignmentAssociation](StaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StaffEducationOrganizationEmploymentAssociation_EducationOrganizationId ON [edfi].[StaffEducationOrganizationEmploymentAssociation];
CREATE INDEX IX_StaffEducationOrganizationEmploymentAssociation_EducationOrganizationId ON [edfi].[StaffEducationOrganizationEmploymentAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StaffEducationOrganizationEmploymentAssociation_StaffUSI' AND object_id = OBJECT_ID('edfi.StaffEducationOrganizationEmploymentAssociation')) 
BEGIN
    CREATE INDEX IX_StaffEducationOrganizationEmploymentAssociation_StaffUSI ON [edfi].[StaffEducationOrganizationEmploymentAssociation](StaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StaffEducatorPreparationProgramAssociation_EducationOrganizationId ON [edfi].[StaffEducatorPreparationProgramAssociation];
CREATE INDEX IX_StaffEducatorPreparationProgramAssociation_EducationOrganizationId ON [edfi].[StaffEducatorPreparationProgramAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StaffEducatorPreparationProgramAssociation_StaffUSI' AND object_id = OBJECT_ID('edfi.StaffEducatorPreparationProgramAssociation')) 
BEGIN
    CREATE INDEX IX_StaffEducatorPreparationProgramAssociation_StaffUSI ON [edfi].[StaffEducatorPreparationProgramAssociation](StaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StaffIdentificationCode_EducationOrganizationId ON [edfi].[StaffIdentificationCode];
CREATE INDEX IX_StaffIdentificationCode_EducationOrganizationId ON [edfi].[StaffIdentificationCode](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StaffIdentificationCode_StaffUSI' AND object_id = OBJECT_ID('edfi.StaffIdentificationCode')) 
BEGIN
    CREATE INDEX IX_StaffIdentificationCode_StaffUSI ON [edfi].[StaffIdentificationCode](StaffUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StaffLeave_StaffUSI' AND object_id = OBJECT_ID('edfi.StaffLeave')) 
BEGIN
    CREATE INDEX IX_StaffLeave_StaffUSI ON [edfi].[StaffLeave](StaffUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StaffProgramAssociation_StaffUSI' AND object_id = OBJECT_ID('edfi.StaffProgramAssociation')) 
BEGIN
    CREATE INDEX IX_StaffProgramAssociation_StaffUSI ON [edfi].[StaffProgramAssociation](StaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StaffSchoolAssociation_SchoolId ON [edfi].[StaffSchoolAssociation];
CREATE INDEX IX_StaffSchoolAssociation_SchoolId ON [edfi].[StaffSchoolAssociation](SchoolId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StaffSchoolAssociation_StaffUSI' AND object_id = OBJECT_ID('edfi.StaffSchoolAssociation')) 
BEGIN
    CREATE INDEX IX_StaffSchoolAssociation_StaffUSI ON [edfi].[StaffSchoolAssociation](StaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StaffSectionAssociation_SchoolId ON [edfi].[StaffSectionAssociation];
CREATE INDEX IX_StaffSectionAssociation_SchoolId ON [edfi].[StaffSectionAssociation](SchoolId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StaffSectionAssociation_StaffUSI' AND object_id = OBJECT_ID('edfi.StaffSectionAssociation')) 
BEGIN
    CREATE INDEX IX_StaffSectionAssociation_StaffUSI ON [edfi].[StaffSectionAssociation](StaffUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_Student_StudentUSI' AND object_id = OBJECT_ID('edfi.Student')) 
BEGIN
    CREATE INDEX IX_Student_StudentUSI ON [edfi].[Student](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentAcademicRecord_EducationOrganizationId ON [edfi].[StudentAcademicRecord];
CREATE INDEX IX_StudentAcademicRecord_EducationOrganizationId ON [edfi].[StudentAcademicRecord](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentAcademicRecord_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentAcademicRecord')) 
BEGIN
    CREATE INDEX IX_StudentAcademicRecord_StudentUSI ON [edfi].[StudentAcademicRecord](StudentUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentAssessment_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentAssessment')) 
BEGIN
    CREATE INDEX IX_StudentAssessment_StudentUSI ON [edfi].[StudentAssessment](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentAssessmentEducationOrganizationAssociation_EducationOrganizationId ON [edfi].[StudentAssessmentEducationOrganizationAssociation];
CREATE INDEX IX_StudentAssessmentEducationOrganizationAssociation_EducationOrganizationId ON [edfi].[StudentAssessmentEducationOrganizationAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentAssessmentEducationOrganizationAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentAssessmentEducationOrganizationAssociation')) 
BEGIN
    CREATE INDEX IX_StudentAssessmentEducationOrganizationAssociation_StudentUSI ON [edfi].[StudentAssessmentEducationOrganizationAssociation](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentAssessmentRegistration_AssigningEducationOrganizationId ON [edfi].[StudentAssessmentRegistration];
CREATE INDEX IX_StudentAssessmentRegistration_AssigningEducationOrganizationId ON [edfi].[StudentAssessmentRegistration](AssigningEducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_StudentAssessmentRegistration_EducationOrganizationId ON [edfi].[StudentAssessmentRegistration];
CREATE INDEX IX_StudentAssessmentRegistration_EducationOrganizationId ON [edfi].[StudentAssessmentRegistration](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_StudentAssessmentRegistration_SchoolId ON [edfi].[StudentAssessmentRegistration];
CREATE INDEX IX_StudentAssessmentRegistration_SchoolId ON [edfi].[StudentAssessmentRegistration](SchoolId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentAssessmentRegistration_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentAssessmentRegistration')) 
BEGIN
    CREATE INDEX IX_StudentAssessmentRegistration_StudentUSI ON [edfi].[StudentAssessmentRegistration](StudentUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentAssessmentRegistration_ScheduledStudentUSI' AND object_id = OBJECT_ID('edfi.StudentAssessmentRegistration')) 
BEGIN
    CREATE INDEX IX_StudentAssessmentRegistration_ScheduledStudentUSI ON [edfi].[StudentAssessmentRegistration](ScheduledStudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentAssessmentRegistrationBatteryPartAssociation_AssigningEducationOrganizationId ON [edfi].[StudentAssessmentRegistrationBatteryPartAssociation];
CREATE INDEX IX_StudentAssessmentRegistrationBatteryPartAssociation_AssigningEducationOrganizationId ON [edfi].[StudentAssessmentRegistrationBatteryPartAssociation](AssigningEducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_StudentAssessmentRegistrationBatteryPartAssociation_EducationOrganizationId ON [edfi].[StudentAssessmentRegistrationBatteryPartAssociation];
CREATE INDEX IX_StudentAssessmentRegistrationBatteryPartAssociation_EducationOrganizationId ON [edfi].[StudentAssessmentRegistrationBatteryPartAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentAssessmentRegistrationBatteryPartAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentAssessmentRegistrationBatteryPartAssociation')) 
BEGIN
    CREATE INDEX IX_StudentAssessmentRegistrationBatteryPartAssociation_StudentUSI ON [edfi].[StudentAssessmentRegistrationBatteryPartAssociation](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentCohortAssociation_EducationOrganizationId ON [edfi].[StudentCohortAssociation];
CREATE INDEX IX_StudentCohortAssociation_EducationOrganizationId ON [edfi].[StudentCohortAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentCohortAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentCohortAssociation')) 
BEGIN
    CREATE INDEX IX_StudentCohortAssociation_StudentUSI ON [edfi].[StudentCohortAssociation](StudentUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentCompetencyObjective_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentCompetencyObjective')) 
BEGIN
    CREATE INDEX IX_StudentCompetencyObjective_StudentUSI ON [edfi].[StudentCompetencyObjective](StudentUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentContactAssociation_ContactUSI' AND object_id = OBJECT_ID('edfi.StudentContactAssociation')) 
BEGIN
    CREATE INDEX IX_StudentContactAssociation_ContactUSI ON [edfi].[StudentContactAssociation](ContactUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentContactAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentContactAssociation')) 
BEGIN
    CREATE INDEX IX_StudentContactAssociation_StudentUSI ON [edfi].[StudentContactAssociation](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentDemographic_EducationOrganizationId ON [edfi].[StudentDemographic];
CREATE INDEX IX_StudentDemographic_EducationOrganizationId ON [edfi].[StudentDemographic](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentDemographic_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentDemographic')) 
BEGIN
    CREATE INDEX IX_StudentDemographic_StudentUSI ON [edfi].[StudentDemographic](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentDirectory_EducationOrganizationId ON [edfi].[StudentDirectory];
CREATE INDEX IX_StudentDirectory_EducationOrganizationId ON [edfi].[StudentDirectory](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentDirectory_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentDirectory')) 
BEGIN
    CREATE INDEX IX_StudentDirectory_StudentUSI ON [edfi].[StudentDirectory](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentDisciplineIncidentBehaviorAssociation_SchoolId ON [edfi].[StudentDisciplineIncidentBehaviorAssociation];
CREATE INDEX IX_StudentDisciplineIncidentBehaviorAssociation_SchoolId ON [edfi].[StudentDisciplineIncidentBehaviorAssociation](SchoolId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentDisciplineIncidentBehaviorAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentDisciplineIncidentBehaviorAssociation')) 
BEGIN
    CREATE INDEX IX_StudentDisciplineIncidentBehaviorAssociation_StudentUSI ON [edfi].[StudentDisciplineIncidentBehaviorAssociation](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentDisciplineIncidentNonOffenderAssociation_SchoolId ON [edfi].[StudentDisciplineIncidentNonOffenderAssociation];
CREATE INDEX IX_StudentDisciplineIncidentNonOffenderAssociation_SchoolId ON [edfi].[StudentDisciplineIncidentNonOffenderAssociation](SchoolId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentDisciplineIncidentNonOffenderAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentDisciplineIncidentNonOffenderAssociation')) 
BEGIN
    CREATE INDEX IX_StudentDisciplineIncidentNonOffenderAssociation_StudentUSI ON [edfi].[StudentDisciplineIncidentNonOffenderAssociation](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentEducationOrganizationAssessmentAccommodation_EducationOrganizationId ON [edfi].[StudentEducationOrganizationAssessmentAccommodation];
CREATE INDEX IX_StudentEducationOrganizationAssessmentAccommodation_EducationOrganizationId ON [edfi].[StudentEducationOrganizationAssessmentAccommodation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentEducationOrganizationAssessmentAccommodation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentEducationOrganizationAssessmentAccommodation')) 
BEGIN
    CREATE INDEX IX_StudentEducationOrganizationAssessmentAccommodation_StudentUSI ON [edfi].[StudentEducationOrganizationAssessmentAccommodation](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentEducationOrganizationAssociation_EducationOrganizationId ON [edfi].[StudentEducationOrganizationAssociation];
CREATE INDEX IX_StudentEducationOrganizationAssociation_EducationOrganizationId ON [edfi].[StudentEducationOrganizationAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentEducationOrganizationAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentEducationOrganizationAssociation')) 
BEGIN
    CREATE INDEX IX_StudentEducationOrganizationAssociation_StudentUSI ON [edfi].[StudentEducationOrganizationAssociation](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentEducationOrganizationResponsibilityAssociation_EducationOrganizationId ON [edfi].[StudentEducationOrganizationResponsibilityAssociation];
CREATE INDEX IX_StudentEducationOrganizationResponsibilityAssociation_EducationOrganizationId ON [edfi].[StudentEducationOrganizationResponsibilityAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentEducationOrganizationResponsibilityAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentEducationOrganizationResponsibilityAssociation')) 
BEGIN
    CREATE INDEX IX_StudentEducationOrganizationResponsibilityAssociation_StudentUSI ON [edfi].[StudentEducationOrganizationResponsibilityAssociation](StudentUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentGradebookEntry_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentGradebookEntry')) 
BEGIN
    CREATE INDEX IX_StudentGradebookEntry_StudentUSI ON [edfi].[StudentGradebookEntry](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentGraduationPlan_EducationOrganizationId ON [edfi].[StudentGraduationPlan];
CREATE INDEX IX_StudentGraduationPlan_EducationOrganizationId ON [edfi].[StudentGraduationPlan](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentGraduationPlan_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentGraduationPlan')) 
BEGIN
    CREATE INDEX IX_StudentGraduationPlan_StudentUSI ON [edfi].[StudentGraduationPlan](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentHealth_EducationOrganizationId ON [edfi].[StudentHealth];
CREATE INDEX IX_StudentHealth_EducationOrganizationId ON [edfi].[StudentHealth](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentHealth_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentHealth')) 
BEGIN
    CREATE INDEX IX_StudentHealth_StudentUSI ON [edfi].[StudentHealth](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentIdentificationCode_EducationOrganizationId ON [edfi].[StudentIdentificationCode];
CREATE INDEX IX_StudentIdentificationCode_EducationOrganizationId ON [edfi].[StudentIdentificationCode](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentIdentificationCode_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentIdentificationCode')) 
BEGIN
    CREATE INDEX IX_StudentIdentificationCode_StudentUSI ON [edfi].[StudentIdentificationCode](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentIEP_EducationOrganizationId ON [edfi].[StudentIEP];
CREATE INDEX IX_StudentIEP_EducationOrganizationId ON [edfi].[StudentIEP](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentIEP_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentIEP')) 
BEGIN
    CREATE INDEX IX_StudentIEP_StudentUSI ON [edfi].[StudentIEP](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentIEPGoal_EducationOrganizationId ON [edfi].[StudentIEPGoal];
CREATE INDEX IX_StudentIEPGoal_EducationOrganizationId ON [edfi].[StudentIEPGoal](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentIEPGoal_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentIEPGoal')) 
BEGIN
    CREATE INDEX IX_StudentIEPGoal_StudentUSI ON [edfi].[StudentIEPGoal](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentIEPResponsibleContactAssociation_EducationOrganizationId ON [edfi].[StudentIEPResponsibleContactAssociation];
CREATE INDEX IX_StudentIEPResponsibleContactAssociation_EducationOrganizationId ON [edfi].[StudentIEPResponsibleContactAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentIEPResponsibleContactAssociation_ContactUSI' AND object_id = OBJECT_ID('edfi.StudentIEPResponsibleContactAssociation')) 
BEGIN
    CREATE INDEX IX_StudentIEPResponsibleContactAssociation_ContactUSI ON [edfi].[StudentIEPResponsibleContactAssociation](ContactUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentIEPResponsibleContactAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentIEPResponsibleContactAssociation')) 
BEGIN
    CREATE INDEX IX_StudentIEPResponsibleContactAssociation_StudentUSI ON [edfi].[StudentIEPResponsibleContactAssociation](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentIEPServiceDelivery_EducationOrganizationId ON [edfi].[StudentIEPServiceDelivery];
CREATE INDEX IX_StudentIEPServiceDelivery_EducationOrganizationId ON [edfi].[StudentIEPServiceDelivery](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentIEPServiceDelivery_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentIEPServiceDelivery')) 
BEGIN
    CREATE INDEX IX_StudentIEPServiceDelivery_StudentUSI ON [edfi].[StudentIEPServiceDelivery](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentIEPServicePrescription_EducationOrganizationId ON [edfi].[StudentIEPServicePrescription];
CREATE INDEX IX_StudentIEPServicePrescription_EducationOrganizationId ON [edfi].[StudentIEPServicePrescription](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentIEPServicePrescription_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentIEPServicePrescription')) 
BEGIN
    CREATE INDEX IX_StudentIEPServicePrescription_StudentUSI ON [edfi].[StudentIEPServicePrescription](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentInterventionAssociation_EducationOrganizationId ON [edfi].[StudentInterventionAssociation];
CREATE INDEX IX_StudentInterventionAssociation_EducationOrganizationId ON [edfi].[StudentInterventionAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentInterventionAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentInterventionAssociation')) 
BEGIN
    CREATE INDEX IX_StudentInterventionAssociation_StudentUSI ON [edfi].[StudentInterventionAssociation](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentInterventionAttendanceEvent_EducationOrganizationId ON [edfi].[StudentInterventionAttendanceEvent];
CREATE INDEX IX_StudentInterventionAttendanceEvent_EducationOrganizationId ON [edfi].[StudentInterventionAttendanceEvent](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentInterventionAttendanceEvent_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentInterventionAttendanceEvent')) 
BEGIN
    CREATE INDEX IX_StudentInterventionAttendanceEvent_StudentUSI ON [edfi].[StudentInterventionAttendanceEvent](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentPath_EducationOrganizationId ON [edfi].[StudentPath];
CREATE INDEX IX_StudentPath_EducationOrganizationId ON [edfi].[StudentPath](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentPath_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentPath')) 
BEGIN
    CREATE INDEX IX_StudentPath_StudentUSI ON [edfi].[StudentPath](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentPathMilestoneStatus_EducationOrganizationId ON [edfi].[StudentPathMilestoneStatus];
CREATE INDEX IX_StudentPathMilestoneStatus_EducationOrganizationId ON [edfi].[StudentPathMilestoneStatus](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentPathMilestoneStatus_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentPathMilestoneStatus')) 
BEGIN
    CREATE INDEX IX_StudentPathMilestoneStatus_StudentUSI ON [edfi].[StudentPathMilestoneStatus](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentPathPhaseStatus_EducationOrganizationId ON [edfi].[StudentPathPhaseStatus];
CREATE INDEX IX_StudentPathPhaseStatus_EducationOrganizationId ON [edfi].[StudentPathPhaseStatus](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentPathPhaseStatus_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentPathPhaseStatus')) 
BEGIN
    CREATE INDEX IX_StudentPathPhaseStatus_StudentUSI ON [edfi].[StudentPathPhaseStatus](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentProgramAttendanceEvent_EducationOrganizationId ON [edfi].[StudentProgramAttendanceEvent];
CREATE INDEX IX_StudentProgramAttendanceEvent_EducationOrganizationId ON [edfi].[StudentProgramAttendanceEvent](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentProgramAttendanceEvent_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentProgramAttendanceEvent')) 
BEGIN
    CREATE INDEX IX_StudentProgramAttendanceEvent_StudentUSI ON [edfi].[StudentProgramAttendanceEvent](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentProgramEvaluation_ProgramEducationOrganizationId ON [edfi].[StudentProgramEvaluation];
CREATE INDEX IX_StudentProgramEvaluation_ProgramEducationOrganizationId ON [edfi].[StudentProgramEvaluation](ProgramEducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_StudentProgramEvaluation_EducationOrganizationId ON [edfi].[StudentProgramEvaluation];
CREATE INDEX IX_StudentProgramEvaluation_EducationOrganizationId ON [edfi].[StudentProgramEvaluation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentProgramEvaluation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentProgramEvaluation')) 
BEGIN
    CREATE INDEX IX_StudentProgramEvaluation_StudentUSI ON [edfi].[StudentProgramEvaluation](StudentUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentProgramEvaluation_StaffEvaluatorStaffUSI' AND object_id = OBJECT_ID('edfi.StudentProgramEvaluation')) 
BEGIN
    CREATE INDEX IX_StudentProgramEvaluation_StaffEvaluatorStaffUSI ON [edfi].[StudentProgramEvaluation](StaffEvaluatorStaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentSchoolAssociation_SchoolId ON [edfi].[StudentSchoolAssociation];
CREATE INDEX IX_StudentSchoolAssociation_SchoolId ON [edfi].[StudentSchoolAssociation](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_StudentSchoolAssociation_EducationOrganizationId ON [edfi].[StudentSchoolAssociation];
CREATE INDEX IX_StudentSchoolAssociation_EducationOrganizationId ON [edfi].[StudentSchoolAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentSchoolAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentSchoolAssociation')) 
BEGIN
    CREATE INDEX IX_StudentSchoolAssociation_StudentUSI ON [edfi].[StudentSchoolAssociation](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentSchoolAttendanceEvent_SchoolId ON [edfi].[StudentSchoolAttendanceEvent];
CREATE INDEX IX_StudentSchoolAttendanceEvent_SchoolId ON [edfi].[StudentSchoolAttendanceEvent](SchoolId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentSchoolAttendanceEvent_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentSchoolAttendanceEvent')) 
BEGIN
    CREATE INDEX IX_StudentSchoolAttendanceEvent_StudentUSI ON [edfi].[StudentSchoolAttendanceEvent](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentSectionAssociation_SchoolId ON [edfi].[StudentSectionAssociation];
CREATE INDEX IX_StudentSectionAssociation_SchoolId ON [edfi].[StudentSectionAssociation](SchoolId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentSectionAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentSectionAssociation')) 
BEGIN
    CREATE INDEX IX_StudentSectionAssociation_StudentUSI ON [edfi].[StudentSectionAssociation](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentSectionAttendanceEvent_SchoolId ON [edfi].[StudentSectionAttendanceEvent];
CREATE INDEX IX_StudentSectionAttendanceEvent_SchoolId ON [edfi].[StudentSectionAttendanceEvent](SchoolId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentSectionAttendanceEvent_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentSectionAttendanceEvent')) 
BEGIN
    CREATE INDEX IX_StudentSectionAttendanceEvent_StudentUSI ON [edfi].[StudentSectionAttendanceEvent](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_StudentSpecialEducationProgramEligibilityAssociation_EducationOrganizationId ON [edfi].[StudentSpecialEducationProgramEligibilityAssociation];
CREATE INDEX IX_StudentSpecialEducationProgramEligibilityAssociation_EducationOrganizationId ON [edfi].[StudentSpecialEducationProgramEligibilityAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentSpecialEducationProgramEligibilityAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentSpecialEducationProgramEligibilityAssociation')) 
BEGIN
    CREATE INDEX IX_StudentSpecialEducationProgramEligibilityAssociation_StudentUSI ON [edfi].[StudentSpecialEducationProgramEligibilityAssociation](StudentUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentTransportation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentTransportation')) 
BEGIN
    CREATE INDEX IX_StudentTransportation_StudentUSI ON [edfi].[StudentTransportation](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_Survey_EducationOrganizationId ON [edfi].[Survey];
CREATE INDEX IX_Survey_EducationOrganizationId ON [edfi].[Survey](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_Survey_SchoolId ON [edfi].[Survey];
CREATE INDEX IX_Survey_SchoolId ON [edfi].[Survey](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_SurveyCourseAssociation_EducationOrganizationId ON [edfi].[SurveyCourseAssociation];
CREATE INDEX IX_SurveyCourseAssociation_EducationOrganizationId ON [edfi].[SurveyCourseAssociation](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_SurveyProgramAssociation_EducationOrganizationId ON [edfi].[SurveyProgramAssociation];
CREATE INDEX IX_SurveyProgramAssociation_EducationOrganizationId ON [edfi].[SurveyProgramAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_SurveyResponse_ContactUSI' AND object_id = OBJECT_ID('edfi.SurveyResponse')) 
BEGIN
    CREATE INDEX IX_SurveyResponse_ContactUSI ON [edfi].[SurveyResponse](ContactUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_SurveyResponse_StaffUSI' AND object_id = OBJECT_ID('edfi.SurveyResponse')) 
BEGIN
    CREATE INDEX IX_SurveyResponse_StaffUSI ON [edfi].[SurveyResponse](StaffUSI) INCLUDE (AggregateId)
END;

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_SurveyResponse_StudentUSI' AND object_id = OBJECT_ID('edfi.SurveyResponse')) 
BEGIN
    CREATE INDEX IX_SurveyResponse_StudentUSI ON [edfi].[SurveyResponse](StudentUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_SurveyResponseEducationOrganizationTargetAssociation_EducationOrganizationId ON [edfi].[SurveyResponseEducationOrganizationTargetAssociation];
CREATE INDEX IX_SurveyResponseEducationOrganizationTargetAssociation_EducationOrganizationId ON [edfi].[SurveyResponseEducationOrganizationTargetAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_SurveyResponseStaffTargetAssociation_StaffUSI' AND object_id = OBJECT_ID('edfi.SurveyResponseStaffTargetAssociation')) 
BEGIN
    CREATE INDEX IX_SurveyResponseStaffTargetAssociation_StaffUSI ON [edfi].[SurveyResponseStaffTargetAssociation](StaffUSI) INCLUDE (AggregateId)
END;

DROP INDEX IF EXISTS IX_SurveySection_EducationOrganizationId ON [edfi].[SurveySection];
CREATE INDEX IX_SurveySection_EducationOrganizationId ON [edfi].[SurveySection](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_SurveySectionAggregateResponse_EducationOrganizationId ON [edfi].[SurveySectionAggregateResponse];
CREATE INDEX IX_SurveySectionAggregateResponse_EducationOrganizationId ON [edfi].[SurveySectionAggregateResponse](EducationOrganizationId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_SurveySectionAssociation_SchoolId ON [edfi].[SurveySectionAssociation];
CREATE INDEX IX_SurveySectionAssociation_SchoolId ON [edfi].[SurveySectionAssociation](SchoolId) INCLUDE (AggregateId);

DROP INDEX IF EXISTS IX_SurveySectionResponseEducationOrganizationTargetAssociation_EducationOrganizationId ON [edfi].[SurveySectionResponseEducationOrganizationTargetAssociation];
CREATE INDEX IX_SurveySectionResponseEducationOrganizationTargetAssociation_EducationOrganizationId ON [edfi].[SurveySectionResponseEducationOrganizationTargetAssociation](EducationOrganizationId) INCLUDE (AggregateId);

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_SurveySectionResponseStaffTargetAssociation_StaffUSI' AND object_id = OBJECT_ID('edfi.SurveySectionResponseStaffTargetAssociation')) 
BEGIN
    CREATE INDEX IX_SurveySectionResponseStaffTargetAssociation_StaffUSI ON [edfi].[SurveySectionResponseStaffTargetAssociation](StaffUSI) INCLUDE (AggregateId)
END;
