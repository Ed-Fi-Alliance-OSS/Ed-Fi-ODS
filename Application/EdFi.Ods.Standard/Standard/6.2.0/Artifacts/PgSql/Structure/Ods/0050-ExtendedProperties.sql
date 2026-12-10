-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.

-- Extended Properties [edfi].[AbsenceEventCategoryDescriptor] --
COMMENT ON TABLE edfi.AbsenceEventCategoryDescriptor IS 'This descriptor describes the type of absence';
COMMENT ON COLUMN edfi.AbsenceEventCategoryDescriptor.AbsenceEventCategoryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AcademicHonorCategoryDescriptor] --
COMMENT ON TABLE edfi.AcademicHonorCategoryDescriptor IS 'A designation of the type of academic distinctions earned by or awarded to the student.';
COMMENT ON COLUMN edfi.AcademicHonorCategoryDescriptor.AcademicHonorCategoryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AcademicSubjectDescriptor] --
COMMENT ON TABLE edfi.AcademicSubjectDescriptor IS 'This descriptor holds the description of the content or subject area (e.g., arts, mathematics, reading, stenography, or a foreign language).';
COMMENT ON COLUMN edfi.AcademicSubjectDescriptor.AcademicSubjectDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AcademicWeek] --
COMMENT ON TABLE edfi.AcademicWeek IS 'This entity represents the academic weeks for a school year, optionally captured to support analyses.';
COMMENT ON COLUMN edfi.AcademicWeek.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.AcademicWeek.WeekIdentifier IS 'The school label for the week.';
COMMENT ON COLUMN edfi.AcademicWeek.BeginDate IS 'The start date for the academic week.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.AcademicWeek.EndDate IS 'The end date for the academic week.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.AcademicWeek.TotalInstructionalDays IS 'The total instructional days during the academic week.';

-- Extended Properties [edfi].[AccommodationDescriptor] --
COMMENT ON TABLE edfi.AccommodationDescriptor IS 'This descriptor defines variations used in how an assessment is presented or taken.';
COMMENT ON COLUMN edfi.AccommodationDescriptor.AccommodationDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AccountabilityRating] --
COMMENT ON TABLE edfi.AccountabilityRating IS 'An accountability rating for a school or district.';
COMMENT ON COLUMN edfi.AccountabilityRating.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.AccountabilityRating.RatingTitle IS 'The title of the rating.';
COMMENT ON COLUMN edfi.AccountabilityRating.SchoolYear IS 'The school year for which the accountability rating is assessed.';
COMMENT ON COLUMN edfi.AccountabilityRating.Rating IS 'An accountability rating level, designation, or assessment.';
COMMENT ON COLUMN edfi.AccountabilityRating.RatingDate IS 'The date the rating was awarded.';
COMMENT ON COLUMN edfi.AccountabilityRating.RatingOrganization IS 'The organization that assessed the rating.';
COMMENT ON COLUMN edfi.AccountabilityRating.RatingProgram IS 'The program associated with the accountability rating (e.g., NCLB, AEIS).';

-- Extended Properties [edfi].[AccountTypeDescriptor] --
COMMENT ON TABLE edfi.AccountTypeDescriptor IS 'The type of account used in accounting such as revenue, expenditure, or balance sheet.';
COMMENT ON COLUMN edfi.AccountTypeDescriptor.AccountTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AccreditationStatusDescriptor] --
COMMENT ON TABLE edfi.AccreditationStatusDescriptor IS 'The accreditation status for an education preparation provider.';
COMMENT ON COLUMN edfi.AccreditationStatusDescriptor.AccreditationStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AchievementCategoryDescriptor] --
COMMENT ON TABLE edfi.AchievementCategoryDescriptor IS 'This descriptor defines the category of achievement attributed to the learner.';
COMMENT ON COLUMN edfi.AchievementCategoryDescriptor.AchievementCategoryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AdditionalCreditTypeDescriptor] --
COMMENT ON TABLE edfi.AdditionalCreditTypeDescriptor IS 'The type of additional credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.AdditionalCreditTypeDescriptor.AdditionalCreditTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AddressCharacteristicDescriptor] --
COMMENT ON TABLE edfi.AddressCharacteristicDescriptor IS 'The address characteristic mainly to reflect if Primary and type of communication to be received, e.g.: Primary, Validated, Gets Copy of Report, Discipline Correspondence.';
COMMENT ON COLUMN edfi.AddressCharacteristicDescriptor.AddressCharacteristicDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AddressTypeDescriptor] --
COMMENT ON TABLE edfi.AddressTypeDescriptor IS 'The type of address listed for an individual or organization.';
COMMENT ON COLUMN edfi.AddressTypeDescriptor.AddressTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AdministrationEnvironmentDescriptor] --
COMMENT ON TABLE edfi.AdministrationEnvironmentDescriptor IS 'The environment in which the test was administered.';
COMMENT ON COLUMN edfi.AdministrationEnvironmentDescriptor.AdministrationEnvironmentDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AdministrativeFundingControlDescriptor] --
COMMENT ON TABLE edfi.AdministrativeFundingControlDescriptor IS 'This descriptor holds the type of education institution as classified by its funding source (e.g., public or private).';
COMMENT ON COLUMN edfi.AdministrativeFundingControlDescriptor.AdministrativeFundingControlDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AidTypeDescriptor] --
COMMENT ON TABLE edfi.AidTypeDescriptor IS 'The classification of financial aid awarded to a person for the academic term/year.';
COMMENT ON COLUMN edfi.AidTypeDescriptor.AidTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AncestryEthnicOriginDescriptor] --
COMMENT ON TABLE edfi.AncestryEthnicOriginDescriptor IS 'The original peoples or cultures with which the individual identifies.';
COMMENT ON COLUMN edfi.AncestryEthnicOriginDescriptor.AncestryEthnicOriginDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ApplicantProfile] --
COMMENT ON TABLE edfi.ApplicantProfile IS 'The profile of the person making an application.';
COMMENT ON COLUMN edfi.ApplicantProfile.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfile.BirthDate IS 'The month, day, and year on which an individual was born.';
COMMENT ON COLUMN edfi.ApplicantProfile.CitizenshipStatusDescriptorId IS 'An indicator of whether or not the person is a U.S. citizen.';
COMMENT ON COLUMN edfi.ApplicantProfile.EconomicDisadvantageDescriptorId IS 'An indication of inadequate financial condition of an individual''s family, as determined by family income, number of family members/dependents, participation in public assistance programs, and/or other characteristics considered relevant by federal, state, and local policy.';
COMMENT ON COLUMN edfi.ApplicantProfile.FirstGenerationStudent IS 'Indicator of whether individual is a first generation college student.';
COMMENT ON COLUMN edfi.ApplicantProfile.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.ApplicantProfile.GenderIdentity IS 'The gender the person identifies themselves as.';
COMMENT ON COLUMN edfi.ApplicantProfile.GenerationCodeSuffix IS 'An appendage, if any, used to denote an individual''s generation in his family (e.g., Jr., Sr., III).';
COMMENT ON COLUMN edfi.ApplicantProfile.HighestCompletedLevelOfEducationDescriptorId IS 'The extent of formal instruction an individual has received.';
COMMENT ON COLUMN edfi.ApplicantProfile.HighlyQualifiedTeacher IS 'An indication of whether a teacher is classified as highly qualified for his/her assignment according to state definition. This attribute indicates the teacher is highly qualified for all sections being taught.';
COMMENT ON COLUMN edfi.ApplicantProfile.HispanicLatinoEthnicity IS 'An indication that the individual traces his or her origin or descent to Mexico, Puerto Rico, Cuba, Central, and South America, and other Spanish cultures, regardless of race. The term, "Spanish origin," can be used in addition to "Hispanic or Latino".';
COMMENT ON COLUMN edfi.ApplicantProfile.LastSurname IS 'The name borne in common by members of a family.';
COMMENT ON COLUMN edfi.ApplicantProfile.MaidenName IS 'The individual''s maiden name.';
COMMENT ON COLUMN edfi.ApplicantProfile.MiddleName IS 'A secondary name given to an individual at birth, baptism, or during another naming ceremony.';
COMMENT ON COLUMN edfi.ApplicantProfile.PersonalTitlePrefix IS 'A prefix used to denote the title, degree, position, or seniority of the individual.';
COMMENT ON COLUMN edfi.ApplicantProfile.PreferredFirstName IS 'The first name the individual prefers, if different from their legal first name';
COMMENT ON COLUMN edfi.ApplicantProfile.PreferredLastSurname IS 'The last name the individual prefers, if different from their legal last name';
COMMENT ON COLUMN edfi.ApplicantProfile.SexDescriptorId IS 'A person''s birth sex.';
COMMENT ON COLUMN edfi.ApplicantProfile.YearsOfPriorProfessionalExperience IS 'The total number of years that an individual has previously held a similar professional position in one or more education institutions.';
COMMENT ON COLUMN edfi.ApplicantProfile.YearsOfPriorTeachingExperience IS 'The total number of years that an individual has previously held a teaching position in one or more education institutions.';

-- Extended Properties [edfi].[ApplicantProfileAddress] --
COMMENT ON TABLE edfi.ApplicantProfileAddress IS 'The set of elements that describes an address, including the street address, city, state, and ZIP code.';
COMMENT ON COLUMN edfi.ApplicantProfileAddress.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileAddress.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.ApplicantProfileAddress.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.ApplicantProfileAddress.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.ApplicantProfileAddress.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.ApplicantProfileAddress.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.ApplicantProfileAddress.ApartmentRoomSuiteNumber IS 'The apartment, room, or suite number of an address.';
COMMENT ON COLUMN edfi.ApplicantProfileAddress.BuildingSiteNumber IS 'The number of the building on the site, if more than one building shares the same address.';
COMMENT ON COLUMN edfi.ApplicantProfileAddress.CongressionalDistrict IS 'The congressional district in which an address is located.';
COMMENT ON COLUMN edfi.ApplicantProfileAddress.CountyFIPSCode IS 'The Federal Information Processing Standards (FIPS) numeric code for the county issued by the National Institute of Standards and Technology (NIST). Counties are considered to be the "first-order subdivisions" of each State and statistically equivalent entity, regardless of their local designations (county, parish, borough, etc.) Counties in different States will have the same code. A unique county number is created when combined with the 2-digit FIPS State Code.';
COMMENT ON COLUMN edfi.ApplicantProfileAddress.DoNotPublishIndicator IS 'An indication that the address should not be published.';
COMMENT ON COLUMN edfi.ApplicantProfileAddress.Latitude IS 'The geographic latitude of the physical address.';
COMMENT ON COLUMN edfi.ApplicantProfileAddress.LocaleDescriptorId IS 'A general geographic indicator that categorizes U.S. territory (e.g., City, Suburban).';
COMMENT ON COLUMN edfi.ApplicantProfileAddress.Longitude IS 'The geographic longitude of the physical address.';
COMMENT ON COLUMN edfi.ApplicantProfileAddress.NameOfCounty IS 'The name of the county, parish, borough, or comparable unit (within a state) in which an address is located.';

-- Extended Properties [edfi].[ApplicantProfileAddressCharacteristic] --
COMMENT ON TABLE edfi.ApplicantProfileAddressCharacteristic IS 'The address characteristic mainly to reflect if Primary and type of communication to be received, e.g.: Primary, Validated, Gets Copy of Report, Discipline Correspondence.';
COMMENT ON COLUMN edfi.ApplicantProfileAddressCharacteristic.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileAddressCharacteristic.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.ApplicantProfileAddressCharacteristic.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.ApplicantProfileAddressCharacteristic.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.ApplicantProfileAddressCharacteristic.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.ApplicantProfileAddressCharacteristic.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.ApplicantProfileAddressCharacteristic.AddressCharacteristicDescriptorId IS 'The address characteristic mainly to reflect if Primary and type of communication to be received, e.g.: Primary, Validated, Gets Copy of Report, Discipline Correspondence.';

-- Extended Properties [edfi].[ApplicantProfileAddressPeriod] --
COMMENT ON TABLE edfi.ApplicantProfileAddressPeriod IS 'The time periods for which the address is valid. For physical addresses, the periods in which the person lived at that address.';
COMMENT ON COLUMN edfi.ApplicantProfileAddressPeriod.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileAddressPeriod.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.ApplicantProfileAddressPeriod.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.ApplicantProfileAddressPeriod.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.ApplicantProfileAddressPeriod.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.ApplicantProfileAddressPeriod.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.ApplicantProfileAddressPeriod.BeginDate IS 'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.ApplicantProfileAddressPeriod.EndDate IS 'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[ApplicantProfileApplicantCharacteristic] --
COMMENT ON TABLE edfi.ApplicantProfileApplicantCharacteristic IS 'Reflects important characteristics of the applicant''s home situation.';
COMMENT ON COLUMN edfi.ApplicantProfileApplicantCharacteristic.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileApplicantCharacteristic.StudentCharacteristicDescriptorId IS 'The characteristic designated for the student applicant.';
COMMENT ON COLUMN edfi.ApplicantProfileApplicantCharacteristic.BeginDate IS 'The date the characteristic was designated. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.ApplicantProfileApplicantCharacteristic.DesignatedBy IS 'The person, organization, or department that designated the characteristic.';
COMMENT ON COLUMN edfi.ApplicantProfileApplicantCharacteristic.EndDate IS 'The date the characteristic was removed. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[ApplicantProfileBackgroundCheck] --
COMMENT ON TABLE edfi.ApplicantProfileBackgroundCheck IS 'Applicant background check history and disposition.';
COMMENT ON COLUMN edfi.ApplicantProfileBackgroundCheck.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileBackgroundCheck.BackgroundCheckTypeDescriptorId IS 'The type of background check.';
COMMENT ON COLUMN edfi.ApplicantProfileBackgroundCheck.BackgroundCheckCompletedDate IS 'The date the background check was completed.';
COMMENT ON COLUMN edfi.ApplicantProfileBackgroundCheck.BackgroundCheckRequestedDate IS 'The date the background check was requested.';
COMMENT ON COLUMN edfi.ApplicantProfileBackgroundCheck.BackgroundCheckStatusDescriptorId IS 'The status of the background check.';
COMMENT ON COLUMN edfi.ApplicantProfileBackgroundCheck.Fingerprint IS 'Indicates that a person has or has not completed a fingerprint.';

-- Extended Properties [edfi].[ApplicantProfileDisability] --
COMMENT ON TABLE edfi.ApplicantProfileDisability IS 'The disability condition(s) that best describes an individual''s impairment.';
COMMENT ON COLUMN edfi.ApplicantProfileDisability.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileDisability.DisabilityDescriptorId IS 'A disability category that describes a individual''s impairment.';
COMMENT ON COLUMN edfi.ApplicantProfileDisability.DisabilityDeterminationSourceTypeDescriptorId IS 'The source that provided the disability determination.';
COMMENT ON COLUMN edfi.ApplicantProfileDisability.DisabilityDiagnosis IS 'A description of the disability diagnosis.';
COMMENT ON COLUMN edfi.ApplicantProfileDisability.OrderOfDisability IS 'The order by severity of individual''s disabilities: 1- Primary, 2 -  Secondary, 3 - Tertiary, etc.';

-- Extended Properties [edfi].[ApplicantProfileDisabilityDesignation] --
COMMENT ON TABLE edfi.ApplicantProfileDisabilityDesignation IS 'Whether the disability is IDEA, Section 504, or other disability designation.';
COMMENT ON COLUMN edfi.ApplicantProfileDisabilityDesignation.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileDisabilityDesignation.DisabilityDescriptorId IS 'A disability category that describes a individual''s impairment.';
COMMENT ON COLUMN edfi.ApplicantProfileDisabilityDesignation.DisabilityDesignationDescriptorId IS 'Whether the disability is IDEA, Section 504, or other disability designation.';

-- Extended Properties [edfi].[ApplicantProfileEducatorPreparationProgramName] --
COMMENT ON TABLE edfi.ApplicantProfileEducatorPreparationProgramName IS 'The teacher preparation program(s) completed by the teacher.';
COMMENT ON COLUMN edfi.ApplicantProfileEducatorPreparationProgramName.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileEducatorPreparationProgramName.EducatorPreparationProgramName IS 'The teacher preparation program(s) completed by the teacher.';

-- Extended Properties [edfi].[ApplicantProfileElectronicMail] --
COMMENT ON TABLE edfi.ApplicantProfileElectronicMail IS 'The numbers, letters, and symbols used to identify an electronic mail (e-mail) user within the network to which the individual or organization belongs.';
COMMENT ON COLUMN edfi.ApplicantProfileElectronicMail.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileElectronicMail.ElectronicMailAddress IS 'The electronic mail (e-mail) address listed for an individual or organization.';
COMMENT ON COLUMN edfi.ApplicantProfileElectronicMail.ElectronicMailTypeDescriptorId IS 'The type of email listed for an individual or organization. For example: Home/Personal, Work, etc.)';
COMMENT ON COLUMN edfi.ApplicantProfileElectronicMail.DoNotPublishIndicator IS 'An indication that the electronic email address should not be published.';
COMMENT ON COLUMN edfi.ApplicantProfileElectronicMail.PrimaryEmailAddressIndicator IS 'An indication that the electronic mail address should be used as the principal electronic mail address for an individual or organization.';

-- Extended Properties [edfi].[ApplicantProfileGradePointAverage] --
COMMENT ON TABLE edfi.ApplicantProfileGradePointAverage IS 'Data that provides information on a measure of average performance in a group of courses taken by an individual.';
COMMENT ON COLUMN edfi.ApplicantProfileGradePointAverage.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileGradePointAverage.GradePointAverageTypeDescriptorId IS 'The system used for calculating the grade point average for an individual.';
COMMENT ON COLUMN edfi.ApplicantProfileGradePointAverage.GradePointAverageValue IS 'The value of the grade points earned divided by the number of credits attempted.';
COMMENT ON COLUMN edfi.ApplicantProfileGradePointAverage.IsCumulative IS 'Indicator of whether or not the Grade Point Average value is cumulative.';
COMMENT ON COLUMN edfi.ApplicantProfileGradePointAverage.MaxGradePointAverageValue IS 'The maximum value for the grade point average.';

-- Extended Properties [edfi].[ApplicantProfileHighlyQualifiedAcademicSubject] --
COMMENT ON TABLE edfi.ApplicantProfileHighlyQualifiedAcademicSubject IS 'The academic subject(s) in which the staff is deemed to be "highly qualified".';
COMMENT ON COLUMN edfi.ApplicantProfileHighlyQualifiedAcademicSubject.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileHighlyQualifiedAcademicSubject.AcademicSubjectDescriptorId IS 'The academic subject(s) in which the staff is deemed to be "highly qualified".';

-- Extended Properties [edfi].[ApplicantProfileIdentificationDocument] --
COMMENT ON TABLE edfi.ApplicantProfileIdentificationDocument IS 'Describe the documentation of citizenship.';
COMMENT ON COLUMN edfi.ApplicantProfileIdentificationDocument.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileIdentificationDocument.IdentificationDocumentUseDescriptorId IS 'The primary function of the document used for establishing identity.';
COMMENT ON COLUMN edfi.ApplicantProfileIdentificationDocument.PersonalInformationVerificationDescriptorId IS 'The category of the document relative to its purpose.';
COMMENT ON COLUMN edfi.ApplicantProfileIdentificationDocument.DocumentExpirationDate IS 'The day when the document  expires, if null then never expires.';
COMMENT ON COLUMN edfi.ApplicantProfileIdentificationDocument.DocumentTitle IS 'The title of the document given by the issuer.';
COMMENT ON COLUMN edfi.ApplicantProfileIdentificationDocument.IssuerCountryDescriptorId IS 'Country of origin of the document. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.ApplicantProfileIdentificationDocument.IssuerDocumentIdentificationCode IS 'The unique identifier on the issuer''s identification system.';
COMMENT ON COLUMN edfi.ApplicantProfileIdentificationDocument.IssuerName IS 'Name of the entity or institution that issued the document.';

-- Extended Properties [edfi].[ApplicantProfileInternationalAddress] --
COMMENT ON TABLE edfi.ApplicantProfileInternationalAddress IS 'The set of elements that describes an international address.';
COMMENT ON COLUMN edfi.ApplicantProfileInternationalAddress.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileInternationalAddress.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.ApplicantProfileInternationalAddress.AddressLine1 IS 'The first line of the address.';
COMMENT ON COLUMN edfi.ApplicantProfileInternationalAddress.AddressLine2 IS 'The second line of the address.';
COMMENT ON COLUMN edfi.ApplicantProfileInternationalAddress.AddressLine3 IS 'The third line of the address.';
COMMENT ON COLUMN edfi.ApplicantProfileInternationalAddress.AddressLine4 IS 'The fourth line of the address.';
COMMENT ON COLUMN edfi.ApplicantProfileInternationalAddress.BeginDate IS 'The first date the address is valid. For physical addresses, the date the individual moved to that address.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.ApplicantProfileInternationalAddress.CountryDescriptorId IS 'The name of the country. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.ApplicantProfileInternationalAddress.EndDate IS 'The last date the address is valid. For physical addresses, the date the individual moved from that address.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.ApplicantProfileInternationalAddress.Latitude IS 'The geographic latitude of the physical address.';
COMMENT ON COLUMN edfi.ApplicantProfileInternationalAddress.Longitude IS 'The geographic longitude of the physical address.';

-- Extended Properties [edfi].[ApplicantProfileLanguage] --
COMMENT ON TABLE edfi.ApplicantProfileLanguage IS 'The language(s) the individual uses to communicate.';
COMMENT ON COLUMN edfi.ApplicantProfileLanguage.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileLanguage.LanguageDescriptorId IS 'A specification of which written or spoken communication is being used.';

-- Extended Properties [edfi].[ApplicantProfileLanguageUse] --
COMMENT ON TABLE edfi.ApplicantProfileLanguageUse IS 'A description of how the language is used (e.g. Home Language, Native Language, Spoken Language).';
COMMENT ON COLUMN edfi.ApplicantProfileLanguageUse.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileLanguageUse.LanguageDescriptorId IS 'A specification of which written or spoken communication is being used.';
COMMENT ON COLUMN edfi.ApplicantProfileLanguageUse.LanguageUseDescriptorId IS 'A description of how the language is used (e.g. Home Language, Native Language, Spoken Language).';

-- Extended Properties [edfi].[ApplicantProfilePersonalIdentificationDocument] --
COMMENT ON TABLE edfi.ApplicantProfilePersonalIdentificationDocument IS 'The documents presented as evident to verify one''s personal identity; for example: drivers license, passport, birth certificate, etc.';
COMMENT ON COLUMN edfi.ApplicantProfilePersonalIdentificationDocument.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfilePersonalIdentificationDocument.IdentificationDocumentUseDescriptorId IS 'The primary function of the document used for establishing identity.';
COMMENT ON COLUMN edfi.ApplicantProfilePersonalIdentificationDocument.PersonalInformationVerificationDescriptorId IS 'The category of the document relative to its purpose.';
COMMENT ON COLUMN edfi.ApplicantProfilePersonalIdentificationDocument.DocumentExpirationDate IS 'The day when the document  expires, if null then never expires.';
COMMENT ON COLUMN edfi.ApplicantProfilePersonalIdentificationDocument.DocumentTitle IS 'The title of the document given by the issuer.';
COMMENT ON COLUMN edfi.ApplicantProfilePersonalIdentificationDocument.IssuerCountryDescriptorId IS 'Country of origin of the document. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.ApplicantProfilePersonalIdentificationDocument.IssuerDocumentIdentificationCode IS 'The unique identifier on the issuer''s identification system.';
COMMENT ON COLUMN edfi.ApplicantProfilePersonalIdentificationDocument.IssuerName IS 'Name of the entity or institution that issued the document.';

-- Extended Properties [edfi].[ApplicantProfileRace] --
COMMENT ON TABLE edfi.ApplicantProfileRace IS 'The general racial category which most clearly reflects the individual''s recognition of his or her community or with which the individual most identifies. The way this data element is listed, it must allow for multiple entries so that each individual can specify all appropriate races.';
COMMENT ON COLUMN edfi.ApplicantProfileRace.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileRace.RaceDescriptorId IS 'The general racial category which most clearly reflects the individual''s recognition of his or her community or with which the individual most identifies. The way this data element is listed, it must allow for multiple entries so that each individual can specify all appropriate races.';

-- Extended Properties [edfi].[ApplicantProfileTelephone] --
COMMENT ON TABLE edfi.ApplicantProfileTelephone IS 'The 10-digit telephone number, including the area code, for the person.';
COMMENT ON COLUMN edfi.ApplicantProfileTelephone.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileTelephone.TelephoneNumber IS 'The telephone number including the area code, and extension, if applicable.';
COMMENT ON COLUMN edfi.ApplicantProfileTelephone.TelephoneNumberTypeDescriptorId IS 'The type of communication number listed for an individual or organization.';
COMMENT ON COLUMN edfi.ApplicantProfileTelephone.DoNotPublishIndicator IS 'An indication that the telephone number should not be published.';
COMMENT ON COLUMN edfi.ApplicantProfileTelephone.OrderOfPriority IS 'The order of priority assigned to telephone numbers to define which number to attempt first, second, etc.';
COMMENT ON COLUMN edfi.ApplicantProfileTelephone.TextMessageCapabilityIndicator IS 'An indication that the telephone number is technically capable of sending and receiving Short Message Service (SMS) text messages.';

-- Extended Properties [edfi].[ApplicantProfileVisa] --
COMMENT ON TABLE edfi.ApplicantProfileVisa IS 'An indicator of a non-US citizen''s Visa type.';
COMMENT ON COLUMN edfi.ApplicantProfileVisa.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicantProfileVisa.VisaDescriptorId IS 'An indicator of a non-US citizen''s Visa type.';

-- Extended Properties [edfi].[Application] --
COMMENT ON TABLE edfi.Application IS 'An application for employment or acceptance.';
COMMENT ON COLUMN edfi.Application.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.Application.ApplicationIdentifier IS 'Identifier assigned to the application for a candidate or open staff position.';
COMMENT ON COLUMN edfi.Application.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.Application.AcademicSubjectDescriptorId IS 'The academic subject for which the application is made.';
COMMENT ON COLUMN edfi.Application.AcceptedDate IS 'The date of acceptance, if offered.';
COMMENT ON COLUMN edfi.Application.ApplicationDate IS 'The month, day, and year the application was submitted.';
COMMENT ON COLUMN edfi.Application.ApplicationSourceDescriptorId IS 'Specifies the source for the application.';
COMMENT ON COLUMN edfi.Application.ApplicationStatusDescriptorId IS 'Indicates the current status of the application.';
COMMENT ON COLUMN edfi.Application.CurrentEmployee IS 'Indicator as to whether the applicant is a current employee of the school district.';
COMMENT ON COLUMN edfi.Application.FirstContactDate IS 'Date applicant was first contacted after submitting application.';
COMMENT ON COLUMN edfi.Application.HighNeedsAcademicSubjectDescriptorId IS 'The high need academic subject for the application, if any.';
COMMENT ON COLUMN edfi.Application.HireStatusDescriptorId IS 'Indicates the current status of the application for hire.';
COMMENT ON COLUMN edfi.Application.HiringSourceDescriptorId IS 'The source for the application.';
COMMENT ON COLUMN edfi.Application.RequisitionNumber IS 'The number or identifier assigned to an open staff position, typically a requisition number assigned by Human Resources.';
COMMENT ON COLUMN edfi.Application.WithdrawDate IS 'The date the application was withdrawn by the applicant.';
COMMENT ON COLUMN edfi.Application.WithdrawReasonDescriptorId IS 'Reason applicant withdrew application.';

-- Extended Properties [edfi].[ApplicationEvent] --
COMMENT ON TABLE edfi.ApplicationEvent IS 'The life cycle event associated with an application.';
COMMENT ON COLUMN edfi.ApplicationEvent.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicationEvent.ApplicationEventTypeDescriptorId IS 'Description of the application event.';
COMMENT ON COLUMN edfi.ApplicationEvent.ApplicationIdentifier IS 'Identifier assigned to the application for a candidate or open staff position.';
COMMENT ON COLUMN edfi.ApplicationEvent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ApplicationEvent.EventDate IS 'The date of the application event, or begin date if an interval. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.ApplicationEvent.SequenceNumber IS 'The sequence number of the application events. This is used to discriminate between multiple events of the same type on the same day.';
COMMENT ON COLUMN edfi.ApplicationEvent.ApplicationEvaluationScore IS 'The evaluation score for the application, if applicable.';
COMMENT ON COLUMN edfi.ApplicationEvent.ApplicationEventResultDescriptorId IS 'The recommendation, result or conclusion of the application event.';
COMMENT ON COLUMN edfi.ApplicationEvent.EventEndDate IS 'The end date of the event, if an interval. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.ApplicationEvent.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.ApplicationEvent.TermDescriptorId IS 'Defines the term of a session during the school year.';

-- Extended Properties [edfi].[ApplicationEventResultDescriptor] --
COMMENT ON TABLE edfi.ApplicationEventResultDescriptor IS 'The recommendation, result, or conclusion of an application event.';
COMMENT ON COLUMN edfi.ApplicationEventResultDescriptor.ApplicationEventResultDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ApplicationEventTypeDescriptor] --
COMMENT ON TABLE edfi.ApplicationEventTypeDescriptor IS 'The description of an application event.';
COMMENT ON COLUMN edfi.ApplicationEventTypeDescriptor.ApplicationEventTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ApplicationRecruitmentEventAttendance] --
COMMENT ON TABLE edfi.ApplicationRecruitmentEventAttendance IS 'The recruitment event(s) associated with the application.';
COMMENT ON COLUMN edfi.ApplicationRecruitmentEventAttendance.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicationRecruitmentEventAttendance.ApplicationIdentifier IS 'Identifier assigned to the application for a candidate or open staff position.';
COMMENT ON COLUMN edfi.ApplicationRecruitmentEventAttendance.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ApplicationRecruitmentEventAttendance.EventDate IS 'The date of the event.';
COMMENT ON COLUMN edfi.ApplicationRecruitmentEventAttendance.EventTitle IS 'The title of the event.';
COMMENT ON COLUMN edfi.ApplicationRecruitmentEventAttendance.RecruitmentEventAttendeeIdentifier IS 'The identifier for the attendee to a recruitment event.';

-- Extended Properties [edfi].[ApplicationScoreResult] --
COMMENT ON TABLE edfi.ApplicationScoreResult IS 'A meaningful score or statistical expression of the performance of an individual. The results can be expressed as a number, percentile, range, level, etc.';
COMMENT ON COLUMN edfi.ApplicationScoreResult.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicationScoreResult.ApplicationIdentifier IS 'Identifier assigned to the application for a candidate or open staff position.';
COMMENT ON COLUMN edfi.ApplicationScoreResult.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ApplicationScoreResult.AssessmentReportingMethodDescriptorId IS 'The method that the administrator of the assessment uses to report the performance and achievement of all students. It may be a qualitative method such as performance level descriptors or a quantitative method such as a numerical grade or cut score. More than one type of reporting method may be used.';
COMMENT ON COLUMN edfi.ApplicationScoreResult.Result IS 'The value of a meaningful raw score or statistical expression of the performance of an individual. The results can be expressed as a number, percentile, range, level, etc.';
COMMENT ON COLUMN edfi.ApplicationScoreResult.ResultDatatypeTypeDescriptorId IS 'The datatype of the result. The results can be expressed as a number, percentile, range, level, etc.';

-- Extended Properties [edfi].[ApplicationSourceDescriptor] --
COMMENT ON TABLE edfi.ApplicationSourceDescriptor IS 'The descriptor holds the source for the application.';
COMMENT ON COLUMN edfi.ApplicationSourceDescriptor.ApplicationSourceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ApplicationStatusDescriptor] --
COMMENT ON TABLE edfi.ApplicationStatusDescriptor IS 'The descriptor holds the current status of the application.';
COMMENT ON COLUMN edfi.ApplicationStatusDescriptor.ApplicationStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ApplicationTerm] --
COMMENT ON TABLE edfi.ApplicationTerm IS 'The intended term of enrollment for which the application is being submitted.';
COMMENT ON COLUMN edfi.ApplicationTerm.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.ApplicationTerm.ApplicationIdentifier IS 'Identifier assigned to the application for a candidate or open staff position.';
COMMENT ON COLUMN edfi.ApplicationTerm.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ApplicationTerm.TermDescriptorId IS 'The intended term of enrollment for which the application is being submitted.';

-- Extended Properties [edfi].[Assessment] --
COMMENT ON TABLE edfi.Assessment IS 'This entity represents a tool, instrument, process, or exhibition composed of a systematic sampling of behavior for measuring a student''s competence, knowledge, skills, or behavior. An assessment can be used to measure differences in individuals or groups and changes in performance from one occasion to the next.';
COMMENT ON COLUMN edfi.Assessment.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.Assessment.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.Assessment.AcademicSubjectDescriptorId IS 'The description of the content or subject area (e.g., arts, mathematics, reading, stenography, a foreign language, or composite if multi-subject) of an assessment.';
COMMENT ON COLUMN edfi.Assessment.AdaptiveAssessment IS 'Indicates that the assessment is adaptive.';
COMMENT ON COLUMN edfi.Assessment.AssessmentCategoryDescriptorId IS 'The category of an assessment based on format and content.';
COMMENT ON COLUMN edfi.Assessment.AssessmentFamily IS 'The assessment family this assessment is a member of.';
COMMENT ON COLUMN edfi.Assessment.AssessmentForm IS 'Identifies the form of the assessment, for example a regular versus makeup form, multiple choice versus constructed response, etc.';
COMMENT ON COLUMN edfi.Assessment.AssessmentTitle IS 'The title or name of the assessment.';
COMMENT ON COLUMN edfi.Assessment.AssessmentVersion IS 'The version identifier for the assessment.';
COMMENT ON COLUMN edfi.Assessment.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.Assessment.MaxRawScore IS 'The maximum raw score achievable across all assessment items that are correct and scored at the maximum.';
COMMENT ON COLUMN edfi.Assessment.Nomenclature IS 'Reflects the specific nomenclature used for assessment.';
COMMENT ON COLUMN edfi.Assessment.RevisionDate IS 'The month, day, and year that the conceptual design for the assessment was most recently revised substantially.';

-- Extended Properties [edfi].[AssessmentAdministration] --
COMMENT ON TABLE edfi.AssessmentAdministration IS 'The anticipated administration of an assessment under the purview of an education organization.';
COMMENT ON COLUMN edfi.AssessmentAdministration.AdministrationIdentifier IS 'The title or name of the assessment in the context of its administration.';
COMMENT ON COLUMN edfi.AssessmentAdministration.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentAdministration.AssigningEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.AssessmentAdministration.Namespace IS 'Namespace for the assessment.';

-- Extended Properties [edfi].[AssessmentAdministrationAssessmentBatteryPart] --
COMMENT ON TABLE edfi.AssessmentAdministrationAssessmentBatteryPart IS 'A reference to the parts of the assessment battery that are offered in this administration of the assessment.';
COMMENT ON COLUMN edfi.AssessmentAdministrationAssessmentBatteryPart.AdministrationIdentifier IS 'The title or name of the assessment in the context of its administration.';
COMMENT ON COLUMN edfi.AssessmentAdministrationAssessmentBatteryPart.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentAdministrationAssessmentBatteryPart.AssigningEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.AssessmentAdministrationAssessmentBatteryPart.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentAdministrationAssessmentBatteryPart.AssessmentBatteryPartName IS 'The name of the part of an assessment battery.';

-- Extended Properties [edfi].[AssessmentAdministrationParticipation] --
COMMENT ON TABLE edfi.AssessmentAdministrationParticipation IS 'Identifies the point of contact for the administration of an assessment under the purview of an education organization.';
COMMENT ON COLUMN edfi.AssessmentAdministrationParticipation.AdministrationIdentifier IS 'The title or name of the assessment in the context of its administration.';
COMMENT ON COLUMN edfi.AssessmentAdministrationParticipation.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentAdministrationParticipation.AssigningEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.AssessmentAdministrationParticipation.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentAdministrationParticipation.ParticipatingEducationOrganizationId IS 'The identifier assigned to an education organization.';

-- Extended Properties [edfi].[AssessmentAdministrationParticipationAdministrationPoint_c63833] --
COMMENT ON TABLE edfi.AssessmentAdministrationParticipationAdministrationPoint_c63833 IS 'Pre-identified contacts for education organizations administering the assessment.';
COMMENT ON COLUMN edfi.AssessmentAdministrationParticipationAdministrationPoint_c63833.AdministrationIdentifier IS 'The title or name of the assessment in the context of its administration.';
COMMENT ON COLUMN edfi.AssessmentAdministrationParticipationAdministrationPoint_c63833.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentAdministrationParticipationAdministrationPoint_c63833.AssigningEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.AssessmentAdministrationParticipationAdministrationPoint_c63833.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentAdministrationParticipationAdministrationPoint_c63833.ParticipatingEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.AssessmentAdministrationParticipationAdministrationPoint_c63833.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.AssessmentAdministrationParticipationAdministrationPoint_c63833.ElectronicMailAddress IS 'The email address for the contact.';
COMMENT ON COLUMN edfi.AssessmentAdministrationParticipationAdministrationPoint_c63833.FirstName IS 'The contact''s first name.';
COMMENT ON COLUMN edfi.AssessmentAdministrationParticipationAdministrationPoint_c63833.LastSurname IS 'The contact''s last name.';
COMMENT ON COLUMN edfi.AssessmentAdministrationParticipationAdministrationPoint_c63833.LoginId IS 'The login ID for the user; used for security access control interface.';

-- Extended Properties [edfi].[AssessmentAdministrationPeriod] --
COMMENT ON TABLE edfi.AssessmentAdministrationPeriod IS 'The anticipated dates for the assessment or administration window.';
COMMENT ON COLUMN edfi.AssessmentAdministrationPeriod.AdministrationIdentifier IS 'The title or name of the assessment in the context of its administration.';
COMMENT ON COLUMN edfi.AssessmentAdministrationPeriod.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentAdministrationPeriod.AssigningEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.AssessmentAdministrationPeriod.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentAdministrationPeriod.BeginDate IS 'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.AssessmentAdministrationPeriod.EndDate IS 'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[AssessmentAssessedGradeLevel] --
COMMENT ON TABLE edfi.AssessmentAssessedGradeLevel IS 'The grade level(s) for which an assessment is designed. The semantics of null is assumed to mean that the assessment is not associated with any grade level.';
COMMENT ON COLUMN edfi.AssessmentAssessedGradeLevel.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentAssessedGradeLevel.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentAssessedGradeLevel.GradeLevelDescriptorId IS 'The grade level(s) for which an assessment is designed. The semantics of null is assumed to mean that the assessment is not associated with any grade level.';

-- Extended Properties [edfi].[AssessmentBatteryPart] --
COMMENT ON TABLE edfi.AssessmentBatteryPart IS 'The parts organized for administering an assessessment which together provide a comprehensive assessment of the students.';
COMMENT ON COLUMN edfi.AssessmentBatteryPart.AssessmentBatteryPartName IS 'The name of the part of an assessment battery.';
COMMENT ON COLUMN edfi.AssessmentBatteryPart.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentBatteryPart.Namespace IS 'Namespace for the assessment.';

-- Extended Properties [edfi].[AssessmentBatteryPartObjectiveAssessment] --
COMMENT ON TABLE edfi.AssessmentBatteryPartObjectiveAssessment IS 'A reference to the objective assessment(s) that are administered by the assessment battery part.';
COMMENT ON COLUMN edfi.AssessmentBatteryPartObjectiveAssessment.AssessmentBatteryPartName IS 'The name of the part of an assessment battery.';
COMMENT ON COLUMN edfi.AssessmentBatteryPartObjectiveAssessment.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentBatteryPartObjectiveAssessment.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentBatteryPartObjectiveAssessment.IdentificationCode IS 'A unique number or alphanumeric code assigned to an objective assessment by a school, school system, a state, or other agency or entity.';

-- Extended Properties [edfi].[AssessmentCategoryDescriptor] --
COMMENT ON TABLE edfi.AssessmentCategoryDescriptor IS 'This descriptor holds the category of an assessment based on format and content.';
COMMENT ON COLUMN edfi.AssessmentCategoryDescriptor.AssessmentCategoryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AssessmentContentStandard] --
COMMENT ON TABLE edfi.AssessmentContentStandard IS 'An indication as to whether an assessment conforms to a standard (e.g., local standard, statewide standard, regional standard, association standard).';
COMMENT ON COLUMN edfi.AssessmentContentStandard.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentContentStandard.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentContentStandard.BeginDate IS 'The beginning of the period during which this learning standard document is intended for use.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.AssessmentContentStandard.EndDate IS 'The end of the period during which this learning standard document is intended for use.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.AssessmentContentStandard.MandatingEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.AssessmentContentStandard.PublicationDate IS 'The date on which this content was first published.';
COMMENT ON COLUMN edfi.AssessmentContentStandard.PublicationStatusDescriptorId IS 'The publication status of the document (i.e., Adopted, Draft, Published, Deprecated, Unknown).';
COMMENT ON COLUMN edfi.AssessmentContentStandard.PublicationYear IS 'The year at which this content was first published.';
COMMENT ON COLUMN edfi.AssessmentContentStandard.Title IS 'The name of the content standard, for example Common Core.';
COMMENT ON COLUMN edfi.AssessmentContentStandard.URI IS 'An unambiguous reference to the standards using a network-resolvable URI.';
COMMENT ON COLUMN edfi.AssessmentContentStandard.Version IS 'The version identifier for the content.';

-- Extended Properties [edfi].[AssessmentContentStandardAuthor] --
COMMENT ON TABLE edfi.AssessmentContentStandardAuthor IS 'The person or organization chiefly responsible for the intellectual content of the standard.';
COMMENT ON COLUMN edfi.AssessmentContentStandardAuthor.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentContentStandardAuthor.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentContentStandardAuthor.Author IS 'The person or organization chiefly responsible for the intellectual content of the standard.';

-- Extended Properties [edfi].[AssessmentIdentificationCode] --
COMMENT ON TABLE edfi.AssessmentIdentificationCode IS 'A unique number or alphanumeric code assigned to an assessment by a school, school system, a state, or other agency or entity.';
COMMENT ON COLUMN edfi.AssessmentIdentificationCode.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentIdentificationCode.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentIdentificationCode.AssessmentIdentificationSystemDescriptorId IS 'A coding scheme that is used for identification and record-keeping purposes by schools, social services, or other agencies to refer to an assessment.';
COMMENT ON COLUMN edfi.AssessmentIdentificationCode.AssigningOrganizationIdentificationCode IS 'The organization code or name assigning the assessment identification code.';
COMMENT ON COLUMN edfi.AssessmentIdentificationCode.IdentificationCode IS 'A unique number or alphanumeric code assigned to an assessment by a school, school system, state, or other agency or entity.';

-- Extended Properties [edfi].[AssessmentIdentificationSystemDescriptor] --
COMMENT ON TABLE edfi.AssessmentIdentificationSystemDescriptor IS 'This descriptor holds a coding scheme that is used for identification and record-keeping purposes by schools, social services or other agencies to refer to an assessment.';
COMMENT ON COLUMN edfi.AssessmentIdentificationSystemDescriptor.AssessmentIdentificationSystemDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AssessmentItem] --
COMMENT ON TABLE edfi.AssessmentItem IS 'This entity represents one of many single measures that make up an assessment.';
COMMENT ON COLUMN edfi.AssessmentItem.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentItem.IdentificationCode IS 'A unique number or alphanumeric code assigned to a space, room, site, building, individual, organization, program, or institution by a school, school system, state, or other agency or entity.';
COMMENT ON COLUMN edfi.AssessmentItem.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentItem.AssessmentItemCategoryDescriptorId IS 'Category or type of the assessment item.';
COMMENT ON COLUMN edfi.AssessmentItem.AssessmentItemURI IS 'The URI (typical a URL) pointing to the entry in an assessment item bank, which describes this content item.';
COMMENT ON COLUMN edfi.AssessmentItem.ExpectedTimeAssessed IS 'The duration allotted for the assessment item expressed in minutes.';
COMMENT ON COLUMN edfi.AssessmentItem.ItemText IS 'The text of the item.';
COMMENT ON COLUMN edfi.AssessmentItem.MaxRawScore IS 'The maximum raw score achievable across all assessment items that are correct and scored at the maximum.';
COMMENT ON COLUMN edfi.AssessmentItem.Nomenclature IS 'Reflects the specific nomenclature used for assessment item.';

-- Extended Properties [edfi].[AssessmentItemCategoryDescriptor] --
COMMENT ON TABLE edfi.AssessmentItemCategoryDescriptor IS 'Category or type of the assessment item.';
COMMENT ON COLUMN edfi.AssessmentItemCategoryDescriptor.AssessmentItemCategoryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AssessmentItemLearningStandard] --
COMMENT ON TABLE edfi.AssessmentItemLearningStandard IS 'Learning standard tested by this item.';
COMMENT ON COLUMN edfi.AssessmentItemLearningStandard.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentItemLearningStandard.IdentificationCode IS 'A unique number or alphanumeric code assigned to a space, room, site, building, individual, organization, program, or institution by a school, school system, state, or other agency or entity.';
COMMENT ON COLUMN edfi.AssessmentItemLearningStandard.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentItemLearningStandard.LearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';

-- Extended Properties [edfi].[AssessmentItemPossibleResponse] --
COMMENT ON TABLE edfi.AssessmentItemPossibleResponse IS 'A possible response to an assessment item.';
COMMENT ON COLUMN edfi.AssessmentItemPossibleResponse.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentItemPossibleResponse.IdentificationCode IS 'A unique number or alphanumeric code assigned to a space, room, site, building, individual, organization, program, or institution by a school, school system, state, or other agency or entity.';
COMMENT ON COLUMN edfi.AssessmentItemPossibleResponse.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentItemPossibleResponse.ResponseValue IS 'The response value, often an option number or code value (e.g., 1, 2, A, B, true, false).';
COMMENT ON COLUMN edfi.AssessmentItemPossibleResponse.CorrectResponse IS 'Indicates the response is correct.';
COMMENT ON COLUMN edfi.AssessmentItemPossibleResponse.ResponseDescription IS 'Additional text provided to define the response value.';

-- Extended Properties [edfi].[AssessmentItemResultDescriptor] --
COMMENT ON TABLE edfi.AssessmentItemResultDescriptor IS 'The analyzed result of a student''s response to an assessment item.. For example:
    Correct
    Incorrect
    Met standard
    ...';
COMMENT ON COLUMN edfi.AssessmentItemResultDescriptor.AssessmentItemResultDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AssessmentLanguage] --
COMMENT ON TABLE edfi.AssessmentLanguage IS 'An indication of the languages in which the assessment is designed.';
COMMENT ON COLUMN edfi.AssessmentLanguage.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentLanguage.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentLanguage.LanguageDescriptorId IS 'An indication of the languages in which the assessment is designed.';

-- Extended Properties [edfi].[AssessmentPerformanceLevel] --
COMMENT ON TABLE edfi.AssessmentPerformanceLevel IS 'Definition of the performance levels and the associated cut scores. Three styles are supported: 1. Specification of performance level by minimum and maximum score, 2. Specification of performance level by cut score, using only minimum score, 3. Specification of performance level without any mapping to scores.';
COMMENT ON COLUMN edfi.AssessmentPerformanceLevel.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentPerformanceLevel.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentPerformanceLevel.AssessmentReportingMethodDescriptorId IS 'The method that the instructor of the class uses to report the performance and achievement of all students. It may be a qualitative method such as individualized teacher comments or a quantitative method such as a letter or numerical grade. In some cases, more than one type of reporting method may be used.';
COMMENT ON COLUMN edfi.AssessmentPerformanceLevel.PerformanceLevelDescriptorId IS 'The performance level(s) defined for the assessment.';
COMMENT ON COLUMN edfi.AssessmentPerformanceLevel.MaximumScore IS 'The maximum score to make the indicated level of performance.';
COMMENT ON COLUMN edfi.AssessmentPerformanceLevel.MinimumScore IS 'The minimum score required to make the indicated level of performance.';
COMMENT ON COLUMN edfi.AssessmentPerformanceLevel.PerformanceLevelIndicatorName IS 'The name of the indicator being measured for a collection of performance level values.';
COMMENT ON COLUMN edfi.AssessmentPerformanceLevel.ResultDatatypeTypeDescriptorId IS 'The datatype of the result. The results can be expressed as a number, percentile, range, level, etc.';

-- Extended Properties [edfi].[AssessmentPeriod] --
COMMENT ON TABLE edfi.AssessmentPeriod IS 'The period or window in which an assessment is supposed to be administered.';
COMMENT ON COLUMN edfi.AssessmentPeriod.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentPeriod.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentPeriod.AssessmentPeriodDescriptorId IS 'The period of time in which an assessment is supposed to be administered (e.g., Beginning of Year, Middle of Year, End of Year).';
COMMENT ON COLUMN edfi.AssessmentPeriod.BeginDate IS 'The first date the assessment is to be administered.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.AssessmentPeriod.EndDate IS 'The last date the assessment is to be administered.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[AssessmentPeriodDescriptor] --
COMMENT ON TABLE edfi.AssessmentPeriodDescriptor IS 'This descriptor holds the period of time window in which an assessment is supposed to be administered.';
COMMENT ON COLUMN edfi.AssessmentPeriodDescriptor.AssessmentPeriodDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AssessmentPlatformType] --
COMMENT ON TABLE edfi.AssessmentPlatformType IS 'The platforms with which the assessment may be delivered.';
COMMENT ON COLUMN edfi.AssessmentPlatformType.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentPlatformType.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentPlatformType.PlatformTypeDescriptorId IS 'The platforms with which the assessment may be delivered.';

-- Extended Properties [edfi].[AssessmentProgram] --
COMMENT ON TABLE edfi.AssessmentProgram IS 'The programs associated with the assessment.';
COMMENT ON COLUMN edfi.AssessmentProgram.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentProgram.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentProgram.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.AssessmentProgram.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.AssessmentProgram.ProgramTypeDescriptorId IS 'The type of program.';

-- Extended Properties [edfi].[AssessmentReportingMethodDescriptor] --
COMMENT ON TABLE edfi.AssessmentReportingMethodDescriptor IS 'This descriptor defines the method that the instructor of the class uses to report the performance and achievement of all students. It may be a qualitative method such as individualized teacher comments or a quantitative method such as a letter or a numerical grade.';
COMMENT ON COLUMN edfi.AssessmentReportingMethodDescriptor.AssessmentReportingMethodDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AssessmentScore] --
COMMENT ON TABLE edfi.AssessmentScore IS 'Definition of the scores to be expected from this assessment.';
COMMENT ON COLUMN edfi.AssessmentScore.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentScore.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentScore.AssessmentReportingMethodDescriptorId IS 'The method that the administrator of the assessment uses to report the performance and achievement of all students. It may be a qualitative method such as performance level descriptors or a quantitative method such as a numerical grade or cut score. More than one type of reporting method may be used.';
COMMENT ON COLUMN edfi.AssessmentScore.MaximumScore IS 'The maximum score possible on the assessment.';
COMMENT ON COLUMN edfi.AssessmentScore.MinimumScore IS 'The minimum score possible on the assessment.';
COMMENT ON COLUMN edfi.AssessmentScore.ResultDatatypeTypeDescriptorId IS 'The datatype of the result. The results can be expressed as a number, percentile, range, level, etc.';

-- Extended Properties [edfi].[AssessmentScoreRangeLearningStandard] --
COMMENT ON TABLE edfi.AssessmentScoreRangeLearningStandard IS 'Score ranges of an assessment associated with one or more learning standards.';
COMMENT ON COLUMN edfi.AssessmentScoreRangeLearningStandard.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentScoreRangeLearningStandard.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentScoreRangeLearningStandard.ScoreRangeId IS 'A unique number or alphanumeric code assigned to the score range associated with one or more learning standards.';
COMMENT ON COLUMN edfi.AssessmentScoreRangeLearningStandard.AssessmentReportingMethodDescriptorId IS 'The assessment reporting method defined (e.g., scale score, RIT scale score) associated with the referenced learning standard(s).';
COMMENT ON COLUMN edfi.AssessmentScoreRangeLearningStandard.IdentificationCode IS 'A unique number or alphanumeric code assigned to an objective assessment by a school, school system, a state, or other agency or entity.';
COMMENT ON COLUMN edfi.AssessmentScoreRangeLearningStandard.MaximumScore IS 'The maximum score in the score range.';
COMMENT ON COLUMN edfi.AssessmentScoreRangeLearningStandard.MinimumScore IS 'The minimum score in the score range.';

-- Extended Properties [edfi].[AssessmentScoreRangeLearningStandardLearningStandard] --
COMMENT ON TABLE edfi.AssessmentScoreRangeLearningStandardLearningStandard IS 'Learning standard associated with the score range.';
COMMENT ON COLUMN edfi.AssessmentScoreRangeLearningStandardLearningStandard.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentScoreRangeLearningStandardLearningStandard.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentScoreRangeLearningStandardLearningStandard.ScoreRangeId IS 'A unique number or alphanumeric code assigned to the score range associated with one or more learning standards.';
COMMENT ON COLUMN edfi.AssessmentScoreRangeLearningStandardLearningStandard.LearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';

-- Extended Properties [edfi].[AssessmentSection] --
COMMENT ON TABLE edfi.AssessmentSection IS 'The Section(s) to which the assessment is associated.';
COMMENT ON COLUMN edfi.AssessmentSection.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.AssessmentSection.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.AssessmentSection.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.AssessmentSection.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.AssessmentSection.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.AssessmentSection.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.AssessmentSection.SessionName IS 'The identifier for the calendar for the academic session.';

-- Extended Properties [edfi].[AssignmentLateStatusDescriptor] --
COMMENT ON TABLE edfi.AssignmentLateStatusDescriptor IS 'Status of whether the assignment was submitted after the due date and/or marked as late.';
COMMENT ON COLUMN edfi.AssignmentLateStatusDescriptor.AssignmentLateStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AttemptStatusDescriptor] --
COMMENT ON TABLE edfi.AttemptStatusDescriptor IS 'This descriptor describes a student''s completion status for a section.';
COMMENT ON COLUMN edfi.AttemptStatusDescriptor.AttemptStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[AttendanceEventCategoryDescriptor] --
COMMENT ON TABLE edfi.AttendanceEventCategoryDescriptor IS 'This descriptor holds the category of the attendance event (e.g., tardy).';
COMMENT ON COLUMN edfi.AttendanceEventCategoryDescriptor.AttendanceEventCategoryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[BackgroundCheckStatusDescriptor] --
COMMENT ON TABLE edfi.BackgroundCheckStatusDescriptor IS 'This descriptor holds the status of the background check.';
COMMENT ON COLUMN edfi.BackgroundCheckStatusDescriptor.BackgroundCheckStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[BackgroundCheckTypeDescriptor] --
COMMENT ON TABLE edfi.BackgroundCheckTypeDescriptor IS 'This descriptor defines the classification of the background check a person receives.';
COMMENT ON COLUMN edfi.BackgroundCheckTypeDescriptor.BackgroundCheckTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[BalanceSheetDimension] --
COMMENT ON TABLE edfi.BalanceSheetDimension IS 'The NCES balance sheet accounting dimension, used to track financial transactions for each fund. These financial statements only report assets, deferred outflows of resources, liabilities, deferred inflows of resources, and equity accounts. The statements are considered snapshots of how these accounts stand as of a certain point in time.';
COMMENT ON COLUMN edfi.BalanceSheetDimension.Code IS 'The code representation of the account balance sheet dimension.';
COMMENT ON COLUMN edfi.BalanceSheetDimension.FiscalYear IS 'The fiscal year for which the account balance sheet dimension is valid.';
COMMENT ON COLUMN edfi.BalanceSheetDimension.CodeName IS 'A description of the account balance sheet dimension.';

-- Extended Properties [edfi].[BalanceSheetDimensionReportingTag] --
COMMENT ON TABLE edfi.BalanceSheetDimensionReportingTag IS 'Optional tag for accountability reporting.';
COMMENT ON COLUMN edfi.BalanceSheetDimensionReportingTag.Code IS 'The code representation of the account balance sheet dimension.';
COMMENT ON COLUMN edfi.BalanceSheetDimensionReportingTag.FiscalYear IS 'The fiscal year for which the account balance sheet dimension is valid.';
COMMENT ON COLUMN edfi.BalanceSheetDimensionReportingTag.ReportingTagDescriptorId IS 'Optional tag for accountability reporting.';

-- Extended Properties [edfi].[BarrierToInternetAccessInResidenceDescriptor] --
COMMENT ON TABLE edfi.BarrierToInternetAccessInResidenceDescriptor IS 'An indication of the barrier to having internet access in the student’s primary place of residence.';
COMMENT ON COLUMN edfi.BarrierToInternetAccessInResidenceDescriptor.BarrierToInternetAccessInResidenceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[BehaviorDescriptor] --
COMMENT ON TABLE edfi.BehaviorDescriptor IS 'This descriptor holds the categories of behavior describing a discipline incident.';
COMMENT ON COLUMN edfi.BehaviorDescriptor.BehaviorDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[BellSchedule] --
COMMENT ON TABLE edfi.BellSchedule IS 'This entity represents the schedule of class period meeting times.';
COMMENT ON COLUMN edfi.BellSchedule.BellScheduleName IS 'Name or title of the bell schedule.';
COMMENT ON COLUMN edfi.BellSchedule.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.BellSchedule.AlternateDayName IS 'An alternate name for the day (e.g., Red, Blue).';
COMMENT ON COLUMN edfi.BellSchedule.EndTime IS 'An indication of the time of day the bell schedule ends.';
COMMENT ON COLUMN edfi.BellSchedule.StartTime IS 'An indication of the time of day the bell schedule begins.';
COMMENT ON COLUMN edfi.BellSchedule.TotalInstructionalTime IS 'The total instructional time in minutes per day for the bell schedule.';

-- Extended Properties [edfi].[BellScheduleClassPeriod] --
COMMENT ON TABLE edfi.BellScheduleClassPeriod IS 'The class periods that compose this bell schedule.';
COMMENT ON COLUMN edfi.BellScheduleClassPeriod.BellScheduleName IS 'Name or title of the bell schedule.';
COMMENT ON COLUMN edfi.BellScheduleClassPeriod.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.BellScheduleClassPeriod.ClassPeriodName IS 'An indication of the portion of a typical daily session in which students receive instruction in a specified subject (e.g., morning, sixth period, block period, or AB schedules).';

-- Extended Properties [edfi].[BellScheduleDate] --
COMMENT ON TABLE edfi.BellScheduleDate IS 'The dates for which the bell schedule applies.';
COMMENT ON COLUMN edfi.BellScheduleDate.BellScheduleName IS 'Name or title of the bell schedule.';
COMMENT ON COLUMN edfi.BellScheduleDate.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.BellScheduleDate.Date IS 'The dates for which the bell schedule applies.';

-- Extended Properties [edfi].[BellScheduleGradeLevel] --
COMMENT ON TABLE edfi.BellScheduleGradeLevel IS 'The grade levels the particular bell schedule applies to.';
COMMENT ON COLUMN edfi.BellScheduleGradeLevel.BellScheduleName IS 'Name or title of the bell schedule.';
COMMENT ON COLUMN edfi.BellScheduleGradeLevel.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.BellScheduleGradeLevel.GradeLevelDescriptorId IS 'The grade levels the particular bell schedule applies to.';

-- Extended Properties [edfi].[BusRouteDescriptor] --
COMMENT ON TABLE edfi.BusRouteDescriptor IS 'Identifies the specific route taken by a bus for student transportation.';
COMMENT ON COLUMN edfi.BusRouteDescriptor.BusRouteDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[Calendar] --
COMMENT ON TABLE edfi.Calendar IS 'A set of dates associated with an organization.';
COMMENT ON COLUMN edfi.Calendar.CalendarCode IS 'The identifier for the calendar.';
COMMENT ON COLUMN edfi.Calendar.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.Calendar.SchoolYear IS 'The identifier for the school year associated with the calendar.';
COMMENT ON COLUMN edfi.Calendar.CalendarTypeDescriptorId IS 'Indicates the type of calendar.';

-- Extended Properties [edfi].[CalendarDate] --
COMMENT ON TABLE edfi.CalendarDate IS 'The type of scheduled or unscheduled event for the day.';
COMMENT ON COLUMN edfi.CalendarDate.CalendarCode IS 'The identifier for the calendar.';
COMMENT ON COLUMN edfi.CalendarDate.Date IS 'The month, day, and year of the calendar event.';
COMMENT ON COLUMN edfi.CalendarDate.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.CalendarDate.SchoolYear IS 'The identifier for the school year associated with the calendar.';

-- Extended Properties [edfi].[CalendarDateCalendarEvent] --
COMMENT ON TABLE edfi.CalendarDateCalendarEvent IS 'The type of scheduled or unscheduled event for the day.';
COMMENT ON COLUMN edfi.CalendarDateCalendarEvent.CalendarCode IS 'The identifier for the calendar.';
COMMENT ON COLUMN edfi.CalendarDateCalendarEvent.Date IS 'The month, day, and year of the calendar event.';
COMMENT ON COLUMN edfi.CalendarDateCalendarEvent.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.CalendarDateCalendarEvent.SchoolYear IS 'The identifier for the school year associated with the calendar.';
COMMENT ON COLUMN edfi.CalendarDateCalendarEvent.CalendarEventDescriptorId IS 'The type of scheduled or unscheduled event for the day.';

-- Extended Properties [edfi].[CalendarEventDescriptor] --
COMMENT ON TABLE edfi.CalendarEventDescriptor IS 'This descriptor holds the types of scheduled or unscheduled event for the day (e.g., Instructional day, Teacher only day, Holiday, Make-up day, Weather day, Student late arrival/early dismissal day).';
COMMENT ON COLUMN edfi.CalendarEventDescriptor.CalendarEventDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CalendarGradeLevel] --
COMMENT ON TABLE edfi.CalendarGradeLevel IS 'Indicates the grade level associated with the calendar.';
COMMENT ON COLUMN edfi.CalendarGradeLevel.CalendarCode IS 'The identifier for the calendar.';
COMMENT ON COLUMN edfi.CalendarGradeLevel.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.CalendarGradeLevel.SchoolYear IS 'The identifier for the school year associated with the calendar.';
COMMENT ON COLUMN edfi.CalendarGradeLevel.GradeLevelDescriptorId IS 'Indicates the grade level associated with the calendar.';

-- Extended Properties [edfi].[CalendarTypeDescriptor] --
COMMENT ON TABLE edfi.CalendarTypeDescriptor IS 'This descriptor defines the calendar types.';
COMMENT ON COLUMN edfi.CalendarTypeDescriptor.CalendarTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[Candidate] --
COMMENT ON TABLE edfi.Candidate IS 'A candidate is both a person enrolled in a educator preparation program and a candidate to become an educator.';
COMMENT ON COLUMN edfi.Candidate.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.Candidate.BirthCity IS 'The city the student was born in.';
COMMENT ON COLUMN edfi.Candidate.BirthCountryDescriptorId IS 'The country in which an individual is born. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.Candidate.BirthDate IS 'The month, day, and year on which an individual was born.';
COMMENT ON COLUMN edfi.Candidate.BirthInternationalProvince IS 'For students born outside of the U.S., the Province or jurisdiction in which an individual is born.';
COMMENT ON COLUMN edfi.Candidate.BirthSexDescriptorId IS 'A person''s sex at birth.';
COMMENT ON COLUMN edfi.Candidate.BirthStateAbbreviationDescriptorId IS 'The abbreviation for the name of the state (within the United States) or extra-state jurisdiction in which an individual was born.';
COMMENT ON COLUMN edfi.Candidate.CitizenshipStatusDescriptorId IS 'An indicator of whether or not the person is a U.S. citizen.';
COMMENT ON COLUMN edfi.Candidate.DateEnteredUS IS 'For students born outside of the U.S., the date the student entered the U.S.';
COMMENT ON COLUMN edfi.Candidate.DisplacementStatus IS 'Indicates a state health or weather related event that displaces a group of students, and may require additional funding, educational, or social services.';
COMMENT ON COLUMN edfi.Candidate.EconomicDisadvantageDescriptorId IS 'An indication of inadequate financial condition of an individual''s family, as determined by family income, number of family members/dependents, participation in public assistance programs, and/or other characteristics considered relevant by federal, state, and local policy.';
COMMENT ON COLUMN edfi.Candidate.EnglishLanguageExamDescriptorId IS 'Indicates that an individual passed, failed, or did not take an English Language assessment.';
COMMENT ON COLUMN edfi.Candidate.FirstGenerationStudent IS 'Indicates whether an individual is a first-generation college student.';
COMMENT ON COLUMN edfi.Candidate.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.Candidate.GenderIdentity IS 'The gender the candidate identifies themselves as.';
COMMENT ON COLUMN edfi.Candidate.GenerationCodeSuffix IS 'An appendage, if any, used to denote an individual''s generation in his family (e.g., Jr., Sr., III).';
COMMENT ON COLUMN edfi.Candidate.HispanicLatinoEthnicity IS 'An indication that the individual traces his or her origin or descent to Mexico, Puerto Rico, Cuba, Central, and South America, and other Spanish cultures, regardless of race. The term, "Spanish origin," can be used in addition to "Hispanic or Latino."';
COMMENT ON COLUMN edfi.Candidate.LastSurname IS 'The name borne in common by members of a family.';
COMMENT ON COLUMN edfi.Candidate.LimitedEnglishProficiencyDescriptorId IS 'Indicates whether the individual has been identified as limited English proficient (LEP) by the Language Proficiency Assessment Committee (LPAC), or is English proficient.';
COMMENT ON COLUMN edfi.Candidate.LoginId IS 'The login ID for the user; used for security access control interface.';
COMMENT ON COLUMN edfi.Candidate.MaidenName IS 'The individual''s maiden name.';
COMMENT ON COLUMN edfi.Candidate.MiddleName IS 'A secondary name given to an individual at birth, baptism, or during another naming ceremony.';
COMMENT ON COLUMN edfi.Candidate.MultipleBirthStatus IS 'Indicator of whether the student was born with other siblings (i.e., twins, triplets, etc.)';
COMMENT ON COLUMN edfi.Candidate.PersonalTitlePrefix IS 'A prefix used to denote the title, degree, position, or seniority of the individual.';
COMMENT ON COLUMN edfi.Candidate.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.Candidate.PreferredFirstName IS 'The first name the individual prefers, if different from their legal first name';
COMMENT ON COLUMN edfi.Candidate.PreferredLastSurname IS 'The last name the individual prefers, if different from their legal last name';
COMMENT ON COLUMN edfi.Candidate.PreviousCareerDescriptorId IS 'The career previous for an individual.';
COMMENT ON COLUMN edfi.Candidate.ProfileThumbnail IS 'Locator for the candidate''s photo.';
COMMENT ON COLUMN edfi.Candidate.SexDescriptorId IS 'The sex of the person.';
COMMENT ON COLUMN edfi.Candidate.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.Candidate.TuitionCost IS 'The tuition for a person''s participation in a program, service. or course.';

-- Extended Properties [edfi].[CandidateAddress] --
COMMENT ON TABLE edfi.CandidateAddress IS 'The set of elements that describes an address, including the street address, city, state, and ZIP code.';
COMMENT ON COLUMN edfi.CandidateAddress.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateAddress.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.CandidateAddress.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.CandidateAddress.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.CandidateAddress.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.CandidateAddress.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.CandidateAddress.ApartmentRoomSuiteNumber IS 'The apartment, room, or suite number of an address.';
COMMENT ON COLUMN edfi.CandidateAddress.BuildingSiteNumber IS 'The number of the building on the site, if more than one building shares the same address.';
COMMENT ON COLUMN edfi.CandidateAddress.CongressionalDistrict IS 'The congressional district in which an address is located.';
COMMENT ON COLUMN edfi.CandidateAddress.CountyFIPSCode IS 'The Federal Information Processing Standards (FIPS) numeric code for the county issued by the National Institute of Standards and Technology (NIST). Counties are considered to be the "first-order subdivisions" of each State and statistically equivalent entity, regardless of their local designations (county, parish, borough, etc.) Counties in different States will have the same code. A unique county number is created when combined with the 2-digit FIPS State Code.';
COMMENT ON COLUMN edfi.CandidateAddress.DoNotPublishIndicator IS 'An indication that the address should not be published.';
COMMENT ON COLUMN edfi.CandidateAddress.Latitude IS 'The geographic latitude of the physical address.';
COMMENT ON COLUMN edfi.CandidateAddress.LocaleDescriptorId IS 'A general geographic indicator that categorizes U.S. territory (e.g., City, Suburban).';
COMMENT ON COLUMN edfi.CandidateAddress.Longitude IS 'The geographic longitude of the physical address.';
COMMENT ON COLUMN edfi.CandidateAddress.NameOfCounty IS 'The name of the county, parish, borough, or comparable unit (within a state) in which an address is located.';

-- Extended Properties [edfi].[CandidateAddressCharacteristic] --
COMMENT ON TABLE edfi.CandidateAddressCharacteristic IS 'The address characteristic mainly to reflect if Primary and type of communication to be received, e.g.: Primary, Validated, Gets Copy of Report, Discipline Correspondence.';
COMMENT ON COLUMN edfi.CandidateAddressCharacteristic.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateAddressCharacteristic.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.CandidateAddressCharacteristic.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.CandidateAddressCharacteristic.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.CandidateAddressCharacteristic.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.CandidateAddressCharacteristic.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.CandidateAddressCharacteristic.AddressCharacteristicDescriptorId IS 'The address characteristic mainly to reflect if Primary and type of communication to be received, e.g.: Primary, Validated, Gets Copy of Report, Discipline Correspondence.';

-- Extended Properties [edfi].[CandidateAddressPeriod] --
COMMENT ON TABLE edfi.CandidateAddressPeriod IS 'The time periods for which the address is valid. For physical addresses, the periods in which the person lived at that address.';
COMMENT ON COLUMN edfi.CandidateAddressPeriod.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateAddressPeriod.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.CandidateAddressPeriod.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.CandidateAddressPeriod.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.CandidateAddressPeriod.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.CandidateAddressPeriod.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.CandidateAddressPeriod.BeginDate IS 'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateAddressPeriod.EndDate IS 'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[CandidateBackgroundCheck] --
COMMENT ON TABLE edfi.CandidateBackgroundCheck IS 'Applicant background check history and disposition.';
COMMENT ON COLUMN edfi.CandidateBackgroundCheck.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateBackgroundCheck.BackgroundCheckCompletedDate IS 'The date the background check was completed.';
COMMENT ON COLUMN edfi.CandidateBackgroundCheck.BackgroundCheckRequestedDate IS 'The date the background check was requested.';
COMMENT ON COLUMN edfi.CandidateBackgroundCheck.BackgroundCheckStatusDescriptorId IS 'The status of the background check.';
COMMENT ON COLUMN edfi.CandidateBackgroundCheck.BackgroundCheckTypeDescriptorId IS 'The type of background check.';
COMMENT ON COLUMN edfi.CandidateBackgroundCheck.Fingerprint IS 'Indicates that a person has or has not completed a fingerprint.';

-- Extended Properties [edfi].[CandidateCharacteristic] --
COMMENT ON TABLE edfi.CandidateCharacteristic IS 'Reflects important characteristics of the candidate.';
COMMENT ON COLUMN edfi.CandidateCharacteristic.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateCharacteristic.CandidateCharacteristicDescriptorId IS 'The characteristic designated for the candidate.';
COMMENT ON COLUMN edfi.CandidateCharacteristic.BeginDate IS 'The date the characteristic was designated. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateCharacteristic.DesignatedBy IS 'The person, organization, or department that designated the characteristic.';
COMMENT ON COLUMN edfi.CandidateCharacteristic.EndDate IS 'The date the characteristic was removed. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[CandidateCharacteristicDescriptor] --
COMMENT ON TABLE edfi.CandidateCharacteristicDescriptor IS 'Reflects important charactersitics of a candidate.';
COMMENT ON COLUMN edfi.CandidateCharacteristicDescriptor.CandidateCharacteristicDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CandidateDisability] --
COMMENT ON TABLE edfi.CandidateDisability IS 'The disability condition(s) that best describes an individual''s impairment.';
COMMENT ON COLUMN edfi.CandidateDisability.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateDisability.DisabilityDescriptorId IS 'A disability category that describes a individual''s impairment.';
COMMENT ON COLUMN edfi.CandidateDisability.DisabilityDeterminationSourceTypeDescriptorId IS 'The source that provided the disability determination.';
COMMENT ON COLUMN edfi.CandidateDisability.DisabilityDiagnosis IS 'A description of the disability diagnosis.';
COMMENT ON COLUMN edfi.CandidateDisability.OrderOfDisability IS 'The order by severity of individual''s disabilities: 1- Primary, 2 -  Secondary, 3 - Tertiary, etc.';

-- Extended Properties [edfi].[CandidateDisabilityDesignation] --
COMMENT ON TABLE edfi.CandidateDisabilityDesignation IS 'Whether the disability is IDEA, Section 504, or other disability designation.';
COMMENT ON COLUMN edfi.CandidateDisabilityDesignation.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateDisabilityDesignation.DisabilityDescriptorId IS 'A disability category that describes a individual''s impairment.';
COMMENT ON COLUMN edfi.CandidateDisabilityDesignation.DisabilityDesignationDescriptorId IS 'Whether the disability is IDEA, Section 504, or other disability designation.';

-- Extended Properties [edfi].[CandidateEducatorPreparationProgramAssociation] --
COMMENT ON TABLE edfi.CandidateEducatorPreparationProgramAssociation IS 'Information about the association between the educator candidate and the educator preparation program.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociation.BeginDate IS 'The begin date for the association. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociation.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociation.ProgramName IS 'The name of the educator preparation program.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociation.ApplicantProfileIdentifier IS 'Identifier assigned to a person making formal application for entrance into a program or an open staff position.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociation.ApplicationIdentifier IS 'Identifier assigned to the application for a candidate or open staff position.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociation.EndDate IS 'The end date for the association. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociation.EPPProgramPathwayDescriptorId IS 'The program pathway the candidate is following.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociation.ReasonExitedDescriptorId IS 'The reason exited for the association.';

-- Extended Properties [edfi].[CandidateEducatorPreparationProgramAssociationCandidateI_0d7c2b] --
COMMENT ON TABLE edfi.CandidateEducatorPreparationProgramAssociationCandidateI_0d7c2b IS 'Indicator(s) or metric(s) computed for the candidate in the educator preparation program.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCandidateI_0d7c2b.BeginDate IS 'The begin date for the association. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCandidateI_0d7c2b.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCandidateI_0d7c2b.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCandidateI_0d7c2b.ProgramName IS 'The name of the educator preparation program.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCandidateI_0d7c2b.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCandidateI_0d7c2b.IndicatorBeginDate IS 'The month, day, and year when the indicator value is valid. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCandidateI_0d7c2b.IndicatorName IS 'The name of the indicator or metric.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCandidateI_0d7c2b.DesignatedBy IS 'The person, organization, or department that designated the program association.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCandidateI_0d7c2b.EndDate IS 'The month, day, and year when the indicator value is no longer valid. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCandidateI_0d7c2b.Indicator IS 'The value of the indicator or metric.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCandidateI_0d7c2b.IndicatorGroup IS 'The name for a group of indicators.';

-- Extended Properties [edfi].[CandidateEducatorPreparationProgramAssociationCohortYear] --
COMMENT ON TABLE edfi.CandidateEducatorPreparationProgramAssociationCohortYear IS 'The type and year of a cohort the student belongs to as determined by the year that student entered a specific grade.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCohortYear.BeginDate IS 'The begin date for the association. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCohortYear.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCohortYear.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCohortYear.ProgramName IS 'The name of the educator preparation program.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCohortYear.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCohortYear.CohortYearTypeDescriptorId IS 'The type of cohort year (9th grade, graduation).';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCohortYear.SchoolYear IS 'The school year associated with the cohort; for example, the intended school year of graduation.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationCohortYear.TermDescriptorId IS 'The term associated with the cohort year; for example, the intended term of graduation.';

-- Extended Properties [edfi].[CandidateEducatorPreparationProgramAssociationDegreeSpec_2501c4] --
COMMENT ON TABLE edfi.CandidateEducatorPreparationProgramAssociationDegreeSpec_2501c4 IS 'Information around the area(s) of specialization for an individual.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationDegreeSpec_2501c4.BeginDate IS 'The begin date for the association. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationDegreeSpec_2501c4.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationDegreeSpec_2501c4.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationDegreeSpec_2501c4.ProgramName IS 'The name of the educator preparation program.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationDegreeSpec_2501c4.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationDegreeSpec_2501c4.MajorSpecialization IS 'The major area for a degree or area of specialization for a certificate.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationDegreeSpec_2501c4.SpecializationBeginDate IS 'The month, day, and year on which the teacher candidate first declared specialization. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationDegreeSpec_2501c4.EndDate IS 'The month, day, and year on which the teacher candidate exited the declared specialization. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateEducatorPreparationProgramAssociationDegreeSpec_2501c4.MinorSpecialization IS 'The minor area for a degree or area of specialization for a certificate.';

-- Extended Properties [edfi].[CandidateElectronicMail] --
COMMENT ON TABLE edfi.CandidateElectronicMail IS 'The numbers, letters, and symbols used to identify an electronic mail (e-mail) user within the network to which the individual or organization belongs.';
COMMENT ON COLUMN edfi.CandidateElectronicMail.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateElectronicMail.ElectronicMailAddress IS 'The electronic mail (e-mail) address listed for an individual or organization.';
COMMENT ON COLUMN edfi.CandidateElectronicMail.ElectronicMailTypeDescriptorId IS 'The type of email listed for an individual or organization. For example: Home/Personal, Work, etc.)';
COMMENT ON COLUMN edfi.CandidateElectronicMail.DoNotPublishIndicator IS 'An indication that the electronic email address should not be published.';
COMMENT ON COLUMN edfi.CandidateElectronicMail.PrimaryEmailAddressIndicator IS 'An indication that the electronic mail address should be used as the principal electronic mail address for an individual or organization.';

-- Extended Properties [edfi].[CandidateEPPProgramDegree] --
COMMENT ON TABLE edfi.CandidateEPPProgramDegree IS 'Details of the educator preparation program degree.';
COMMENT ON COLUMN edfi.CandidateEPPProgramDegree.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateEPPProgramDegree.AcademicSubjectDescriptorId IS 'The description of the content or subject area of a degree.';
COMMENT ON COLUMN edfi.CandidateEPPProgramDegree.EPPDegreeTypeDescriptorId IS 'A code for describing the degree type that a candidate accomplishes.';
COMMENT ON COLUMN edfi.CandidateEPPProgramDegree.GradeLevelDescriptorId IS 'The grade level associated with the degree plan for the candidate.';

-- Extended Properties [edfi].[CandidateIdentificationCode] --
COMMENT ON TABLE edfi.CandidateIdentificationCode IS 'This entity holds different identity codes for a candidate.';
COMMENT ON COLUMN edfi.CandidateIdentificationCode.CandidateIdentificationSystemDescriptorId IS 'A coding scheme that is used for identification and record-keeping.';
COMMENT ON COLUMN edfi.CandidateIdentificationCode.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateIdentificationCode.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CandidateIdentificationCode.AssigningOrganizationIdentificationCode IS 'The organization code or name assigning the IdentificationCode.';
COMMENT ON COLUMN edfi.CandidateIdentificationCode.IdentificationCode IS 'A unique number or alphanumeric code assigned to an individual by a school, LEA, SEA, or other agency.';

-- Extended Properties [edfi].[CandidateIdentificationDocument] --
COMMENT ON TABLE edfi.CandidateIdentificationDocument IS 'Describe the documentation of citizenship.';
COMMENT ON COLUMN edfi.CandidateIdentificationDocument.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateIdentificationDocument.IdentificationDocumentUseDescriptorId IS 'The primary function of the document used for establishing identity.';
COMMENT ON COLUMN edfi.CandidateIdentificationDocument.PersonalInformationVerificationDescriptorId IS 'The category of the document relative to its purpose.';
COMMENT ON COLUMN edfi.CandidateIdentificationDocument.DocumentExpirationDate IS 'The day when the document  expires, if null then never expires.';
COMMENT ON COLUMN edfi.CandidateIdentificationDocument.DocumentTitle IS 'The title of the document given by the issuer.';
COMMENT ON COLUMN edfi.CandidateIdentificationDocument.IssuerCountryDescriptorId IS 'Country of origin of the document. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.CandidateIdentificationDocument.IssuerDocumentIdentificationCode IS 'The unique identifier on the issuer''s identification system.';
COMMENT ON COLUMN edfi.CandidateIdentificationDocument.IssuerName IS 'Name of the entity or institution that issued the document.';

-- Extended Properties [edfi].[CandidateIdentificationSystemDescriptor] --
COMMENT ON TABLE edfi.CandidateIdentificationSystemDescriptor IS 'This descriptor defines the originating record system and code that is used for record-keeping purposes of the student.';
COMMENT ON COLUMN edfi.CandidateIdentificationSystemDescriptor.CandidateIdentificationSystemDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CandidateIndicator] --
COMMENT ON TABLE edfi.CandidateIndicator IS 'Indicator(s) or metric(s) computed for the candidate.';
COMMENT ON COLUMN edfi.CandidateIndicator.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateIndicator.IndicatorBeginDate IS 'The month, day, and year when the indicator value is valid. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateIndicator.IndicatorName IS 'The name of the indicator or metric.';
COMMENT ON COLUMN edfi.CandidateIndicator.DesignatedBy IS 'The person, organization, or department that designated the program association.';
COMMENT ON COLUMN edfi.CandidateIndicator.EndDate IS 'The month, day, and year when the indicator value is no longer valid. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateIndicator.Indicator IS 'The value of the indicator or metric.';
COMMENT ON COLUMN edfi.CandidateIndicator.IndicatorGroup IS 'The name for a group of indicators.';

-- Extended Properties [edfi].[CandidateInternationalAddress] --
COMMENT ON TABLE edfi.CandidateInternationalAddress IS 'The set of elements that describes an international address.';
COMMENT ON COLUMN edfi.CandidateInternationalAddress.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateInternationalAddress.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.CandidateInternationalAddress.AddressLine1 IS 'The first line of the address.';
COMMENT ON COLUMN edfi.CandidateInternationalAddress.AddressLine2 IS 'The second line of the address.';
COMMENT ON COLUMN edfi.CandidateInternationalAddress.AddressLine3 IS 'The third line of the address.';
COMMENT ON COLUMN edfi.CandidateInternationalAddress.AddressLine4 IS 'The fourth line of the address.';
COMMENT ON COLUMN edfi.CandidateInternationalAddress.BeginDate IS 'The first date the address is valid. For physical addresses, the date the individual moved to that address.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateInternationalAddress.CountryDescriptorId IS 'The name of the country. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.CandidateInternationalAddress.EndDate IS 'The last date the address is valid. For physical addresses, the date the individual moved from that address.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateInternationalAddress.Latitude IS 'The geographic latitude of the physical address.';
COMMENT ON COLUMN edfi.CandidateInternationalAddress.Longitude IS 'The geographic longitude of the physical address.';

-- Extended Properties [edfi].[CandidateLanguage] --
COMMENT ON TABLE edfi.CandidateLanguage IS 'The language(s) the individual uses to communicate.';
COMMENT ON COLUMN edfi.CandidateLanguage.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateLanguage.LanguageDescriptorId IS 'A specification of which written or spoken communication is being used.';

-- Extended Properties [edfi].[CandidateLanguageUse] --
COMMENT ON TABLE edfi.CandidateLanguageUse IS 'A description of how the language is used (e.g. Home Language, Native Language, Spoken Language).';
COMMENT ON COLUMN edfi.CandidateLanguageUse.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateLanguageUse.LanguageDescriptorId IS 'A specification of which written or spoken communication is being used.';
COMMENT ON COLUMN edfi.CandidateLanguageUse.LanguageUseDescriptorId IS 'A description of how the language is used (e.g. Home Language, Native Language, Spoken Language).';

-- Extended Properties [edfi].[CandidateOtherName] --
COMMENT ON TABLE edfi.CandidateOtherName IS 'Other names associated with a person.';
COMMENT ON COLUMN edfi.CandidateOtherName.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateOtherName.OtherNameTypeDescriptorId IS 'The types of alternate names for an individual.';
COMMENT ON COLUMN edfi.CandidateOtherName.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.CandidateOtherName.GenerationCodeSuffix IS 'An appendage, if any, used to denote an individual''s generation in his family (e.g., Jr., Sr., III).';
COMMENT ON COLUMN edfi.CandidateOtherName.LastSurname IS 'The name borne in common by members of a family.';
COMMENT ON COLUMN edfi.CandidateOtherName.MiddleName IS 'A secondary name given to an individual at birth, baptism, or during another naming ceremony.';
COMMENT ON COLUMN edfi.CandidateOtherName.PersonalTitlePrefix IS 'A prefix used to denote the title, degree, position, or seniority of the individual.';

-- Extended Properties [edfi].[CandidatePersonalIdentificationDocument] --
COMMENT ON TABLE edfi.CandidatePersonalIdentificationDocument IS 'The documents presented as evident to verify one''s personal identity; for example: drivers license, passport, birth certificate, etc.';
COMMENT ON COLUMN edfi.CandidatePersonalIdentificationDocument.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidatePersonalIdentificationDocument.IdentificationDocumentUseDescriptorId IS 'The primary function of the document used for establishing identity.';
COMMENT ON COLUMN edfi.CandidatePersonalIdentificationDocument.PersonalInformationVerificationDescriptorId IS 'The category of the document relative to its purpose.';
COMMENT ON COLUMN edfi.CandidatePersonalIdentificationDocument.DocumentExpirationDate IS 'The day when the document  expires, if null then never expires.';
COMMENT ON COLUMN edfi.CandidatePersonalIdentificationDocument.DocumentTitle IS 'The title of the document given by the issuer.';
COMMENT ON COLUMN edfi.CandidatePersonalIdentificationDocument.IssuerCountryDescriptorId IS 'Country of origin of the document. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.CandidatePersonalIdentificationDocument.IssuerDocumentIdentificationCode IS 'The unique identifier on the issuer''s identification system.';
COMMENT ON COLUMN edfi.CandidatePersonalIdentificationDocument.IssuerName IS 'Name of the entity or institution that issued the document.';

-- Extended Properties [edfi].[CandidateRace] --
COMMENT ON TABLE edfi.CandidateRace IS 'The general racial category which most clearly reflects the individual''s recognition of his or her community or with which the individual most identifies. The data model allows for multiple entries so that each individual can specify all appropriate races.';
COMMENT ON COLUMN edfi.CandidateRace.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateRace.RaceDescriptorId IS 'The general racial category which most clearly reflects the individual''s recognition of his or her community or with which the individual most identifies. The data model allows for multiple entries so that each individual can specify all appropriate races.';

-- Extended Properties [edfi].[CandidateRelationshipToStaffAssociation] --
COMMENT ON TABLE edfi.CandidateRelationshipToStaffAssociation IS 'Describes the relationship between a  current candidate and a staff person, typically at a K12 partnering district in the role of a mentor teacher, coordinating teacher, supervising principal, etc. It could also describe the relationship between a  current candidate and a university staff member. This is a relationship between two different people';
COMMENT ON COLUMN edfi.CandidateRelationshipToStaffAssociation.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateRelationshipToStaffAssociation.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.CandidateRelationshipToStaffAssociation.BeginDate IS 'The month, day, and year on which the candidate is associated to the staff. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateRelationshipToStaffAssociation.EndDate IS 'The month, day, and year on which the candidate stops association with the staff. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CandidateRelationshipToStaffAssociation.StaffToCandidateRelationshipDescriptorId IS 'Defines the staff relationship to the candidate.';

-- Extended Properties [edfi].[CandidateTelephone] --
COMMENT ON TABLE edfi.CandidateTelephone IS 'The 10-digit telephone number, including the area code, for the person.';
COMMENT ON COLUMN edfi.CandidateTelephone.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateTelephone.TelephoneNumber IS 'The telephone number including the area code, and extension, if applicable.';
COMMENT ON COLUMN edfi.CandidateTelephone.TelephoneNumberTypeDescriptorId IS 'The type of communication number listed for an individual or organization.';
COMMENT ON COLUMN edfi.CandidateTelephone.DoNotPublishIndicator IS 'An indication that the telephone number should not be published.';
COMMENT ON COLUMN edfi.CandidateTelephone.OrderOfPriority IS 'The order of priority assigned to telephone numbers to define which number to attempt first, second, etc.';
COMMENT ON COLUMN edfi.CandidateTelephone.TextMessageCapabilityIndicator IS 'An indication that the telephone number is technically capable of sending and receiving Short Message Service (SMS) text messages.';

-- Extended Properties [edfi].[CandidateVisa] --
COMMENT ON TABLE edfi.CandidateVisa IS 'An indicator of a non-US citizen''s Visa type.';
COMMENT ON COLUMN edfi.CandidateVisa.CandidateIdentifier IS 'A unique alphanumeric code assigned to a candidate.';
COMMENT ON COLUMN edfi.CandidateVisa.VisaDescriptorId IS 'An indicator of a non-US citizen''s Visa type.';

-- Extended Properties [edfi].[CareerPathwayDescriptor] --
COMMENT ON TABLE edfi.CareerPathwayDescriptor IS 'The career cluster or pathway representing the career path of the Vocational/Career Tech concentrator.';
COMMENT ON COLUMN edfi.CareerPathwayDescriptor.CareerPathwayDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[Certification] --
COMMENT ON TABLE edfi.Certification IS 'An offering by an official granting authority of a certification or license that qualifies persons to perform specific job functions, such as fulfill a teaching assignment.';
COMMENT ON COLUMN edfi.Certification.CertificationIdentifier IS 'Identifier or serial number assigned to the certification.';
COMMENT ON COLUMN edfi.Certification.Namespace IS 'The namespace for the certification, typically associated with the issuing authority.';
COMMENT ON COLUMN edfi.Certification.CertificationFieldDescriptorId IS 'The field of certification.';
COMMENT ON COLUMN edfi.Certification.CertificationLevelDescriptorId IS 'The level or category of the certification.';
COMMENT ON COLUMN edfi.Certification.CertificationStandardDescriptorId IS 'The standard, law, or policy defining the certification.';
COMMENT ON COLUMN edfi.Certification.CertificationTitle IS 'The title of the certification.';
COMMENT ON COLUMN edfi.Certification.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.Certification.EducatorRoleDescriptorId IS 'The role authorized by the certification, typically associated with service and administrative certifications.';
COMMENT ON COLUMN edfi.Certification.EffectiveDate IS 'The month, day, and year on which the certification is offered. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.Certification.EndDate IS 'The month, day, and year on which the certification offering is expected to end. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.Certification.InstructionalSettingDescriptorId IS 'The setting authorized by the certification in which a person receives education and related services.';
COMMENT ON COLUMN edfi.Certification.MinimumDegreeDescriptorId IS 'The minimum level of degree, if any, required for the certification.';
COMMENT ON COLUMN edfi.Certification.PopulationServedDescriptorId IS 'The type of students that the certification is offered and tailored to.';

-- Extended Properties [edfi].[CertificationCertificationExam] --
COMMENT ON TABLE edfi.CertificationCertificationExam IS 'The certification exams required for the certification.';
COMMENT ON COLUMN edfi.CertificationCertificationExam.CertificationIdentifier IS 'Identifier or serial number assigned to the certification.';
COMMENT ON COLUMN edfi.CertificationCertificationExam.Namespace IS 'The namespace for the certification, typically associated with the issuing authority.';
COMMENT ON COLUMN edfi.CertificationCertificationExam.CertificationExamIdentifier IS 'Identifier or serial number assigned to the certification exam.';
COMMENT ON COLUMN edfi.CertificationCertificationExam.CertificationExamNamespace IS 'The namespace for the certification exam.';

-- Extended Properties [edfi].[CertificationExam] --
COMMENT ON TABLE edfi.CertificationExam IS 'An examination required by one or more certifications.';
COMMENT ON COLUMN edfi.CertificationExam.CertificationExamIdentifier IS 'Identifier or serial number assigned to the certification exam.';
COMMENT ON COLUMN edfi.CertificationExam.Namespace IS 'The namespace for the certification exam.';
COMMENT ON COLUMN edfi.CertificationExam.CertificationExamTitle IS 'The title of the certification exam.';
COMMENT ON COLUMN edfi.CertificationExam.CertificationExamTypeDescriptorId IS 'The type or category of the certification exam.';
COMMENT ON COLUMN edfi.CertificationExam.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CertificationExam.EffectiveDate IS 'The month, day, and year on which the certification exam is offered. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CertificationExam.EndDate IS 'The month, day, and year on which the certification exam offering is expected to end. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[CertificationExamResult] --
COMMENT ON TABLE edfi.CertificationExamResult IS 'The person''s result from taking a certification exam.';
COMMENT ON COLUMN edfi.CertificationExamResult.CertificationExamDate IS 'The month, day, and year on which the certification exam is taken.';
COMMENT ON COLUMN edfi.CertificationExamResult.CertificationExamIdentifier IS 'Identifier or serial number assigned to the certification exam.';
COMMENT ON COLUMN edfi.CertificationExamResult.Namespace IS 'The namespace for the certification exam.';
COMMENT ON COLUMN edfi.CertificationExamResult.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.CertificationExamResult.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.CertificationExamResult.AttemptNumber IS 'The number of the person''s attempt for the certification exam.';
COMMENT ON COLUMN edfi.CertificationExamResult.CertificationExamAssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.CertificationExamResult.CertificationExamNamespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.CertificationExamResult.CertificationExamPassIndicator IS 'Indicator that the person passed the certification exam.';
COMMENT ON COLUMN edfi.CertificationExamResult.CertificationExamScore IS 'The score result for the certification exam attempt.';
COMMENT ON COLUMN edfi.CertificationExamResult.CertificationExamStatusDescriptorId IS 'The status of the certification exam attempt.';
COMMENT ON COLUMN edfi.CertificationExamResult.CertificationExamStudentAssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment administered to a student.';
COMMENT ON COLUMN edfi.CertificationExamResult.CertificationExamStudentUSI IS 'A unique alphanumeric code assigned to a student.';

-- Extended Properties [edfi].[CertificationExamStatusDescriptor] --
COMMENT ON TABLE edfi.CertificationExamStatusDescriptor IS 'The status of the certification exam.';
COMMENT ON COLUMN edfi.CertificationExamStatusDescriptor.CertificationExamStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CertificationExamTypeDescriptor] --
COMMENT ON TABLE edfi.CertificationExamTypeDescriptor IS 'Specifies the type of certification exam administered or taken.';
COMMENT ON COLUMN edfi.CertificationExamTypeDescriptor.CertificationExamTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CertificationFieldDescriptor] --
COMMENT ON TABLE edfi.CertificationFieldDescriptor IS 'The field of certification for the credential.';
COMMENT ON COLUMN edfi.CertificationFieldDescriptor.CertificationFieldDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CertificationGradeLevel] --
COMMENT ON TABLE edfi.CertificationGradeLevel IS 'The grade level(s) certified for teaching.';
COMMENT ON COLUMN edfi.CertificationGradeLevel.CertificationIdentifier IS 'Identifier or serial number assigned to the certification.';
COMMENT ON COLUMN edfi.CertificationGradeLevel.Namespace IS 'The namespace for the certification, typically associated with the issuing authority.';
COMMENT ON COLUMN edfi.CertificationGradeLevel.GradeLevelDescriptorId IS 'The grade level(s) certified for teaching.';

-- Extended Properties [edfi].[CertificationLevelDescriptor] --
COMMENT ON TABLE edfi.CertificationLevelDescriptor IS 'The level or category of the certification.';
COMMENT ON COLUMN edfi.CertificationLevelDescriptor.CertificationLevelDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CertificationRoute] --
COMMENT ON TABLE edfi.CertificationRoute IS 'The process, program, or pathway used to obtain the certification.';
COMMENT ON COLUMN edfi.CertificationRoute.CertificationIdentifier IS 'Identifier or serial number assigned to the certification.';
COMMENT ON COLUMN edfi.CertificationRoute.Namespace IS 'The namespace for the certification, typically associated with the issuing authority.';
COMMENT ON COLUMN edfi.CertificationRoute.CertificationRouteDescriptorId IS 'The process, program, or pathway used to obtain the certification.';

-- Extended Properties [edfi].[CertificationRouteDescriptor] --
COMMENT ON TABLE edfi.CertificationRouteDescriptor IS 'The process, program, or pathway used to obtain a certification.';
COMMENT ON COLUMN edfi.CertificationRouteDescriptor.CertificationRouteDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CertificationStandardDescriptor] --
COMMENT ON TABLE edfi.CertificationStandardDescriptor IS 'The standard, law, or policy defining the certification.';
COMMENT ON COLUMN edfi.CertificationStandardDescriptor.CertificationStandardDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CharterApprovalAgencyTypeDescriptor] --
COMMENT ON TABLE edfi.CharterApprovalAgencyTypeDescriptor IS 'The type of agency that approved the establishment or continuation of a charter school.';
COMMENT ON COLUMN edfi.CharterApprovalAgencyTypeDescriptor.CharterApprovalAgencyTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CharterStatusDescriptor] --
COMMENT ON TABLE edfi.CharterStatusDescriptor IS 'The category of charter school. For example: School Charter, Open Enrollment Charter.';
COMMENT ON COLUMN edfi.CharterStatusDescriptor.CharterStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ChartOfAccount] --
COMMENT ON TABLE edfi.ChartOfAccount IS 'A valid combination of account dimensions under which financials are reported. This financial entity represents a funding source combined with its purpose and type of transaction. It provides a formal record of the debits and credits relating to the specific account.';
COMMENT ON COLUMN edfi.ChartOfAccount.AccountIdentifier IS 'SEA populated code value for the valid combination of account dimensions under which financials are reported.';
COMMENT ON COLUMN edfi.ChartOfAccount.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ChartOfAccount.FiscalYear IS 'The fiscal year for the account';
COMMENT ON COLUMN edfi.ChartOfAccount.AccountName IS 'A descriptive name for the account.';
COMMENT ON COLUMN edfi.ChartOfAccount.AccountTypeDescriptorId IS 'The type of account used in accounting such as revenue, expenditure, or balance sheet.';
COMMENT ON COLUMN edfi.ChartOfAccount.BalanceSheetCode IS 'The code representation of the account balance sheet dimension.';
COMMENT ON COLUMN edfi.ChartOfAccount.FunctionCode IS 'The code representation of the account function dimension.';
COMMENT ON COLUMN edfi.ChartOfAccount.FundCode IS 'The code representation of the account fund dimension.';
COMMENT ON COLUMN edfi.ChartOfAccount.ObjectCode IS 'The code representation of the account object dimension.';
COMMENT ON COLUMN edfi.ChartOfAccount.OperationalUnitCode IS 'The code representation of the account operational unit dimension.';
COMMENT ON COLUMN edfi.ChartOfAccount.ProgramCode IS 'The code representation of the account program dimension.';
COMMENT ON COLUMN edfi.ChartOfAccount.ProjectCode IS 'The code representation of the account project dimension.';
COMMENT ON COLUMN edfi.ChartOfAccount.SourceCode IS 'The code representation of the account source dimension.';

-- Extended Properties [edfi].[ChartOfAccountReportingTag] --
COMMENT ON TABLE edfi.ChartOfAccountReportingTag IS 'Optional tag for accountability reporting.';
COMMENT ON COLUMN edfi.ChartOfAccountReportingTag.AccountIdentifier IS 'SEA populated code value for the valid combination of account dimensions under which financials are reported.';
COMMENT ON COLUMN edfi.ChartOfAccountReportingTag.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ChartOfAccountReportingTag.FiscalYear IS 'The fiscal year for the account';
COMMENT ON COLUMN edfi.ChartOfAccountReportingTag.ReportingTagDescriptorId IS 'A descriptor used at the dimension and/or chart of account levels to demote specific state needs for reporting.';
COMMENT ON COLUMN edfi.ChartOfAccountReportingTag.TagValue IS 'The value associated with the reporting tag.';

-- Extended Properties [edfi].[ChoiceStatusDescriptor] --
COMMENT ON TABLE edfi.ChoiceStatusDescriptor IS 'The status of a plan choice, such as selected, recommended, or completed.';
COMMENT ON COLUMN edfi.ChoiceStatusDescriptor.ChoiceStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CitizenshipStatusDescriptor] --
COMMENT ON TABLE edfi.CitizenshipStatusDescriptor IS 'An indicator of whether or not the person is a U.S. citizen.';
COMMENT ON COLUMN edfi.CitizenshipStatusDescriptor.CitizenshipStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ClassPeriod] --
COMMENT ON TABLE edfi.ClassPeriod IS 'This entity represents the designation of a regularly scheduled series of class meetings at designated times and days of the week.';
COMMENT ON COLUMN edfi.ClassPeriod.ClassPeriodName IS 'An indication of the portion of a typical daily session in which students receive instruction in a specified subject (e.g., morning, sixth period, block period, or AB schedules).';
COMMENT ON COLUMN edfi.ClassPeriod.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.ClassPeriod.OfficialAttendancePeriod IS 'Indicator of whether this class period is used for official daily attendance. Alternatively, official daily attendance may be tied to a section.';

-- Extended Properties [edfi].[ClassPeriodMeetingTime] --
COMMENT ON TABLE edfi.ClassPeriodMeetingTime IS 'The meeting time(s) for a class period.';
COMMENT ON COLUMN edfi.ClassPeriodMeetingTime.ClassPeriodName IS 'An indication of the portion of a typical daily session in which students receive instruction in a specified subject (e.g., morning, sixth period, block period, or AB schedules).';
COMMENT ON COLUMN edfi.ClassPeriodMeetingTime.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.ClassPeriodMeetingTime.EndTime IS 'An indication of the time of day the meeting time ends.';
COMMENT ON COLUMN edfi.ClassPeriodMeetingTime.StartTime IS 'An indication of the time of day the meeting time begins.';

-- Extended Properties [edfi].[ClassroomPositionDescriptor] --
COMMENT ON TABLE edfi.ClassroomPositionDescriptor IS 'This descriptor defines the type of position the staff member holds in a specific class/section.';
COMMENT ON COLUMN edfi.ClassroomPositionDescriptor.ClassroomPositionDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[Cohort] --
COMMENT ON TABLE edfi.Cohort IS 'This entity represents any type of list of designated students for tracking, analysis, or intervention.';
COMMENT ON COLUMN edfi.Cohort.CohortIdentifier IS 'The name or ID for the cohort.';
COMMENT ON COLUMN edfi.Cohort.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.Cohort.AcademicSubjectDescriptorId IS 'The academic subject associated with an academic intervention.';
COMMENT ON COLUMN edfi.Cohort.CohortDescription IS 'The description of the cohort and its purpose.';
COMMENT ON COLUMN edfi.Cohort.CohortScopeDescriptorId IS 'The scope of cohort (e.g., school, district, classroom).';
COMMENT ON COLUMN edfi.Cohort.CohortTypeDescriptorId IS 'The type of cohort (e.g., academic intervention, classroom breakout).';

-- Extended Properties [edfi].[CohortProgram] --
COMMENT ON TABLE edfi.CohortProgram IS 'The (optional) program associated with this cohort (e.g., special education).';
COMMENT ON COLUMN edfi.CohortProgram.CohortIdentifier IS 'The name or ID for the cohort.';
COMMENT ON COLUMN edfi.CohortProgram.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CohortProgram.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CohortProgram.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.CohortProgram.ProgramTypeDescriptorId IS 'The type of program.';

-- Extended Properties [edfi].[CohortScopeDescriptor] --
COMMENT ON TABLE edfi.CohortScopeDescriptor IS 'The scope of cohort (e.g., school, district, classroom).';
COMMENT ON COLUMN edfi.CohortScopeDescriptor.CohortScopeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CohortTypeDescriptor] --
COMMENT ON TABLE edfi.CohortTypeDescriptor IS 'The type of the cohort (e.g., academic intervention, classroom breakout).';
COMMENT ON COLUMN edfi.CohortTypeDescriptor.CohortTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CohortYearTypeDescriptor] --
COMMENT ON TABLE edfi.CohortYearTypeDescriptor IS 'The enumeration items for the set of cohort years.';
COMMENT ON COLUMN edfi.CohortYearTypeDescriptor.CohortYearTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CommunityOrganization] --
COMMENT ON TABLE edfi.CommunityOrganization IS 'This entity represents an administrative unit at the state level which exists primarily to operate local community providers.';
COMMENT ON COLUMN edfi.CommunityOrganization.CommunityOrganizationId IS 'The identifier assigned to a community organization. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';

-- Extended Properties [edfi].[CommunityProvider] --
COMMENT ON TABLE edfi.CommunityProvider IS 'This entity represents an educational organization that includes staff and students who participate in classes and educational activity groups.';
COMMENT ON COLUMN edfi.CommunityProvider.CommunityProviderId IS 'The identifier assigned to a community provider. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.CommunityProvider.CommunityOrganizationId IS 'The identifier assigned to a community organization. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.CommunityProvider.LicenseExemptIndicator IS 'An indication of whether the provider is exempt from having a license.';
COMMENT ON COLUMN edfi.CommunityProvider.ProviderCategoryDescriptorId IS 'Indicates the category of the provider.';
COMMENT ON COLUMN edfi.CommunityProvider.ProviderProfitabilityDescriptorId IS 'Indicates the profitability status of the provider.';
COMMENT ON COLUMN edfi.CommunityProvider.ProviderStatusDescriptorId IS 'Indicates the status of the provider.';
COMMENT ON COLUMN edfi.CommunityProvider.SchoolIndicator IS 'An indication of whether the community provider is a school.';

-- Extended Properties [edfi].[CommunityProviderLicense] --
COMMENT ON TABLE edfi.CommunityProviderLicense IS 'The legal document held by the community provider that authorizes the holder to perform certain functions and or services.';
COMMENT ON COLUMN edfi.CommunityProviderLicense.CommunityProviderId IS 'The identifier assigned to a community provider. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.CommunityProviderLicense.LicenseIdentifier IS 'The unique identifier issued by the licensing organization.';
COMMENT ON COLUMN edfi.CommunityProviderLicense.LicensingOrganization IS 'The organization issuing the license.';
COMMENT ON COLUMN edfi.CommunityProviderLicense.AuthorizedFacilityCapacity IS 'The maximum number that can be contained or accommodated which a provider is authorized or licensed to serve.';
COMMENT ON COLUMN edfi.CommunityProviderLicense.LicenseEffectiveDate IS 'The month, day, and year on which a license is active or becomes effective.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CommunityProviderLicense.LicenseExpirationDate IS 'The month, day, and year on which a license will expire.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CommunityProviderLicense.LicenseIssueDate IS 'The month, day, and year on which an active license was issued.';
COMMENT ON COLUMN edfi.CommunityProviderLicense.LicenseStatusDescriptorId IS 'An indication of the status of the license.';
COMMENT ON COLUMN edfi.CommunityProviderLicense.LicenseTypeDescriptorId IS 'An indication of the category of the license.';
COMMENT ON COLUMN edfi.CommunityProviderLicense.OldestAgeAuthorizedToServe IS 'The oldest age of children a provider is authorized or licensed to serve.';
COMMENT ON COLUMN edfi.CommunityProviderLicense.YoungestAgeAuthorizedToServe IS 'The youngest age of children a provider is authorized or licensed to serve.';

-- Extended Properties [edfi].[CompetencyLevelDescriptor] --
COMMENT ON TABLE edfi.CompetencyLevelDescriptor IS 'This descriptor defines various levels for assessed competencies.';
COMMENT ON COLUMN edfi.CompetencyLevelDescriptor.CompetencyLevelDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CompetencyObjective] --
COMMENT ON TABLE edfi.CompetencyObjective IS 'This entity holds additional competencies for student achievement that are not associated with specific learning objectives (e.g., paying attention in class).';
COMMENT ON COLUMN edfi.CompetencyObjective.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CompetencyObjective.Objective IS 'The designated title of the competency objective.';
COMMENT ON COLUMN edfi.CompetencyObjective.ObjectiveGradeLevelDescriptorId IS 'The grade level for which the competency objective is targeted.';
COMMENT ON COLUMN edfi.CompetencyObjective.CompetencyObjectiveId IS 'The Identifier for the competency objective.';
COMMENT ON COLUMN edfi.CompetencyObjective.Description IS 'The description of the student competency objective.';
COMMENT ON COLUMN edfi.CompetencyObjective.SuccessCriteria IS 'One or more statements that describes the criteria used by teachers and students to check for attainment of a competency objective. This criteria gives clear indications as to the degree to which learning is moving through the Zone or Proximal Development toward independent achievement of the competency objective.';

-- Extended Properties [edfi].[Contact] --
COMMENT ON TABLE edfi.Contact IS 'This entity represents a contact of a student, such as a parent, guardian or caretaker.';
COMMENT ON COLUMN edfi.Contact.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.Contact.ContactUniqueId IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.Contact.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.Contact.GenderIdentity IS 'The gender the contact identifies themselves as.';
COMMENT ON COLUMN edfi.Contact.GenerationCodeSuffix IS 'An appendage, if any, used to denote an individual''s generation in his family (e.g., Jr., Sr., III).';
COMMENT ON COLUMN edfi.Contact.HighestCompletedLevelOfEducationDescriptorId IS 'The extent of formal instruction an individual has received (e.g., the highest grade in school completed or its equivalent or the highest degree received).';
COMMENT ON COLUMN edfi.Contact.LastSurname IS 'The name borne in common by members of a family.';
COMMENT ON COLUMN edfi.Contact.LoginId IS 'The login ID for the user; used for security access control interface.';
COMMENT ON COLUMN edfi.Contact.MaidenName IS 'The individual''s maiden name.';
COMMENT ON COLUMN edfi.Contact.MiddleName IS 'A secondary name given to an individual at birth, baptism, or during another naming ceremony.';
COMMENT ON COLUMN edfi.Contact.PersonalTitlePrefix IS 'A prefix used to denote the title, degree, position, or seniority of the individual.';
COMMENT ON COLUMN edfi.Contact.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.Contact.PreferredFirstName IS 'The first name the individual prefers, if different from their legal first name';
COMMENT ON COLUMN edfi.Contact.PreferredLastSurname IS 'The last name the individual prefers, if different from their legal last name';
COMMENT ON COLUMN edfi.Contact.SexDescriptorId IS 'A person''s birth sex.';
COMMENT ON COLUMN edfi.Contact.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';

-- Extended Properties [edfi].[ContactAddress] --
COMMENT ON TABLE edfi.ContactAddress IS 'Contact''s address, if different from the student address.';
COMMENT ON COLUMN edfi.ContactAddress.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.ContactAddress.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.ContactAddress.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.ContactAddress.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.ContactAddress.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.ContactAddress.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.ContactAddress.ApartmentRoomSuiteNumber IS 'The apartment, room, or suite number of an address.';
COMMENT ON COLUMN edfi.ContactAddress.BuildingSiteNumber IS 'The number of the building on the site, if more than one building shares the same address.';
COMMENT ON COLUMN edfi.ContactAddress.CongressionalDistrict IS 'The congressional district in which an address is located.';
COMMENT ON COLUMN edfi.ContactAddress.CountyFIPSCode IS 'The Federal Information Processing Standards (FIPS) numeric code for the county issued by the National Institute of Standards and Technology (NIST). Counties are considered to be the "first-order subdivisions" of each State and statistically equivalent entity, regardless of their local designations (county, parish, borough, etc.) Counties in different States will have the same code. A unique county number is created when combined with the 2-digit FIPS State Code.';
COMMENT ON COLUMN edfi.ContactAddress.DoNotPublishIndicator IS 'An indication that the address should not be published.';
COMMENT ON COLUMN edfi.ContactAddress.Latitude IS 'The geographic latitude of the physical address.';
COMMENT ON COLUMN edfi.ContactAddress.LocaleDescriptorId IS 'A general geographic indicator that categorizes U.S. territory (e.g., City, Suburban).';
COMMENT ON COLUMN edfi.ContactAddress.Longitude IS 'The geographic longitude of the physical address.';
COMMENT ON COLUMN edfi.ContactAddress.NameOfCounty IS 'The name of the county, parish, borough, or comparable unit (within a state) in which an address is located.';

-- Extended Properties [edfi].[ContactAddressCharacteristic] --
COMMENT ON TABLE edfi.ContactAddressCharacteristic IS 'The address characteristic mainly to reflect if Primary and type of communication to be received, e.g.: Primary, Validated, Gets Copy of Report, Discipline Correspondence.';
COMMENT ON COLUMN edfi.ContactAddressCharacteristic.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.ContactAddressCharacteristic.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.ContactAddressCharacteristic.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.ContactAddressCharacteristic.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.ContactAddressCharacteristic.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.ContactAddressCharacteristic.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.ContactAddressCharacteristic.AddressCharacteristicDescriptorId IS 'The address characteristic mainly to reflect if Primary and type of communication to be received, e.g.: Primary, Validated, Gets Copy of Report, Discipline Correspondence.';

-- Extended Properties [edfi].[ContactAddressPeriod] --
COMMENT ON TABLE edfi.ContactAddressPeriod IS 'The time periods for which the address is valid. For physical addresses, the periods in which the person lived at that address.';
COMMENT ON COLUMN edfi.ContactAddressPeriod.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.ContactAddressPeriod.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.ContactAddressPeriod.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.ContactAddressPeriod.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.ContactAddressPeriod.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.ContactAddressPeriod.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.ContactAddressPeriod.BeginDate IS 'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.ContactAddressPeriod.EndDate IS 'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[ContactElectronicMail] --
COMMENT ON TABLE edfi.ContactElectronicMail IS 'The numbers, letters, and symbols used to identify an electronic mail (e-mail) user within the network to which the individual or organization belongs.';
COMMENT ON COLUMN edfi.ContactElectronicMail.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.ContactElectronicMail.ElectronicMailAddress IS 'The electronic mail (e-mail) address listed for an individual or organization.';
COMMENT ON COLUMN edfi.ContactElectronicMail.ElectronicMailTypeDescriptorId IS 'The type of email listed for an individual or organization. For example: Home/Personal, Work, etc.)';
COMMENT ON COLUMN edfi.ContactElectronicMail.DoNotPublishIndicator IS 'An indication that the electronic email address should not be published.';
COMMENT ON COLUMN edfi.ContactElectronicMail.PrimaryEmailAddressIndicator IS 'An indication that the electronic mail address should be used as the principal electronic mail address for an individual or organization.';

-- Extended Properties [edfi].[ContactIdentificationCode] --
COMMENT ON TABLE edfi.ContactIdentificationCode IS 'This entity holds different identity codes for a contact.';
COMMENT ON COLUMN edfi.ContactIdentificationCode.ContactIdentificationSystemDescriptorId IS 'A coding scheme that is used for identification and record-keeping.';
COMMENT ON COLUMN edfi.ContactIdentificationCode.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.ContactIdentificationCode.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ContactIdentificationCode.AssigningOrganizationIdentificationCode IS 'the organization code or name assigning the IdentificationCode.';
COMMENT ON COLUMN edfi.ContactIdentificationCode.IdentificationCode IS 'A unique number or alphanumeric code assigned to an individual by a school, LEA, SEA, or other agency.';

-- Extended Properties [edfi].[ContactIdentificationSystemDescriptor] --
COMMENT ON TABLE edfi.ContactIdentificationSystemDescriptor IS 'This descriptor defines the originating record system and code that is used for record-keeping purposes of the contact.';
COMMENT ON COLUMN edfi.ContactIdentificationSystemDescriptor.ContactIdentificationSystemDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ContactInternationalAddress] --
COMMENT ON TABLE edfi.ContactInternationalAddress IS 'The set of elements that describes an international address.';
COMMENT ON COLUMN edfi.ContactInternationalAddress.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.ContactInternationalAddress.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.ContactInternationalAddress.AddressLine1 IS 'The first line of the address.';
COMMENT ON COLUMN edfi.ContactInternationalAddress.AddressLine2 IS 'The second line of the address.';
COMMENT ON COLUMN edfi.ContactInternationalAddress.AddressLine3 IS 'The third line of the address.';
COMMENT ON COLUMN edfi.ContactInternationalAddress.AddressLine4 IS 'The fourth line of the address.';
COMMENT ON COLUMN edfi.ContactInternationalAddress.BeginDate IS 'The first date the address is valid. For physical addresses, the date the individual moved to that address.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.ContactInternationalAddress.CountryDescriptorId IS 'The name of the country. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.ContactInternationalAddress.EndDate IS 'The last date the address is valid. For physical addresses, the date the individual moved from that address.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.ContactInternationalAddress.Latitude IS 'The geographic latitude of the physical address.';
COMMENT ON COLUMN edfi.ContactInternationalAddress.Longitude IS 'The geographic longitude of the physical address.';

-- Extended Properties [edfi].[ContactLanguage] --
COMMENT ON TABLE edfi.ContactLanguage IS 'The language(s) the individual uses to communicate. It is strongly recommended that entries use only ISO 639-2 language codes.';
COMMENT ON COLUMN edfi.ContactLanguage.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.ContactLanguage.LanguageDescriptorId IS 'A specification of which written or spoken communication is being used.';

-- Extended Properties [edfi].[ContactLanguageUse] --
COMMENT ON TABLE edfi.ContactLanguageUse IS 'A description of how the language is used (e.g. Home Language, Native Language, Spoken Language).';
COMMENT ON COLUMN edfi.ContactLanguageUse.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.ContactLanguageUse.LanguageDescriptorId IS 'A specification of which written or spoken communication is being used.';
COMMENT ON COLUMN edfi.ContactLanguageUse.LanguageUseDescriptorId IS 'A description of how the language is used (e.g. Home Language, Native Language, Spoken Language).';

-- Extended Properties [edfi].[ContactOtherName] --
COMMENT ON TABLE edfi.ContactOtherName IS 'Other names (e.g., alias, nickname, previous legal name) associated with a person.';
COMMENT ON COLUMN edfi.ContactOtherName.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.ContactOtherName.OtherNameTypeDescriptorId IS 'The types of alternate names for an individual.';
COMMENT ON COLUMN edfi.ContactOtherName.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.ContactOtherName.GenerationCodeSuffix IS 'An appendage, if any, used to denote an individual''s generation in his family (e.g., Jr., Sr., III).';
COMMENT ON COLUMN edfi.ContactOtherName.LastSurname IS 'The name borne in common by members of a family.';
COMMENT ON COLUMN edfi.ContactOtherName.MiddleName IS 'A secondary name given to an individual at birth, baptism, or during another naming ceremony.';
COMMENT ON COLUMN edfi.ContactOtherName.PersonalTitlePrefix IS 'A prefix used to denote the title, degree, position, or seniority of the individual.';

-- Extended Properties [edfi].[ContactPersonalIdentificationDocument] --
COMMENT ON TABLE edfi.ContactPersonalIdentificationDocument IS 'The documents presented as evident to verify one''s personal identity; for example: drivers license, passport, birth certificate, etc.';
COMMENT ON COLUMN edfi.ContactPersonalIdentificationDocument.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.ContactPersonalIdentificationDocument.IdentificationDocumentUseDescriptorId IS 'The primary function of the document used for establishing identity.';
COMMENT ON COLUMN edfi.ContactPersonalIdentificationDocument.PersonalInformationVerificationDescriptorId IS 'The category of the document relative to its purpose.';
COMMENT ON COLUMN edfi.ContactPersonalIdentificationDocument.DocumentExpirationDate IS 'The day when the document  expires, if null then never expires.';
COMMENT ON COLUMN edfi.ContactPersonalIdentificationDocument.DocumentTitle IS 'The title of the document given by the issuer.';
COMMENT ON COLUMN edfi.ContactPersonalIdentificationDocument.IssuerCountryDescriptorId IS 'Country of origin of the document. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.ContactPersonalIdentificationDocument.IssuerDocumentIdentificationCode IS 'The unique identifier on the issuer''s identification system.';
COMMENT ON COLUMN edfi.ContactPersonalIdentificationDocument.IssuerName IS 'Name of the entity or institution that issued the document.';

-- Extended Properties [edfi].[ContactResponsibilityDescriptor] --
COMMENT ON TABLE edfi.ContactResponsibilityDescriptor IS 'Defines the type of responsibility a contact has for a specific student.';
COMMENT ON COLUMN edfi.ContactResponsibilityDescriptor.ContactResponsibilityDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ContactTelephone] --
COMMENT ON TABLE edfi.ContactTelephone IS 'The 10-digit telephone number, including the area code, for the person.';
COMMENT ON COLUMN edfi.ContactTelephone.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.ContactTelephone.TelephoneNumber IS 'The telephone number including the area code, and extension, if applicable.';
COMMENT ON COLUMN edfi.ContactTelephone.TelephoneNumberTypeDescriptorId IS 'The type of communication number listed for an individual or organization.';
COMMENT ON COLUMN edfi.ContactTelephone.DoNotPublishIndicator IS 'An indication that the telephone number should not be published.';
COMMENT ON COLUMN edfi.ContactTelephone.OrderOfPriority IS 'The order of priority assigned to telephone numbers to define which number to attempt first, second, etc.';
COMMENT ON COLUMN edfi.ContactTelephone.TextMessageCapabilityIndicator IS 'An indication that the telephone number is technically capable of sending and receiving Short Message Service (SMS) text messages.';

-- Extended Properties [edfi].[ContentClassDescriptor] --
COMMENT ON TABLE edfi.ContentClassDescriptor IS 'The predominate type or kind characterizing the learning resource.';
COMMENT ON COLUMN edfi.ContentClassDescriptor.ContentClassDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ContinuationOfServicesReasonDescriptor] --
COMMENT ON TABLE edfi.ContinuationOfServicesReasonDescriptor IS 'In the Migrant Education program, a provision allows continuation of services after a child is no longer considered migratory for certain reasons. This descriptor holds the reasons prescribed in the statute.';
COMMENT ON COLUMN edfi.ContinuationOfServicesReasonDescriptor.ContinuationOfServicesReasonDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CostRateDescriptor] --
COMMENT ON TABLE edfi.CostRateDescriptor IS 'The rate by which a cost applies (e.g. $1 per student).';
COMMENT ON COLUMN edfi.CostRateDescriptor.CostRateDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CoteachingStyleObservedDescriptor] --
COMMENT ON TABLE edfi.CoteachingStyleObservedDescriptor IS 'A type of co-teaching observed as part of the performance evaluation.';
COMMENT ON COLUMN edfi.CoteachingStyleObservedDescriptor.CoteachingStyleObservedDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CountryDescriptor] --
COMMENT ON TABLE edfi.CountryDescriptor IS 'This descriptor defines the name and code of the country. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.CountryDescriptor.CountryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[Course] --
COMMENT ON TABLE edfi.Course IS 'This educational entity represents the organization of subject matter and related learning experiences provided for the instruction of students on a regular or systematic basis.';
COMMENT ON COLUMN edfi.Course.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.Course.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.Course.CareerPathwayDescriptorId IS 'Indicates the career cluster or pathway the course is associated with as part of a CTE curriculum.';
COMMENT ON COLUMN edfi.Course.CourseDefinedByDescriptorId IS 'Specifies whether the course was defined by the SEA, LEA, School, or national organization.';
COMMENT ON COLUMN edfi.Course.CourseDescription IS 'A description of the content standards and goals covered in the course. Reference may be made to state or national content standards.';
COMMENT ON COLUMN edfi.Course.CourseGPAApplicabilityDescriptorId IS 'An indicator of whether or not the course being described is included in the computation of the student''s grade point average, and if so, if it is weighted differently from regular courses.';
COMMENT ON COLUMN edfi.Course.CourseTitle IS 'The descriptive name given to a course of study offered in a school or other institution or organization. In departmentalized classes at the elementary, secondary, and postsecondary levels (and for staff development activities), this refers to the name by which a course is identified (e.g., American History, English III). For elementary and other non-departmentalized classes, it refers to any portion of the instruction for which a grade or report is assigned (e.g., reading, composition, spelling, and language arts).';
COMMENT ON COLUMN edfi.Course.DateCourseAdopted IS 'Date the course was adopted by the education agency.';
COMMENT ON COLUMN edfi.Course.HighSchoolCourseRequirement IS 'An indication that this course may satisfy high school graduation requirements in the course''s subject area.';
COMMENT ON COLUMN edfi.Course.MaxCompletionsForCredit IS 'Designates how many times the course may be taken with credit received by the student.';
COMMENT ON COLUMN edfi.Course.MaximumAvailableCreditConversion IS 'Conversion factor that when multiplied by the number of credits is equivalent to Carnegie units.';
COMMENT ON COLUMN edfi.Course.MaximumAvailableCredits IS 'The value of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.Course.MaximumAvailableCreditTypeDescriptorId IS 'The type of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.Course.MinimumAvailableCreditConversion IS 'Conversion factor that when multiplied by the number of credits is equivalent to Carnegie units.';
COMMENT ON COLUMN edfi.Course.MinimumAvailableCredits IS 'The value of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.Course.MinimumAvailableCreditTypeDescriptorId IS 'The type of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.Course.NumberOfParts IS 'The number of parts identified for a course.';
COMMENT ON COLUMN edfi.Course.TimeRequiredForCompletion IS 'The actual or estimated number of clock minutes required for class completion. This number is especially important for career and technical education classes and may represent (in minutes) the clock hour requirement of the class.';

-- Extended Properties [edfi].[CourseAcademicSubject] --
COMMENT ON TABLE edfi.CourseAcademicSubject IS 'The intended major subject/s area of the course.';
COMMENT ON COLUMN edfi.CourseAcademicSubject.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.CourseAcademicSubject.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseAcademicSubject.AcademicSubjectDescriptorId IS 'The intended major subject/s area of the course.';

-- Extended Properties [edfi].[CourseAttemptResultDescriptor] --
COMMENT ON TABLE edfi.CourseAttemptResultDescriptor IS 'The result from the student''s attempt to take the course.';
COMMENT ON COLUMN edfi.CourseAttemptResultDescriptor.CourseAttemptResultDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CourseCompetencyLevel] --
COMMENT ON TABLE edfi.CourseCompetencyLevel IS 'The competency levels defined to rate the student for the course.';
COMMENT ON COLUMN edfi.CourseCompetencyLevel.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.CourseCompetencyLevel.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseCompetencyLevel.CompetencyLevelDescriptorId IS 'The competency levels defined to rate the student for the course.';

-- Extended Properties [edfi].[CourseDefinedByDescriptor] --
COMMENT ON TABLE edfi.CourseDefinedByDescriptor IS 'Specifies whether the course was defined by the state education agency, local education agency, school, or national organization.';
COMMENT ON COLUMN edfi.CourseDefinedByDescriptor.CourseDefinedByDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CourseGPAApplicabilityDescriptor] --
COMMENT ON TABLE edfi.CourseGPAApplicabilityDescriptor IS 'An indicator of whether or not this course being described is included in the computation of the student''s Grade Point Average, and if so, if it is weighted differently than regular courses.';
COMMENT ON COLUMN edfi.CourseGPAApplicabilityDescriptor.CourseGPAApplicabilityDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CourseIdentificationCode] --
COMMENT ON TABLE edfi.CourseIdentificationCode IS 'The code that identifies the organization of subject matter and related learning experiences provided for the instruction of students.';
COMMENT ON COLUMN edfi.CourseIdentificationCode.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.CourseIdentificationCode.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseIdentificationCode.CourseIdentificationSystemDescriptorId IS 'A system that is used to identify the organization of subject matter and related learning experiences provided for the instruction of students.';
COMMENT ON COLUMN edfi.CourseIdentificationCode.AssigningOrganizationIdentificationCode IS 'The organization code or name assigning the Identification Code.';
COMMENT ON COLUMN edfi.CourseIdentificationCode.CourseCatalogURL IS 'The URL for the course catalog that defines the course identification code.';
COMMENT ON COLUMN edfi.CourseIdentificationCode.IdentificationCode IS 'A unique number or alphanumeric code assigned to a course by a school, school system, state, or other agency or entity. For multi-part course codes, concatenate the parts separated by a "/". For example, consider the following SCED code-    subject = 20 Math    course = 272 Geometry    level = G General    credits = 1.00   course sequence 1 of 1- would be entered as 20/272/G/1.00/1 of 1.';

-- Extended Properties [edfi].[CourseIdentificationSystemDescriptor] --
COMMENT ON TABLE edfi.CourseIdentificationSystemDescriptor IS 'This descriptor defines a standard code that identifies the organization of subject matter and related learning experiences provided for the instruction of students.';
COMMENT ON COLUMN edfi.CourseIdentificationSystemDescriptor.CourseIdentificationSystemDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CourseLearningStandard] --
COMMENT ON TABLE edfi.CourseLearningStandard IS 'Learning standard(s) to be taught by the course.';
COMMENT ON COLUMN edfi.CourseLearningStandard.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.CourseLearningStandard.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseLearningStandard.LearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';

-- Extended Properties [edfi].[CourseLevelCharacteristic] --
COMMENT ON TABLE edfi.CourseLevelCharacteristic IS 'The type of specific program or designation with which the course is associated (e.g., AP, IB, Dual Credit, CTE).';
COMMENT ON COLUMN edfi.CourseLevelCharacteristic.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.CourseLevelCharacteristic.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseLevelCharacteristic.CourseLevelCharacteristicDescriptorId IS 'The type of specific program or designation with which the course is associated (e.g., AP, IB, Dual Credit, CTE).';

-- Extended Properties [edfi].[CourseLevelCharacteristicDescriptor] --
COMMENT ON TABLE edfi.CourseLevelCharacteristicDescriptor IS 'The item for indication of the nature and difficulty of instruction: Remedial, Basic, Honors, Ap, IB, Dual Credit, CTE. etc.';
COMMENT ON COLUMN edfi.CourseLevelCharacteristicDescriptor.CourseLevelCharacteristicDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CourseOfferedGradeLevel] --
COMMENT ON TABLE edfi.CourseOfferedGradeLevel IS 'The grade levels in which the course is offered.';
COMMENT ON COLUMN edfi.CourseOfferedGradeLevel.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.CourseOfferedGradeLevel.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseOfferedGradeLevel.GradeLevelDescriptorId IS 'The grade levels in which the course is offered.';

-- Extended Properties [edfi].[CourseOffering] --
COMMENT ON TABLE edfi.CourseOffering IS 'This entity represents an entry in the course catalog of available courses offered by the school during a session.';
COMMENT ON COLUMN edfi.CourseOffering.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.CourseOffering.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.CourseOffering.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.CourseOffering.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.CourseOffering.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.CourseOffering.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseOffering.InstructionalTimePlanned IS 'The planned total number of clock minutes of instruction for this course offering. Generally, this should be at least as many minutes as is required for completion by the related state- or district-defined course.';
COMMENT ON COLUMN edfi.CourseOffering.LocalCourseTitle IS 'The descriptive name given to a course of study offered in the school, if different from the course title.';

-- Extended Properties [edfi].[CourseOfferingCourseLevelCharacteristic] --
COMMENT ON TABLE edfi.CourseOfferingCourseLevelCharacteristic IS 'The type of specific program or designation with which the course offering is associated (e.g., AP, IB, Dual Credit, CTE). This collection should only be populated if it differs from the course level characteristics identified at the course level.';
COMMENT ON COLUMN edfi.CourseOfferingCourseLevelCharacteristic.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.CourseOfferingCourseLevelCharacteristic.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.CourseOfferingCourseLevelCharacteristic.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.CourseOfferingCourseLevelCharacteristic.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.CourseOfferingCourseLevelCharacteristic.CourseLevelCharacteristicDescriptorId IS 'The type of specific program or designation with which the course offering is associated (e.g., AP, IB, Dual Credit, CTE). This collection should only be populated if it differs from the course level characteristics identified at the course level.';

-- Extended Properties [edfi].[CourseOfferingCurriculumUsed] --
COMMENT ON TABLE edfi.CourseOfferingCurriculumUsed IS 'The type of curriculum used in an early learning classroom or group.';
COMMENT ON COLUMN edfi.CourseOfferingCurriculumUsed.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.CourseOfferingCurriculumUsed.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.CourseOfferingCurriculumUsed.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.CourseOfferingCurriculumUsed.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.CourseOfferingCurriculumUsed.CurriculumUsedDescriptorId IS 'The type of curriculum used in an early learning classroom or group.';

-- Extended Properties [edfi].[CourseOfferingOfferedGradeLevel] --
COMMENT ON TABLE edfi.CourseOfferingOfferedGradeLevel IS 'The grade levels in which the course is offered. This collection should only be populated if it differs from the offered grade levels identified at the course level.';
COMMENT ON COLUMN edfi.CourseOfferingOfferedGradeLevel.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.CourseOfferingOfferedGradeLevel.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.CourseOfferingOfferedGradeLevel.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.CourseOfferingOfferedGradeLevel.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.CourseOfferingOfferedGradeLevel.GradeLevelDescriptorId IS 'The grade levels in which the course is offered. This collection should only be populated if it differs from the offered grade levels identified at the course level.';

-- Extended Properties [edfi].[CourseRepeatCodeDescriptor] --
COMMENT ON TABLE edfi.CourseRepeatCodeDescriptor IS 'Indicates that an academic course has been repeated by a student and how that repeat is to be computed in the student''s academic grade average.';
COMMENT ON COLUMN edfi.CourseRepeatCodeDescriptor.CourseRepeatCodeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CourseTranscript] --
COMMENT ON TABLE edfi.CourseTranscript IS 'This entity is the final record of a student''s performance in their courses at the end of a semester or school year.';
COMMENT ON COLUMN edfi.CourseTranscript.CourseAttemptResultDescriptorId IS 'The result from the student''s attempt to take the course.';
COMMENT ON COLUMN edfi.CourseTranscript.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.CourseTranscript.CourseEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscript.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscript.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.CourseTranscript.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.CourseTranscript.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.CourseTranscript.AlternativeCourseTitle IS 'The descriptive name given to a course of study offered in the school, if different from the CourseTitle.';
COMMENT ON COLUMN edfi.CourseTranscript.AssigningOrganizationIdentificationCode IS 'The organization code or name assigning the course identification code.';
COMMENT ON COLUMN edfi.CourseTranscript.AttemptedCreditConversion IS 'Conversion factor that when multiplied by the number of credits is equivalent to Carnegie units.';
COMMENT ON COLUMN edfi.CourseTranscript.AttemptedCredits IS 'The value of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.CourseTranscript.AttemptedCreditTypeDescriptorId IS 'The type of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.CourseTranscript.CourseCatalogURL IS 'The URL for the course catalog that defines the course identification code.';
COMMENT ON COLUMN edfi.CourseTranscript.CourseRepeatCodeDescriptorId IS 'Indicates that an academic course has been repeated by a student and how that repeat is to be computed in the student''s academic grade average.';
COMMENT ON COLUMN edfi.CourseTranscript.CourseTitle IS 'The descriptive name given to a course of study offered in a school or other institution or organization. In departmentalized classes at the elementary, secondary, and postsecondary levels (and for staff development activities), this refers to the name by which a course is identified (e.g., American History, English III). For elementary and other non-departmentalized classes, it refers to any portion of the instruction for which a grade or report is assigned (e.g., reading, composition, spelling, language arts).';
COMMENT ON COLUMN edfi.CourseTranscript.EarnedCreditConversion IS 'Conversion factor that when multiplied by the number of credits is equivalent to Carnegie units.';
COMMENT ON COLUMN edfi.CourseTranscript.EarnedCredits IS 'The value of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.CourseTranscript.EarnedCreditTypeDescriptorId IS 'The type of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.CourseTranscript.ExternalEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscript.ExternalEducationOrganizationNameOfInstitution IS 'Name of the external institution where the student completed the course; to be used only when the reference external education organization is not available.';
COMMENT ON COLUMN edfi.CourseTranscript.FinalLetterGradeEarned IS 'The final indicator of student performance in a class as submitted by the instructor.';
COMMENT ON COLUMN edfi.CourseTranscript.FinalNumericGradeEarned IS 'The final indicator of student performance in a class as submitted by the instructor.';
COMMENT ON COLUMN edfi.CourseTranscript.MethodCreditEarnedDescriptorId IS 'The method the credits were earned.';
COMMENT ON COLUMN edfi.CourseTranscript.ResponsibleTeacherStaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.CourseTranscript.WhenTakenGradeLevelDescriptorId IS 'Student''s grade level at time of course.';

-- Extended Properties [edfi].[CourseTranscriptAcademicSubject] --
COMMENT ON TABLE edfi.CourseTranscriptAcademicSubject IS 'The subject area for the course transcript credits awarded in the course transcript.';
COMMENT ON COLUMN edfi.CourseTranscriptAcademicSubject.CourseAttemptResultDescriptorId IS 'The result from the student''s attempt to take the course.';
COMMENT ON COLUMN edfi.CourseTranscriptAcademicSubject.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.CourseTranscriptAcademicSubject.CourseEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscriptAcademicSubject.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscriptAcademicSubject.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.CourseTranscriptAcademicSubject.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.CourseTranscriptAcademicSubject.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.CourseTranscriptAcademicSubject.AcademicSubjectDescriptorId IS 'The subject area for the course transcript credits awarded in the course transcript.';

-- Extended Properties [edfi].[CourseTranscriptAlternativeCourseIdentificationCode] --
COMMENT ON TABLE edfi.CourseTranscriptAlternativeCourseIdentificationCode IS 'The code that identifies the course, course offering, the code from an external educational organization, or other alternate course code.';
COMMENT ON COLUMN edfi.CourseTranscriptAlternativeCourseIdentificationCode.CourseAttemptResultDescriptorId IS 'The result from the student''s attempt to take the course.';
COMMENT ON COLUMN edfi.CourseTranscriptAlternativeCourseIdentificationCode.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.CourseTranscriptAlternativeCourseIdentificationCode.CourseEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscriptAlternativeCourseIdentificationCode.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscriptAlternativeCourseIdentificationCode.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.CourseTranscriptAlternativeCourseIdentificationCode.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.CourseTranscriptAlternativeCourseIdentificationCode.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.CourseTranscriptAlternativeCourseIdentificationCode.CourseIdentificationSystemDescriptorId IS 'A system that is used to identify the organization of subject matter and related learning experiences provided for the instruction of students.';
COMMENT ON COLUMN edfi.CourseTranscriptAlternativeCourseIdentificationCode.AssigningOrganizationIdentificationCode IS 'The organization code or name assigning the Identification Code.';
COMMENT ON COLUMN edfi.CourseTranscriptAlternativeCourseIdentificationCode.CourseCatalogURL IS 'The URL for the course catalog that defines the course identification code.';
COMMENT ON COLUMN edfi.CourseTranscriptAlternativeCourseIdentificationCode.IdentificationCode IS 'A unique number or alphanumeric code assigned to a course by a school, school system, state, or other agency or entity. For multi-part course codes, concatenate the parts separated by a "/". For example, consider the following SCED code-    subject = 20 Math    course = 272 Geometry    level = G General    credits = 1.00   course sequence 1 of 1- would be entered as 20/272/G/1.00/1 of 1.';

-- Extended Properties [edfi].[CourseTranscriptCourseProgram] --
COMMENT ON TABLE edfi.CourseTranscriptCourseProgram IS 'The program(s) that the student participated in the context of the course.';
COMMENT ON COLUMN edfi.CourseTranscriptCourseProgram.CourseAttemptResultDescriptorId IS 'The result from the student''s attempt to take the course.';
COMMENT ON COLUMN edfi.CourseTranscriptCourseProgram.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.CourseTranscriptCourseProgram.CourseEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscriptCourseProgram.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscriptCourseProgram.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.CourseTranscriptCourseProgram.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.CourseTranscriptCourseProgram.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.CourseTranscriptCourseProgram.CourseProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.CourseTranscriptCourseProgram.CourseProgramTypeDescriptorId IS 'The type of program.';

-- Extended Properties [edfi].[CourseTranscriptCreditCategory] --
COMMENT ON TABLE edfi.CourseTranscriptCreditCategory IS 'A categorization for the course transcript credits awarded in the course transcript.';
COMMENT ON COLUMN edfi.CourseTranscriptCreditCategory.CourseAttemptResultDescriptorId IS 'The result from the student''s attempt to take the course.';
COMMENT ON COLUMN edfi.CourseTranscriptCreditCategory.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.CourseTranscriptCreditCategory.CourseEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscriptCreditCategory.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscriptCreditCategory.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.CourseTranscriptCreditCategory.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.CourseTranscriptCreditCategory.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.CourseTranscriptCreditCategory.CreditCategoryDescriptorId IS 'A categorization for the course transcript credits awarded in the course transcript.';

-- Extended Properties [edfi].[CourseTranscriptEarnedAdditionalCredits] --
COMMENT ON TABLE edfi.CourseTranscriptEarnedAdditionalCredits IS 'The number of additional credits a student attempted and could earn for successfully completing a given course.';
COMMENT ON COLUMN edfi.CourseTranscriptEarnedAdditionalCredits.CourseAttemptResultDescriptorId IS 'The result from the student''s attempt to take the course.';
COMMENT ON COLUMN edfi.CourseTranscriptEarnedAdditionalCredits.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.CourseTranscriptEarnedAdditionalCredits.CourseEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscriptEarnedAdditionalCredits.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscriptEarnedAdditionalCredits.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.CourseTranscriptEarnedAdditionalCredits.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.CourseTranscriptEarnedAdditionalCredits.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.CourseTranscriptEarnedAdditionalCredits.AdditionalCreditTypeDescriptorId IS 'The type of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.CourseTranscriptEarnedAdditionalCredits.Credits IS 'The value of credits or units of value awarded for the completion of a course';

-- Extended Properties [edfi].[CourseTranscriptPartialCourseTranscriptAwards] --
COMMENT ON TABLE edfi.CourseTranscriptPartialCourseTranscriptAwards IS 'A collection of partial credits and/or grades a student earned against the course over the session, used when awards of credit are incremental.';
COMMENT ON COLUMN edfi.CourseTranscriptPartialCourseTranscriptAwards.CourseAttemptResultDescriptorId IS 'The result from the student''s attempt to take the course.';
COMMENT ON COLUMN edfi.CourseTranscriptPartialCourseTranscriptAwards.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.CourseTranscriptPartialCourseTranscriptAwards.CourseEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscriptPartialCourseTranscriptAwards.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscriptPartialCourseTranscriptAwards.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.CourseTranscriptPartialCourseTranscriptAwards.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.CourseTranscriptPartialCourseTranscriptAwards.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.CourseTranscriptPartialCourseTranscriptAwards.AwardDate IS 'The date the partial credits and/or grades were awarded or earned.';
COMMENT ON COLUMN edfi.CourseTranscriptPartialCourseTranscriptAwards.EarnedCredits IS 'The number of credits a student earned for completing a given course.';
COMMENT ON COLUMN edfi.CourseTranscriptPartialCourseTranscriptAwards.LetterGradeEarned IS 'The indicator of student performance as submitted by the instructor.';
COMMENT ON COLUMN edfi.CourseTranscriptPartialCourseTranscriptAwards.MethodCreditEarnedDescriptorId IS 'The method the credits were earned.';
COMMENT ON COLUMN edfi.CourseTranscriptPartialCourseTranscriptAwards.NumericGradeEarned IS 'The indicator of student performance as submitted by the instructor.';

-- Extended Properties [edfi].[CourseTranscriptSection] --
COMMENT ON TABLE edfi.CourseTranscriptSection IS 'The section(s) associated with the course transcript.';
COMMENT ON COLUMN edfi.CourseTranscriptSection.CourseAttemptResultDescriptorId IS 'The result from the student''s attempt to take the course.';
COMMENT ON COLUMN edfi.CourseTranscriptSection.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.CourseTranscriptSection.CourseEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscriptSection.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CourseTranscriptSection.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.CourseTranscriptSection.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.CourseTranscriptSection.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.CourseTranscriptSection.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.CourseTranscriptSection.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.CourseTranscriptSection.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.CourseTranscriptSection.SessionName IS 'The identifier for the calendar for the academic session.';

-- Extended Properties [edfi].[Credential] --
COMMENT ON TABLE edfi.Credential IS 'The legal document giving authorization to perform teaching assignment services.';
COMMENT ON COLUMN edfi.Credential.CredentialIdentifier IS 'Identifier or serial number assigned to the credential.';
COMMENT ON COLUMN edfi.Credential.StateOfIssueStateAbbreviationDescriptorId IS 'The abbreviation for the name of the state (within the United States) or extra-state jurisdiction in which a license/credential was issued.';
COMMENT ON COLUMN edfi.Credential.BoardCertificationIndicator IS 'Indicator that the credential was granted under the authority of a national board certification.';
COMMENT ON COLUMN edfi.Credential.CertificationIdentifier IS 'Identifier or serial number assigned to the certification.';
COMMENT ON COLUMN edfi.Credential.CertificationNamespace IS 'The namespace for the certification, typically associated with the issuing authority.';
COMMENT ON COLUMN edfi.Credential.CertificationRouteDescriptorId IS 'The process, program, or pathway used to obtain certification.';
COMMENT ON COLUMN edfi.Credential.CertificationTitle IS 'The title of the certification obtained by the person.';
COMMENT ON COLUMN edfi.Credential.CredentialFieldDescriptorId IS 'The field of certification for the credential.';
COMMENT ON COLUMN edfi.Credential.CredentialStatusDate IS 'The month, day, and year on which the credential status was effective. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.Credential.CredentialStatusDescriptorId IS 'The current status of the credential.';
COMMENT ON COLUMN edfi.Credential.CredentialTypeDescriptorId IS 'An indication of the category of the credential a person holds.';
COMMENT ON COLUMN edfi.Credential.EducatorRoleDescriptorId IS 'The specific roles or positions within an organization that the credential is intended to authorize, typically associated with service and administrative certifications.';
COMMENT ON COLUMN edfi.Credential.EffectiveDate IS 'The month, day, and year on which an active credential held by a person was issued.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.Credential.ExpirationDate IS 'The month, day, and year on which an active credential held by a person will expire.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.Credential.IssuanceDate IS 'The month, day, and year on which an active credential was issued to a person.';
COMMENT ON COLUMN edfi.Credential.Namespace IS 'The namespace for the credential.';
COMMENT ON COLUMN edfi.Credential.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.Credential.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.Credential.TeachingCredentialBasisDescriptorId IS 'An indication of the pre-determined criteria for granting the teaching credential that a person holds.';
COMMENT ON COLUMN edfi.Credential.TeachingCredentialDescriptorId IS 'An indication of the category of a legal document giving authorization to perform teaching assignment services.';

-- Extended Properties [edfi].[CredentialAcademicSubject] --
COMMENT ON TABLE edfi.CredentialAcademicSubject IS 'The academic subjects to which the credential pertains.';
COMMENT ON COLUMN edfi.CredentialAcademicSubject.CredentialIdentifier IS 'Identifier or serial number assigned to the credential.';
COMMENT ON COLUMN edfi.CredentialAcademicSubject.StateOfIssueStateAbbreviationDescriptorId IS 'The abbreviation for the name of the state (within the United States) or extra-state jurisdiction in which a license/credential was issued.';
COMMENT ON COLUMN edfi.CredentialAcademicSubject.AcademicSubjectDescriptorId IS 'The academic subjects to which the credential pertains.';

-- Extended Properties [edfi].[CredentialEndorsement] --
COMMENT ON TABLE edfi.CredentialEndorsement IS 'The endorsements that are attached to teaching certificates and indicate areas of specialization.';
COMMENT ON COLUMN edfi.CredentialEndorsement.CredentialIdentifier IS 'Identifier or serial number assigned to the credential.';
COMMENT ON COLUMN edfi.CredentialEndorsement.StateOfIssueStateAbbreviationDescriptorId IS 'The abbreviation for the name of the state (within the United States) or extra-state jurisdiction in which a license/credential was issued.';
COMMENT ON COLUMN edfi.CredentialEndorsement.CredentialEndorsement IS 'The endorsements that are attached to teaching certificates and indicate areas of specialization.';

-- Extended Properties [edfi].[CredentialEvent] --
COMMENT ON TABLE edfi.CredentialEvent IS 'An event associated with a person''s credential.';
COMMENT ON COLUMN edfi.CredentialEvent.CredentialEventDate IS 'The month, day, and year of the credential event.';
COMMENT ON COLUMN edfi.CredentialEvent.CredentialEventTypeDescriptorId IS 'The type of event associated with a person''s credential.';
COMMENT ON COLUMN edfi.CredentialEvent.CredentialIdentifier IS 'Identifier or serial number assigned to the credential.';
COMMENT ON COLUMN edfi.CredentialEvent.StateOfIssueStateAbbreviationDescriptorId IS 'The abbreviation for the name of the state (within the United States) or extra-state jurisdiction in which a license/credential was issued.';
COMMENT ON COLUMN edfi.CredentialEvent.CredentialEventReason IS 'The reason for the credential event, or any other descriptive text.';

-- Extended Properties [edfi].[CredentialEventTypeDescriptor] --
COMMENT ON TABLE edfi.CredentialEventTypeDescriptor IS 'The type of event associated with a person''s credential.';
COMMENT ON COLUMN edfi.CredentialEventTypeDescriptor.CredentialEventTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CredentialFieldDescriptor] --
COMMENT ON TABLE edfi.CredentialFieldDescriptor IS 'This descriptor defines the fields of certification that the state education agency offers to teachers.';
COMMENT ON COLUMN edfi.CredentialFieldDescriptor.CredentialFieldDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CredentialGradeLevel] --
COMMENT ON TABLE edfi.CredentialGradeLevel IS 'The grade level(s) certified for teaching.';
COMMENT ON COLUMN edfi.CredentialGradeLevel.CredentialIdentifier IS 'Identifier or serial number assigned to the credential.';
COMMENT ON COLUMN edfi.CredentialGradeLevel.StateOfIssueStateAbbreviationDescriptorId IS 'The abbreviation for the name of the state (within the United States) or extra-state jurisdiction in which a license/credential was issued.';
COMMENT ON COLUMN edfi.CredentialGradeLevel.GradeLevelDescriptorId IS 'The grade level(s) certified for teaching.';

-- Extended Properties [edfi].[CredentialStatusDescriptor] --
COMMENT ON TABLE edfi.CredentialStatusDescriptor IS 'The current status of the credential.';
COMMENT ON COLUMN edfi.CredentialStatusDescriptor.CredentialStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CredentialStudentAcademicRecord] --
COMMENT ON TABLE edfi.CredentialStudentAcademicRecord IS 'Reference to the person''s student academic records for the school(s) with which the credential is associated.';
COMMENT ON COLUMN edfi.CredentialStudentAcademicRecord.CredentialIdentifier IS 'Identifier or serial number assigned to the credential.';
COMMENT ON COLUMN edfi.CredentialStudentAcademicRecord.StateOfIssueStateAbbreviationDescriptorId IS 'The abbreviation for the name of the state (within the United States) or extra-state jurisdiction in which a license/credential was issued.';
COMMENT ON COLUMN edfi.CredentialStudentAcademicRecord.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.CredentialStudentAcademicRecord.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.CredentialStudentAcademicRecord.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.CredentialStudentAcademicRecord.TermDescriptorId IS 'The term for the session during the school year.';

-- Extended Properties [edfi].[CredentialTypeDescriptor] --
COMMENT ON TABLE edfi.CredentialTypeDescriptor IS 'An indication of the category of credential an individual holds.';
COMMENT ON COLUMN edfi.CredentialTypeDescriptor.CredentialTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CreditCategoryDescriptor] --
COMMENT ON TABLE edfi.CreditCategoryDescriptor IS 'A categorization for the course transcript credits.';
COMMENT ON COLUMN edfi.CreditCategoryDescriptor.CreditCategoryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CreditTypeDescriptor] --
COMMENT ON TABLE edfi.CreditTypeDescriptor IS 'The type of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.CreditTypeDescriptor.CreditTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CrisisEvent] --
COMMENT ON TABLE edfi.CrisisEvent IS 'A natural or man-made event that causes the disruption of school-level activities and the temporary or permanent displacement of students.';
COMMENT ON COLUMN edfi.CrisisEvent.CrisisEventName IS 'The name of the crisis event that occurred. If there is no generally accepted name for this crisis event, the suggested format: Location + Crisis type + Year.';
COMMENT ON COLUMN edfi.CrisisEvent.CrisisDescription IS 'Provides a textual description of the crisis event affecting the student. It may include details such as the nature of the crisis (e.g., natural disaster, conflict, medical emergency), its severity, location, and any other relevant information describing the crisis situation.';
COMMENT ON COLUMN edfi.CrisisEvent.CrisisEndDate IS 'The date on which the crisis ceased to affect the student. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CrisisEvent.CrisisStartDate IS 'The year, month and day on which the crisis affected the student. This date may not be the same as the date the crisis occurred if evacuation orders are implemented in anticipation of a crisis.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.CrisisEvent.CrisisTypeDescriptorId IS 'The type or category of crisis.';

-- Extended Properties [edfi].[CrisisTypeDescriptor] --
COMMENT ON TABLE edfi.CrisisTypeDescriptor IS 'The type or category of crisis.';
COMMENT ON COLUMN edfi.CrisisTypeDescriptor.CrisisTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CTEProgramServiceDescriptor] --
COMMENT ON TABLE edfi.CTEProgramServiceDescriptor IS 'This descriptor defines the services provided by an education organization to populations of students associated with a CTE program.';
COMMENT ON COLUMN edfi.CTEProgramServiceDescriptor.CTEProgramServiceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[CurriculumUsedDescriptor] --
COMMENT ON TABLE edfi.CurriculumUsedDescriptor IS 'The type of curriculum used in an early learning classroom or group.';
COMMENT ON COLUMN edfi.CurriculumUsedDescriptor.CurriculumUsedDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[DegreeDescriptor] --
COMMENT ON TABLE edfi.DegreeDescriptor IS 'The minimum level of degree, if any, required for a certification.';
COMMENT ON COLUMN edfi.DegreeDescriptor.DegreeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[DeliveryMethodDescriptor] --
COMMENT ON TABLE edfi.DeliveryMethodDescriptor IS 'The way in which an intervention was implemented: individual, small group, whole class, or whole school.';
COMMENT ON COLUMN edfi.DeliveryMethodDescriptor.DeliveryMethodDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[Descriptor] --
COMMENT ON TABLE edfi.Descriptor IS 'This is the base entity for the descriptor pattern.';
COMMENT ON COLUMN edfi.Descriptor.DescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';
COMMENT ON COLUMN edfi.Descriptor.Namespace IS 'A globally unique namespace that identifies this descriptor set. Author is strongly encouraged to use the Universal Resource Identifier (http, ftp, file, etc.) for the source of the descriptor definition. Best practice is for this source to be the descriptor file itself, so that it can be machine-readable and be fetched in real-time, if necessary.';
COMMENT ON COLUMN edfi.Descriptor.CodeValue IS 'A code or abbreviation that is used to refer to the descriptor.';
COMMENT ON COLUMN edfi.Descriptor.ShortDescription IS 'A shortened description for the descriptor.';
COMMENT ON COLUMN edfi.Descriptor.Description IS 'The description of the descriptor.';
COMMENT ON COLUMN edfi.Descriptor.PriorDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';
COMMENT ON COLUMN edfi.Descriptor.EffectiveBeginDate IS 'The beginning date of the period when the descriptor is in effect. If omitted, the default is immediate effectiveness.';
COMMENT ON COLUMN edfi.Descriptor.EffectiveEndDate IS 'The end date of the period when the descriptor is in effect.';

-- Extended Properties [edfi].[DescriptorMapping] --
COMMENT ON TABLE edfi.DescriptorMapping IS 'A mapping of a descriptor value in one namespace to a descriptor value in another namespace. This can be used to exchange known contextual mappings of enumeration values.';
COMMENT ON COLUMN edfi.DescriptorMapping.MappedNamespace IS 'The namespace of the descriptor value to which the from descriptor value is mapped to.';
COMMENT ON COLUMN edfi.DescriptorMapping.MappedValue IS 'The descriptor value to which the from descriptor value is being mapped to.';
COMMENT ON COLUMN edfi.DescriptorMapping.Namespace IS 'The namespace of the descriptor value that is being mapped to another value.';
COMMENT ON COLUMN edfi.DescriptorMapping.Value IS 'The descriptor value that is being mapped to another value.';

-- Extended Properties [edfi].[DescriptorMappingModelEntity] --
COMMENT ON TABLE edfi.DescriptorMappingModelEntity IS 'The resources for which the descriptor mapping applies. If empty, the mapping is assumed to be applicable to all resources in which the descriptor appears.';
COMMENT ON COLUMN edfi.DescriptorMappingModelEntity.MappedNamespace IS 'The namespace of the descriptor value to which the from descriptor value is mapped to.';
COMMENT ON COLUMN edfi.DescriptorMappingModelEntity.MappedValue IS 'The descriptor value to which the from descriptor value is being mapped to.';
COMMENT ON COLUMN edfi.DescriptorMappingModelEntity.Namespace IS 'The namespace of the descriptor value that is being mapped to another value.';
COMMENT ON COLUMN edfi.DescriptorMappingModelEntity.Value IS 'The descriptor value that is being mapped to another value.';
COMMENT ON COLUMN edfi.DescriptorMappingModelEntity.ModelEntityDescriptorId IS 'The resources for which the descriptor mapping applies. If empty, the mapping is assumed to be applicable to all resources in which the descriptor appears.';

-- Extended Properties [edfi].[DiagnosisDescriptor] --
COMMENT ON TABLE edfi.DiagnosisDescriptor IS 'This descriptor defines diagnoses that interventions are intended to target.';
COMMENT ON COLUMN edfi.DiagnosisDescriptor.DiagnosisDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[DiplomaLevelDescriptor] --
COMMENT ON TABLE edfi.DiplomaLevelDescriptor IS 'The level of diploma/credential that is awarded to a student in recognition of his/her completion of the curricular requirements.';
COMMENT ON COLUMN edfi.DiplomaLevelDescriptor.DiplomaLevelDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[DiplomaTypeDescriptor] --
COMMENT ON TABLE edfi.DiplomaTypeDescriptor IS 'The type of diploma/credential that is awarded to a student in recognition of his/her completion of the curricular requirements.';
COMMENT ON COLUMN edfi.DiplomaTypeDescriptor.DiplomaTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[DisabilityDescriptor] --
COMMENT ON TABLE edfi.DisabilityDescriptor IS 'This descriptor defines a student''s impairment.';
COMMENT ON COLUMN edfi.DisabilityDescriptor.DisabilityDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[DisabilityDesignationDescriptor] --
COMMENT ON TABLE edfi.DisabilityDesignationDescriptor IS 'The type of disability designation (e.g., IDEA, Section 504).';
COMMENT ON COLUMN edfi.DisabilityDesignationDescriptor.DisabilityDesignationDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[DisabilityDeterminationSourceTypeDescriptor] --
COMMENT ON TABLE edfi.DisabilityDeterminationSourceTypeDescriptor IS 'The source that provided the disability determination.';
COMMENT ON COLUMN edfi.DisabilityDeterminationSourceTypeDescriptor.DisabilityDeterminationSourceTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[DisciplineAction] --
COMMENT ON TABLE edfi.DisciplineAction IS 'This event entity represents actions taken by an education organization after a disruptive event that is recorded as a discipline incident.';
COMMENT ON COLUMN edfi.DisciplineAction.DisciplineActionIdentifier IS 'Identifier assigned by the education organization to the discipline action.';
COMMENT ON COLUMN edfi.DisciplineAction.DisciplineDate IS 'The date of the discipline action.';
COMMENT ON COLUMN edfi.DisciplineAction.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.DisciplineAction.ActualDisciplineActionLength IS 'Indicates the actual length in school days of a student''s disciplinary assignment.';
COMMENT ON COLUMN edfi.DisciplineAction.AssignmentSchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.DisciplineAction.DisciplineActionLength IS 'The length of time in school days for the discipline action (e.g. removal, detention), if applicable.';
COMMENT ON COLUMN edfi.DisciplineAction.DisciplineActionLengthDifferenceReasonDescriptorId IS 'Indicates the reason for the difference, if any, between the official and actual lengths of a student''s disciplinary assignment.';
COMMENT ON COLUMN edfi.DisciplineAction.IEPPlacementMeetingIndicator IS 'An indication as to whether an offense and/or disciplinary action resulted in a meeting of a student''s Individualized Education Program (IEP) team to determine appropriate placement.';
COMMENT ON COLUMN edfi.DisciplineAction.RelatedToZeroTolerancePolicy IS 'An indication of whether or not this disciplinary action taken against a student was imposed as a consequence of state or local zero tolerance policies.';
COMMENT ON COLUMN edfi.DisciplineAction.ResponsibilitySchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';

-- Extended Properties [edfi].[DisciplineActionDiscipline] --
COMMENT ON TABLE edfi.DisciplineActionDiscipline IS 'Type of action, such as removal from the classroom, used to discipline the student involved as a perpetrator in a discipline incident.';
COMMENT ON COLUMN edfi.DisciplineActionDiscipline.DisciplineActionIdentifier IS 'Identifier assigned by the education organization to the discipline action.';
COMMENT ON COLUMN edfi.DisciplineActionDiscipline.DisciplineDate IS 'The date of the discipline action.';
COMMENT ON COLUMN edfi.DisciplineActionDiscipline.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.DisciplineActionDiscipline.DisciplineDescriptorId IS 'Type of action, such as removal from the classroom, used to discipline the student involved as a perpetrator in a discipline incident.';

-- Extended Properties [edfi].[DisciplineActionLengthDifferenceReasonDescriptor] --
COMMENT ON TABLE edfi.DisciplineActionLengthDifferenceReasonDescriptor IS 'Indicates the reason for the difference, if any, between the official and actual lengths of a student''s disciplinary assignment.';
COMMENT ON COLUMN edfi.DisciplineActionLengthDifferenceReasonDescriptor.DisciplineActionLengthDifferenceReasonDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[DisciplineActionStaff] --
COMMENT ON TABLE edfi.DisciplineActionStaff IS 'The staff responsible for enforcing the discipline action.';
COMMENT ON COLUMN edfi.DisciplineActionStaff.DisciplineActionIdentifier IS 'Identifier assigned by the education organization to the discipline action.';
COMMENT ON COLUMN edfi.DisciplineActionStaff.DisciplineDate IS 'The date of the discipline action.';
COMMENT ON COLUMN edfi.DisciplineActionStaff.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.DisciplineActionStaff.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';

-- Extended Properties [edfi].[DisciplineActionStudentDisciplineIncidentBehaviorAssociation] --
COMMENT ON TABLE edfi.DisciplineActionStudentDisciplineIncidentBehaviorAssociation IS 'A reference to the behavior(s) by the student that led or contributed to this specific action.';
COMMENT ON COLUMN edfi.DisciplineActionStudentDisciplineIncidentBehaviorAssociation.DisciplineActionIdentifier IS 'Identifier assigned by the education organization to the discipline action.';
COMMENT ON COLUMN edfi.DisciplineActionStudentDisciplineIncidentBehaviorAssociation.DisciplineDate IS 'The date of the discipline action.';
COMMENT ON COLUMN edfi.DisciplineActionStudentDisciplineIncidentBehaviorAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.DisciplineActionStudentDisciplineIncidentBehaviorAssociation.BehaviorDescriptorId IS 'Describes behavior by category.';
COMMENT ON COLUMN edfi.DisciplineActionStudentDisciplineIncidentBehaviorAssociation.IncidentIdentifier IS 'A locally assigned unique identifier (within the school or school district) to identify each specific DisciplineIncident or occurrence. The same identifier should be used to document the entire discipline incident even if it included multiple offenses and multiple offenders.';
COMMENT ON COLUMN edfi.DisciplineActionStudentDisciplineIncidentBehaviorAssociation.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';

-- Extended Properties [edfi].[DisciplineDescriptor] --
COMMENT ON TABLE edfi.DisciplineDescriptor IS 'This descriptor defines the type of action or removal from the classroom used to discipline the student involved as a perpetrator in a discipline incident.';
COMMENT ON COLUMN edfi.DisciplineDescriptor.DisciplineDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[DisciplineIncident] --
COMMENT ON TABLE edfi.DisciplineIncident IS 'This event entity represents an occurrence of an infraction ranging from a minor behavioral problem that disrupts the orderly functioning of a school or classroom (such as tardiness) to a criminal act that results in the involvement of a law enforcement official (such as robbery). A single event (e.g., a fight) is one incident regardless of how many perpetrators or victims are involved. Discipline incidents are events classified as warranting discipline action.';
COMMENT ON COLUMN edfi.DisciplineIncident.IncidentIdentifier IS 'A locally assigned unique identifier (within the school or school district) to identify each specific DisciplineIncident or occurrence. The same identifier should be used to document the entire discipline incident even if it included multiple offenses and multiple offenders.';
COMMENT ON COLUMN edfi.DisciplineIncident.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.DisciplineIncident.CaseNumber IS 'The case number assigned to the DisciplineIncident by law enforcement or other organization.';
COMMENT ON COLUMN edfi.DisciplineIncident.IncidentCost IS 'The value of any quantifiable monetary loss directly resulting from the discipline incident. Examples include the value of repairs necessitated by vandalism of a school facility, or the value of personnel resources used for repairs or consumed by the incident.';
COMMENT ON COLUMN edfi.DisciplineIncident.IncidentDate IS 'The month, day, and year on which the discipline incident occurred.';
COMMENT ON COLUMN edfi.DisciplineIncident.IncidentDescription IS 'The description for an incident.';
COMMENT ON COLUMN edfi.DisciplineIncident.IncidentLocationDescriptorId IS 'Identifies where the discipline incident occurred and whether or not it occurred on school.';
COMMENT ON COLUMN edfi.DisciplineIncident.IncidentTime IS 'An indication of the time of day the incident took place.';
COMMENT ON COLUMN edfi.DisciplineIncident.ReportedToLawEnforcement IS 'Indicator of whether the incident was reported to law enforcement.';
COMMENT ON COLUMN edfi.DisciplineIncident.ReporterDescriptionDescriptorId IS 'Information on the type of individual who reported the discipline incident. When known and/or if useful, use a more specific option code (e.g., "Counselor" rather than "Professional Staff").';
COMMENT ON COLUMN edfi.DisciplineIncident.ReporterName IS 'Identifies the reporter of the discipline incident by name.';

-- Extended Properties [edfi].[DisciplineIncidentBehavior] --
COMMENT ON TABLE edfi.DisciplineIncidentBehavior IS 'Describes behavior by category and provides a detailed description.';
COMMENT ON COLUMN edfi.DisciplineIncidentBehavior.IncidentIdentifier IS 'A locally assigned unique identifier (within the school or school district) to identify each specific DisciplineIncident or occurrence. The same identifier should be used to document the entire discipline incident even if it included multiple offenses and multiple offenders.';
COMMENT ON COLUMN edfi.DisciplineIncidentBehavior.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.DisciplineIncidentBehavior.BehaviorDescriptorId IS 'Describes behavior by category and provides a detailed description.';
COMMENT ON COLUMN edfi.DisciplineIncidentBehavior.BehaviorDetailedDescription IS 'Specifies a more granular level of detail of a behavior involved in the incident.';

-- Extended Properties [edfi].[DisciplineIncidentExternalParticipant] --
COMMENT ON TABLE edfi.DisciplineIncidentExternalParticipant IS 'Information on an individual involved in the discipline incident.';
COMMENT ON COLUMN edfi.DisciplineIncidentExternalParticipant.IncidentIdentifier IS 'A locally assigned unique identifier (within the school or school district) to identify each specific DisciplineIncident or occurrence. The same identifier should be used to document the entire discipline incident even if it included multiple offenses and multiple offenders.';
COMMENT ON COLUMN edfi.DisciplineIncidentExternalParticipant.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.DisciplineIncidentExternalParticipant.DisciplineIncidentParticipationCodeDescriptorId IS 'The role or type of participation of an individual in the discipline incident.';
COMMENT ON COLUMN edfi.DisciplineIncidentExternalParticipant.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.DisciplineIncidentExternalParticipant.LastSurname IS 'The name borne in common by members of a family.';

-- Extended Properties [edfi].[DisciplineIncidentParticipationCodeDescriptor] --
COMMENT ON TABLE edfi.DisciplineIncidentParticipationCodeDescriptor IS 'The role or type of participation of a person in a discipline incident; for example: Victim, Perpetrator, Witness, Reporter.';
COMMENT ON COLUMN edfi.DisciplineIncidentParticipationCodeDescriptor.DisciplineIncidentParticipationCodeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[DisciplineIncidentWeapon] --
COMMENT ON TABLE edfi.DisciplineIncidentWeapon IS 'Identifies the type of weapon used during an incident. The Federal Gun-Free Schools Act requires states to report the number of students expelled for bringing firearms to school by type of firearm.';
COMMENT ON COLUMN edfi.DisciplineIncidentWeapon.IncidentIdentifier IS 'A locally assigned unique identifier (within the school or school district) to identify each specific DisciplineIncident or occurrence. The same identifier should be used to document the entire discipline incident even if it included multiple offenses and multiple offenders.';
COMMENT ON COLUMN edfi.DisciplineIncidentWeapon.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.DisciplineIncidentWeapon.WeaponDescriptorId IS 'Identifies the type of weapon used during an incident. The Federal Gun-Free Schools Act requires states to report the number of students expelled for bringing firearms to school by type of firearm.';

-- Extended Properties [edfi].[DisplacedStudentStatusDescriptor] --
COMMENT ON TABLE edfi.DisplacedStudentStatusDescriptor IS 'Indicates whether a student has been displaced as a result of a crisis event.';
COMMENT ON COLUMN edfi.DisplacedStudentStatusDescriptor.DisplacedStudentStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[DualCreditInstitutionDescriptor] --
COMMENT ON TABLE edfi.DualCreditInstitutionDescriptor IS 'Custom descriptor of college institutions or categories of institutions participating in the dual credit program.';
COMMENT ON COLUMN edfi.DualCreditInstitutionDescriptor.DualCreditInstitutionDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[DualCreditTypeDescriptor] --
COMMENT ON TABLE edfi.DualCreditTypeDescriptor IS 'Indicates the type of the dual credit program.';
COMMENT ON COLUMN edfi.DualCreditTypeDescriptor.DualCreditTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[DurationIntervalDescriptor] --
COMMENT ON TABLE edfi.DurationIntervalDescriptor IS 'The frequency period for the prescribed service duration. Examples include: Per Session, Per Week, Per Month.';
COMMENT ON COLUMN edfi.DurationIntervalDescriptor.DurationIntervalDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EconomicDisadvantageDescriptor] --
COMMENT ON TABLE edfi.EconomicDisadvantageDescriptor IS 'This descriptor defines the type of economic disadvantage experienced by an individual.';
COMMENT ON COLUMN edfi.EconomicDisadvantageDescriptor.EconomicDisadvantageDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EducationalEnvironmentDescriptor] --
COMMENT ON TABLE edfi.EducationalEnvironmentDescriptor IS 'The setting in which a child receives education and related services.';
COMMENT ON COLUMN edfi.EducationalEnvironmentDescriptor.EducationalEnvironmentDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EducationContent] --
COMMENT ON TABLE edfi.EducationContent IS 'This entity represents materials for students or teachers that can be used for teaching, learning, research, and more. Education content includes full courses, course materials, modules, intervention descriptions, textbooks, streaming videos, tests, software, and any other tools, materials, or techniques used to support access to knowledge.';
COMMENT ON COLUMN edfi.EducationContent.ContentIdentifier IS 'A unique identifier for the education content.';
COMMENT ON COLUMN edfi.EducationContent.AdditionalAuthorsIndicator IS 'Indicates whether there are additional un-named authors. In a research report, this is often marked by the abbreviation "et al".';
COMMENT ON COLUMN edfi.EducationContent.ContentClassDescriptorId IS 'The predominate type or kind characterizing the learning resource.';
COMMENT ON COLUMN edfi.EducationContent.Cost IS 'An amount that has to be paid or spent to buy or obtain the education content.';
COMMENT ON COLUMN edfi.EducationContent.CostRateDescriptorId IS 'The rate by which the cost applies.';
COMMENT ON COLUMN edfi.EducationContent.Description IS 'An extended written representation of the education content.';
COMMENT ON COLUMN edfi.EducationContent.InteractivityStyleDescriptorId IS 'The predominate mode of learning supported by the learning resource. Acceptable values are active, expositive, or mixed.';
COMMENT ON COLUMN edfi.EducationContent.LearningResourceMetadataURI IS 'The URI (typical a URL) pointing to the metadata entry in a LRMI metadata repository, which describes this content item.';
COMMENT ON COLUMN edfi.EducationContent.LearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';
COMMENT ON COLUMN edfi.EducationContent.Namespace IS 'Namespace for the education content.';
COMMENT ON COLUMN edfi.EducationContent.PublicationDate IS 'The date on which this content was first published.';
COMMENT ON COLUMN edfi.EducationContent.PublicationYear IS 'The year at which this content was first published.';
COMMENT ON COLUMN edfi.EducationContent.Publisher IS 'The organization credited with publishing the resource.';
COMMENT ON COLUMN edfi.EducationContent.ShortDescription IS 'A short description or name of the entity.';
COMMENT ON COLUMN edfi.EducationContent.TimeRequired IS 'Approximate or typical time that it takes to work with or through this learning resource for the typical intended target audience expressed in minutes.';
COMMENT ON COLUMN edfi.EducationContent.UseRightsURL IS 'The URL where the owner specifies permissions for using the resource.';
COMMENT ON COLUMN edfi.EducationContent.Version IS 'The version identifier for the content.';

-- Extended Properties [edfi].[EducationContentAppropriateGradeLevel] --
COMMENT ON TABLE edfi.EducationContentAppropriateGradeLevel IS 'Grade levels for which this education content is applicable. If omitted, considered generally applicable.';
COMMENT ON COLUMN edfi.EducationContentAppropriateGradeLevel.ContentIdentifier IS 'A unique identifier for the education content.';
COMMENT ON COLUMN edfi.EducationContentAppropriateGradeLevel.GradeLevelDescriptorId IS 'Grade levels for which this education content is applicable. If omitted, considered generally applicable.';

-- Extended Properties [edfi].[EducationContentAppropriateSex] --
COMMENT ON TABLE edfi.EducationContentAppropriateSex IS 'Sexes for which this education content is applicable. If omitted, considered generally applicable.';
COMMENT ON COLUMN edfi.EducationContentAppropriateSex.ContentIdentifier IS 'A unique identifier for the education content.';
COMMENT ON COLUMN edfi.EducationContentAppropriateSex.SexDescriptorId IS 'Sexes for which this education content is applicable. If omitted, considered generally applicable.';

-- Extended Properties [edfi].[EducationContentAuthor] --
COMMENT ON TABLE edfi.EducationContentAuthor IS 'The individual credited with the creation of the resource.';
COMMENT ON COLUMN edfi.EducationContentAuthor.ContentIdentifier IS 'A unique identifier for the education content.';
COMMENT ON COLUMN edfi.EducationContentAuthor.Author IS 'The individual credited with the creation of the resource.';

-- Extended Properties [edfi].[EducationContentDerivativeSourceEducationContent] --
COMMENT ON TABLE edfi.EducationContentDerivativeSourceEducationContent IS 'Relates the education content source to the education content.';
COMMENT ON COLUMN edfi.EducationContentDerivativeSourceEducationContent.ContentIdentifier IS 'A unique identifier for the education content.';
COMMENT ON COLUMN edfi.EducationContentDerivativeSourceEducationContent.DerivativeSourceContentIdentifier IS 'A unique identifier for the education content.';

-- Extended Properties [edfi].[EducationContentDerivativeSourceLearningResourceMetadataURI] --
COMMENT ON TABLE edfi.EducationContentDerivativeSourceLearningResourceMetadataURI IS 'The URI (typical a URL) pointing to the metadata entry in a LRMI metadata repository, which describes this content item.';
COMMENT ON COLUMN edfi.EducationContentDerivativeSourceLearningResourceMetadataURI.ContentIdentifier IS 'A unique identifier for the education content.';
COMMENT ON COLUMN edfi.EducationContentDerivativeSourceLearningResourceMetadataURI.DerivativeSourceLearningResourceMetadataURI IS 'The URI (typical a URL) pointing to the metadata entry in a LRMI metadata repository, which describes this content item.';

-- Extended Properties [edfi].[EducationContentDerivativeSourceURI] --
COMMENT ON TABLE edfi.EducationContentDerivativeSourceURI IS 'The URI (typical a URL) pointing to an education content item.';
COMMENT ON COLUMN edfi.EducationContentDerivativeSourceURI.ContentIdentifier IS 'A unique identifier for the education content.';
COMMENT ON COLUMN edfi.EducationContentDerivativeSourceURI.DerivativeSourceURI IS 'The URI (typical a URL) pointing to an education content item.';

-- Extended Properties [edfi].[EducationContentLanguage] --
COMMENT ON TABLE edfi.EducationContentLanguage IS 'An indication of the languages in which the Education Content is designed.';
COMMENT ON COLUMN edfi.EducationContentLanguage.ContentIdentifier IS 'A unique identifier for the education content.';
COMMENT ON COLUMN edfi.EducationContentLanguage.LanguageDescriptorId IS 'An indication of the languages in which the Education Content is designed.';

-- Extended Properties [edfi].[EducationOrganization] --
COMMENT ON TABLE edfi.EducationOrganization IS 'This entity represents any public or private institution, organization, or agency that provides instructional or support services to students or staff at any level.';
COMMENT ON COLUMN edfi.EducationOrganization.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducationOrganization.NameOfInstitution IS 'The full, legally accepted name of the institution.';
COMMENT ON COLUMN edfi.EducationOrganization.OperationalStatusDescriptorId IS 'The current operational status of the education organization (e.g., active, inactive).';
COMMENT ON COLUMN edfi.EducationOrganization.ShortNameOfInstitution IS 'A short name for the institution.';
COMMENT ON COLUMN edfi.EducationOrganization.WebSite IS 'The public web site address (URL) for the education organization.';

-- Extended Properties [edfi].[EducationOrganizationAddress] --
COMMENT ON TABLE edfi.EducationOrganizationAddress IS 'The set of elements that describes an address for the education entity, including the street address, city, state, ZIP code, and ZIP code + 4.';
COMMENT ON COLUMN edfi.EducationOrganizationAddress.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducationOrganizationAddress.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.EducationOrganizationAddress.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.EducationOrganizationAddress.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.EducationOrganizationAddress.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.EducationOrganizationAddress.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.EducationOrganizationAddress.ApartmentRoomSuiteNumber IS 'The apartment, room, or suite number of an address.';
COMMENT ON COLUMN edfi.EducationOrganizationAddress.BuildingSiteNumber IS 'The number of the building on the site, if more than one building shares the same address.';
COMMENT ON COLUMN edfi.EducationOrganizationAddress.CongressionalDistrict IS 'The congressional district in which an address is located.';
COMMENT ON COLUMN edfi.EducationOrganizationAddress.CountyFIPSCode IS 'The Federal Information Processing Standards (FIPS) numeric code for the county issued by the National Institute of Standards and Technology (NIST). Counties are considered to be the "first-order subdivisions" of each State and statistically equivalent entity, regardless of their local designations (county, parish, borough, etc.) Counties in different States will have the same code. A unique county number is created when combined with the 2-digit FIPS State Code.';
COMMENT ON COLUMN edfi.EducationOrganizationAddress.DoNotPublishIndicator IS 'An indication that the address should not be published.';
COMMENT ON COLUMN edfi.EducationOrganizationAddress.Latitude IS 'The geographic latitude of the physical address.';
COMMENT ON COLUMN edfi.EducationOrganizationAddress.LocaleDescriptorId IS 'A general geographic indicator that categorizes U.S. territory (e.g., City, Suburban).';
COMMENT ON COLUMN edfi.EducationOrganizationAddress.Longitude IS 'The geographic longitude of the physical address.';
COMMENT ON COLUMN edfi.EducationOrganizationAddress.NameOfCounty IS 'The name of the county, parish, borough, or comparable unit (within a state) in which an address is located.';

-- Extended Properties [edfi].[EducationOrganizationAddressCharacteristic] --
COMMENT ON TABLE edfi.EducationOrganizationAddressCharacteristic IS 'The address characteristic mainly to reflect if Primary and type of communication to be received, e.g.: Primary, Validated, Gets Copy of Report, Discipline Correspondence.';
COMMENT ON COLUMN edfi.EducationOrganizationAddressCharacteristic.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducationOrganizationAddressCharacteristic.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.EducationOrganizationAddressCharacteristic.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.EducationOrganizationAddressCharacteristic.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.EducationOrganizationAddressCharacteristic.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.EducationOrganizationAddressCharacteristic.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.EducationOrganizationAddressCharacteristic.AddressCharacteristicDescriptorId IS 'The address characteristic mainly to reflect if Primary and type of communication to be received, e.g.: Primary, Validated, Gets Copy of Report, Discipline Correspondence.';

-- Extended Properties [edfi].[EducationOrganizationAddressPeriod] --
COMMENT ON TABLE edfi.EducationOrganizationAddressPeriod IS 'The time periods for which the address is valid. For physical addresses, the periods in which the person lived at that address.';
COMMENT ON COLUMN edfi.EducationOrganizationAddressPeriod.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducationOrganizationAddressPeriod.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.EducationOrganizationAddressPeriod.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.EducationOrganizationAddressPeriod.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.EducationOrganizationAddressPeriod.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.EducationOrganizationAddressPeriod.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.EducationOrganizationAddressPeriod.BeginDate IS 'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.EducationOrganizationAddressPeriod.EndDate IS 'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[EducationOrganizationAssociationTypeDescriptor] --
COMMENT ON TABLE edfi.EducationOrganizationAssociationTypeDescriptor IS 'The type of education organization association being represented.';
COMMENT ON COLUMN edfi.EducationOrganizationAssociationTypeDescriptor.EducationOrganizationAssociationTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EducationOrganizationCategory] --
COMMENT ON TABLE edfi.EducationOrganizationCategory IS 'The classification of the education agency within the geographic boundaries of a state according to the level of administrative and operational control granted by the state.';
COMMENT ON COLUMN edfi.EducationOrganizationCategory.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducationOrganizationCategory.EducationOrganizationCategoryDescriptorId IS 'The classification of the education agency within the geographic boundaries of a state according to the level of administrative and operational control granted by the state.';

-- Extended Properties [edfi].[EducationOrganizationCategoryDescriptor] --
COMMENT ON TABLE edfi.EducationOrganizationCategoryDescriptor IS 'The classification of the education agency within the geographic boundaries of a state according to the level of administrative and operational control granted by the state.';
COMMENT ON COLUMN edfi.EducationOrganizationCategoryDescriptor.EducationOrganizationCategoryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EducationOrganizationIdentificationCode] --
COMMENT ON TABLE edfi.EducationOrganizationIdentificationCode IS 'This entity holds different identity codes for an education organization.';
COMMENT ON COLUMN edfi.EducationOrganizationIdentificationCode.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducationOrganizationIdentificationCode.EducationOrganizationIdentificationSystemDescriptorId IS 'A coding scheme that is used for identification and record-keeping.';
COMMENT ON COLUMN edfi.EducationOrganizationIdentificationCode.AssigningOrganizationIdentificationCode IS 'The organization code or name assigning the IdentificationCode.';
COMMENT ON COLUMN edfi.EducationOrganizationIdentificationCode.IdentificationCode IS 'A unique number or alphanumeric code assigned to an education organization by an SEA or other agency.';

-- Extended Properties [edfi].[EducationOrganizationIdentificationSystemDescriptor] --
COMMENT ON TABLE edfi.EducationOrganizationIdentificationSystemDescriptor IS 'This descriptor defines the originating record system and code that is used for record-keeping purposes by education organizations.';
COMMENT ON COLUMN edfi.EducationOrganizationIdentificationSystemDescriptor.EducationOrganizationIdentificationSystemDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EducationOrganizationIndicator] --
COMMENT ON TABLE edfi.EducationOrganizationIndicator IS 'An indicator or metric of an education organization.';
COMMENT ON COLUMN edfi.EducationOrganizationIndicator.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducationOrganizationIndicator.IndicatorDescriptorId IS 'The name or code for the indicator or metric.';
COMMENT ON COLUMN edfi.EducationOrganizationIndicator.DesignatedBy IS 'The person, organization, or department that defined the metric.';
COMMENT ON COLUMN edfi.EducationOrganizationIndicator.IndicatorGroupDescriptorId IS 'The name for a group of indicators.';
COMMENT ON COLUMN edfi.EducationOrganizationIndicator.IndicatorLevelDescriptorId IS 'The value of the indicator or metric, as a value from a controlled vocabulary. The semantics of an empty value is "not submitted."';
COMMENT ON COLUMN edfi.EducationOrganizationIndicator.IndicatorValue IS 'The value of the indicator or metric. The semantics of an empty value is "not submitted."';

-- Extended Properties [edfi].[EducationOrganizationIndicatorPeriod] --
COMMENT ON TABLE edfi.EducationOrganizationIndicatorPeriod IS 'The time period or as-of date for the indicator.';
COMMENT ON COLUMN edfi.EducationOrganizationIndicatorPeriod.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducationOrganizationIndicatorPeriod.IndicatorDescriptorId IS 'The name or code for the indicator or metric.';
COMMENT ON COLUMN edfi.EducationOrganizationIndicatorPeriod.BeginDate IS 'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.EducationOrganizationIndicatorPeriod.EndDate IS 'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[EducationOrganizationInstitutionTelephone] --
COMMENT ON TABLE edfi.EducationOrganizationInstitutionTelephone IS 'The 10-digit telephone number, including the area code, for the education entity.';
COMMENT ON COLUMN edfi.EducationOrganizationInstitutionTelephone.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducationOrganizationInstitutionTelephone.InstitutionTelephoneNumberTypeDescriptorId IS 'The type of communication number listed for an individual or organization.';
COMMENT ON COLUMN edfi.EducationOrganizationInstitutionTelephone.TelephoneNumber IS 'The telephone number including the area code, and extension, if applicable.';

-- Extended Properties [edfi].[EducationOrganizationInternationalAddress] --
COMMENT ON TABLE edfi.EducationOrganizationInternationalAddress IS 'The set of elements that describes the international physical location of the education entity.';
COMMENT ON COLUMN edfi.EducationOrganizationInternationalAddress.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducationOrganizationInternationalAddress.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.EducationOrganizationInternationalAddress.AddressLine1 IS 'The first line of the address.';
COMMENT ON COLUMN edfi.EducationOrganizationInternationalAddress.AddressLine2 IS 'The second line of the address.';
COMMENT ON COLUMN edfi.EducationOrganizationInternationalAddress.AddressLine3 IS 'The third line of the address.';
COMMENT ON COLUMN edfi.EducationOrganizationInternationalAddress.AddressLine4 IS 'The fourth line of the address.';
COMMENT ON COLUMN edfi.EducationOrganizationInternationalAddress.BeginDate IS 'The first date the address is valid. For physical addresses, the date the individual moved to that address.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.EducationOrganizationInternationalAddress.CountryDescriptorId IS 'The name of the country. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.EducationOrganizationInternationalAddress.EndDate IS 'The last date the address is valid. For physical addresses, the date the individual moved from that address.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.EducationOrganizationInternationalAddress.Latitude IS 'The geographic latitude of the physical address.';
COMMENT ON COLUMN edfi.EducationOrganizationInternationalAddress.Longitude IS 'The geographic longitude of the physical address.';

-- Extended Properties [edfi].[EducationOrganizationInterventionPrescriptionAssociation] --
COMMENT ON TABLE edfi.EducationOrganizationInterventionPrescriptionAssociation IS 'This association indicates interventions made available by an education organization. Often, a district-level education organization purchases a set of intervention prescriptions and makes them available to its schools for use on demand.';
COMMENT ON COLUMN edfi.EducationOrganizationInterventionPrescriptionAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducationOrganizationInterventionPrescriptionAssociation.InterventionPrescriptionEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducationOrganizationInterventionPrescriptionAssociation.InterventionPrescriptionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention prescription.';
COMMENT ON COLUMN edfi.EducationOrganizationInterventionPrescriptionAssociation.BeginDate IS 'The begin date of the period during which the intervention prescription is available.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.EducationOrganizationInterventionPrescriptionAssociation.EndDate IS 'The end date of the period during which the intervention prescription is available.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[EducationOrganizationNetwork] --
COMMENT ON TABLE edfi.EducationOrganizationNetwork IS 'This entity is a self-organized membership network of peer-level education organizations intended to provide shared services or collective procurement.';
COMMENT ON COLUMN edfi.EducationOrganizationNetwork.EducationOrganizationNetworkId IS 'The identifier assigned to a network of education organizations. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.EducationOrganizationNetwork.NetworkPurposeDescriptorId IS 'The purpose(s) of the network (e.g., shared services, collective procurement).';

-- Extended Properties [edfi].[EducationOrganizationNetworkAssociation] --
COMMENT ON TABLE edfi.EducationOrganizationNetworkAssociation IS 'Properties of the association between the education organization and its network(s).';
COMMENT ON COLUMN edfi.EducationOrganizationNetworkAssociation.EducationOrganizationNetworkId IS 'The identifier assigned to a network of education organizations. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.EducationOrganizationNetworkAssociation.MemberEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducationOrganizationNetworkAssociation.BeginDate IS 'The date on which the education organization joined this network.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.EducationOrganizationNetworkAssociation.EndDate IS 'The date on which the education organization left this network.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[EducationOrganizationPeerAssociation] --
COMMENT ON TABLE edfi.EducationOrganizationPeerAssociation IS 'The association from an education organization to its peers.';
COMMENT ON COLUMN edfi.EducationOrganizationPeerAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducationOrganizationPeerAssociation.PeerEducationOrganizationId IS 'The identifier assigned to an education organization.';

-- Extended Properties [edfi].[EducationPlanDescriptor] --
COMMENT ON TABLE edfi.EducationPlanDescriptor IS 'The type of education plan(s) the student is following, if appropriate.';
COMMENT ON COLUMN edfi.EducationPlanDescriptor.EducationPlanDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EducationServiceCenter] --
COMMENT ON TABLE edfi.EducationServiceCenter IS 'This entity represents a regional, multi-services public agency authorized by state law to develop, manage and provide services, programs, or other support options (e.g., construction, food services, and technology services) to LEAs.';
COMMENT ON COLUMN edfi.EducationServiceCenter.EducationServiceCenterId IS 'The identifier assigned to an education service center. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.EducationServiceCenter.StateEducationAgencyId IS 'The identifier assigned to a state education agency. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';

-- Extended Properties [edfi].[EducatorPreparationProgram] --
COMMENT ON TABLE edfi.EducatorPreparationProgram IS 'The educator preparation program designed to prepare students to become licensed educators.';
COMMENT ON COLUMN edfi.EducatorPreparationProgram.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducatorPreparationProgram.ProgramName IS 'The name of the educator preparation program.';
COMMENT ON COLUMN edfi.EducatorPreparationProgram.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.EducatorPreparationProgram.AccreditationStatusDescriptorId IS 'The current accreditation status of the educator preparation program.';
COMMENT ON COLUMN edfi.EducatorPreparationProgram.ProgramId IS 'A unique number or alphanumeric code assigned to a program by a school, school system, a state, or other agency or entity.';

-- Extended Properties [edfi].[EducatorPreparationProgramGradeLevel] --
COMMENT ON TABLE edfi.EducatorPreparationProgramGradeLevel IS 'The grade levels served at the educator preparation program.';
COMMENT ON COLUMN edfi.EducatorPreparationProgramGradeLevel.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EducatorPreparationProgramGradeLevel.ProgramName IS 'The name of the educator preparation program.';
COMMENT ON COLUMN edfi.EducatorPreparationProgramGradeLevel.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.EducatorPreparationProgramGradeLevel.GradeLevelDescriptorId IS 'The grade levels served at the educator preparation program.';

-- Extended Properties [edfi].[EducatorRoleDescriptor] --
COMMENT ON TABLE edfi.EducatorRoleDescriptor IS 'The role authorized by the credential or certification, typically associated with service and administrative certifications.';
COMMENT ON COLUMN edfi.EducatorRoleDescriptor.EducatorRoleDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ElectronicMailTypeDescriptor] --
COMMENT ON TABLE edfi.ElectronicMailTypeDescriptor IS 'The type of email listed for an individual or organization.';
COMMENT ON COLUMN edfi.ElectronicMailTypeDescriptor.ElectronicMailTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EligibilityDelayReasonDescriptor] --
COMMENT ON TABLE edfi.EligibilityDelayReasonDescriptor IS 'The reason why the eligibility determination was completed beyond the required timeframe.';
COMMENT ON COLUMN edfi.EligibilityDelayReasonDescriptor.EligibilityDelayReasonDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EligibilityEvaluationTypeDescriptor] --
COMMENT ON TABLE edfi.EligibilityEvaluationTypeDescriptor IS 'Indicates if this is an initial evaluation or a reevaluation.';
COMMENT ON COLUMN edfi.EligibilityEvaluationTypeDescriptor.EligibilityEvaluationTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EmploymentStatusDescriptor] --
COMMENT ON TABLE edfi.EmploymentStatusDescriptor IS 'This descriptor defines the type of employment or contract.';
COMMENT ON COLUMN edfi.EmploymentStatusDescriptor.EmploymentStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EnglishLanguageExamDescriptor] --
COMMENT ON TABLE edfi.EnglishLanguageExamDescriptor IS 'Indicates that a person passed, failed, or did not take an English Language assessment.';
COMMENT ON COLUMN edfi.EnglishLanguageExamDescriptor.EnglishLanguageExamDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EnrollmentTypeDescriptor] --
COMMENT ON TABLE edfi.EnrollmentTypeDescriptor IS 'The type of enrollment reflected by the StudentSchoolAssociation.';
COMMENT ON COLUMN edfi.EnrollmentTypeDescriptor.EnrollmentTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EntryGradeLevelReasonDescriptor] --
COMMENT ON TABLE edfi.EntryGradeLevelReasonDescriptor IS 'The primary reason as to why a staff member determined that a student should be promoted or not (or be demoted) at the end of a given school term.';
COMMENT ON COLUMN edfi.EntryGradeLevelReasonDescriptor.EntryGradeLevelReasonDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EntryTypeDescriptor] --
COMMENT ON TABLE edfi.EntryTypeDescriptor IS 'This descriptor defines the process by which a student enters a school during a given academic session.';
COMMENT ON COLUMN edfi.EntryTypeDescriptor.EntryTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EPPDegreeTypeDescriptor] --
COMMENT ON TABLE edfi.EPPDegreeTypeDescriptor IS 'The type of academic degree awarded upon completion of an educator preparation program.';
COMMENT ON COLUMN edfi.EPPDegreeTypeDescriptor.EPPDegreeTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EPPProgramPathwayDescriptor] --
COMMENT ON TABLE edfi.EPPProgramPathwayDescriptor IS 'The description of the educator preparation program pathway.';
COMMENT ON COLUMN edfi.EPPProgramPathwayDescriptor.EPPProgramPathwayDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[Evaluation] --
COMMENT ON TABLE edfi.Evaluation IS 'An evaluation instrument applied to evaluate an educator.  The evaluation could be internally developed, or could be an industry recognized instrument such as TTESS or Marzano.';
COMMENT ON COLUMN edfi.Evaluation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.Evaluation.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.Evaluation.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.Evaluation.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.Evaluation.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.Evaluation.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.Evaluation.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.Evaluation.EvaluationDescription IS 'The long description of the evaluation.';
COMMENT ON COLUMN edfi.Evaluation.EvaluationTypeDescriptorId IS 'The type of the evaluation.';
COMMENT ON COLUMN edfi.Evaluation.InterRaterReliabilityScore IS 'A score indicating how much homogeneity, or consensus, there is in the ratings given by judges. Most commonly a percentage scale (1-100).';
COMMENT ON COLUMN edfi.Evaluation.MaxNumericRating IS 'The maximum summary numerical rating or score for the evaluation.';
COMMENT ON COLUMN edfi.Evaluation.MinNumericRating IS 'The minimum summary numerical rating or score for the evaluation. If omitted, assumed to be 0.0.';

-- Extended Properties [edfi].[EvaluationDelayReasonDescriptor] --
COMMENT ON TABLE edfi.EvaluationDelayReasonDescriptor IS 'Refers to the justification as to why the evaluation report was completed beyond the state-established timeframe.';
COMMENT ON COLUMN edfi.EvaluationDelayReasonDescriptor.EvaluationDelayReasonDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EvaluationElement] --
COMMENT ON TABLE edfi.EvaluationElement IS 'The lowest-level elements or criterion of performance being evaluated by rubric, quantitative measure, or aggregate survey response.';
COMMENT ON COLUMN edfi.EvaluationElement.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EvaluationElement.EvaluationElementTitle IS 'The name or title of the evaluation element.';
COMMENT ON COLUMN edfi.EvaluationElement.EvaluationObjectiveTitle IS 'The name or title of the evaluation objective.';
COMMENT ON COLUMN edfi.EvaluationElement.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationElement.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationElement.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.EvaluationElement.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.EvaluationElement.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.EvaluationElement.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.EvaluationElement.EvaluationTypeDescriptorId IS 'The type of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationElement.MaxNumericRating IS 'The maximum summary numerical rating or score for the evaluation element.';
COMMENT ON COLUMN edfi.EvaluationElement.MinNumericRating IS 'The minimum summary numerical rating or score for the evaluation element. If omitted, assumed to be 0.0.';
COMMENT ON COLUMN edfi.EvaluationElement.SortOrder IS 'The sort order of the evaluation element.';

-- Extended Properties [edfi].[EvaluationElementRating] --
COMMENT ON TABLE edfi.EvaluationElementRating IS 'The lowest-level rating for an evaluation element for an individual educator.';
COMMENT ON COLUMN edfi.EvaluationElementRating.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EvaluationElementRating.EvaluationDate IS 'The date for the person''s evaluation.';
COMMENT ON COLUMN edfi.EvaluationElementRating.EvaluationElementTitle IS 'The name or title of the evaluation element.';
COMMENT ON COLUMN edfi.EvaluationElementRating.EvaluationObjectiveTitle IS 'The name or title of the evaluation objective.';
COMMENT ON COLUMN edfi.EvaluationElementRating.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationElementRating.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationElementRating.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.EvaluationElementRating.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.EvaluationElementRating.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.EvaluationElementRating.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.EvaluationElementRating.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.EvaluationElementRating.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.EvaluationElementRating.AreaOfRefinement IS 'Area identified for the person to refine or improve as part of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationElementRating.AreaOfReinforcement IS 'Area identified for reinforcement or positive feedback as part of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationElementRating.Comments IS 'Any comments about the performance evaluation to be captured.';
COMMENT ON COLUMN edfi.EvaluationElementRating.EvaluationElementRatingLevelDescriptorId IS 'The rating level achieved based upon the rating or score.';
COMMENT ON COLUMN edfi.EvaluationElementRating.Feedback IS 'Feedback provided to the evaluated person.';

-- Extended Properties [edfi].[EvaluationElementRatingLevel] --
COMMENT ON TABLE edfi.EvaluationElementRatingLevel IS 'The descriptive level(s) of ratings (cut scores) for evaluation element.';
COMMENT ON COLUMN edfi.EvaluationElementRatingLevel.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EvaluationElementRatingLevel.EvaluationElementTitle IS 'The name or title of the evaluation element.';
COMMENT ON COLUMN edfi.EvaluationElementRatingLevel.EvaluationObjectiveTitle IS 'The name or title of the evaluation objective.';
COMMENT ON COLUMN edfi.EvaluationElementRatingLevel.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationElementRatingLevel.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationElementRatingLevel.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.EvaluationElementRatingLevel.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.EvaluationElementRatingLevel.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.EvaluationElementRatingLevel.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.EvaluationElementRatingLevel.EvaluationRatingLevelDescriptorId IS 'The title for a level of rating or evaluation band.';
COMMENT ON COLUMN edfi.EvaluationElementRatingLevel.MaxNumericRating IS 'The maximum numerical rating or score to achieve the evaluation rating level.';
COMMENT ON COLUMN edfi.EvaluationElementRatingLevel.MinNumericRating IS 'The minimum numerical rating or score to achieve the evaluation rating level.';

-- Extended Properties [edfi].[EvaluationElementRatingLevelDescriptor] --
COMMENT ON TABLE edfi.EvaluationElementRatingLevelDescriptor IS 'The rating levels for evaluation elements.';
COMMENT ON COLUMN edfi.EvaluationElementRatingLevelDescriptor.EvaluationElementRatingLevelDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EvaluationElementRatingResult] --
COMMENT ON TABLE edfi.EvaluationElementRatingResult IS 'The numerical summary rating or score for the evaluation element.';
COMMENT ON COLUMN edfi.EvaluationElementRatingResult.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EvaluationElementRatingResult.EvaluationDate IS 'The date for the person''s evaluation.';
COMMENT ON COLUMN edfi.EvaluationElementRatingResult.EvaluationElementTitle IS 'The name or title of the evaluation element.';
COMMENT ON COLUMN edfi.EvaluationElementRatingResult.EvaluationObjectiveTitle IS 'The name or title of the evaluation objective.';
COMMENT ON COLUMN edfi.EvaluationElementRatingResult.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationElementRatingResult.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationElementRatingResult.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.EvaluationElementRatingResult.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.EvaluationElementRatingResult.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.EvaluationElementRatingResult.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.EvaluationElementRatingResult.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.EvaluationElementRatingResult.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.EvaluationElementRatingResult.NumericRating IS 'The numerical summary rating or score for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationElementRatingResult.RatingResultTitle IS 'The title of the rating result.';
COMMENT ON COLUMN edfi.EvaluationElementRatingResult.ResultDatatypeTypeDescriptorId IS 'The datatype of the rating result.';

-- Extended Properties [edfi].[EvaluationObjective] --
COMMENT ON TABLE edfi.EvaluationObjective IS 'A sub-component of an evaluation, a specific educator objective or domain of performance that is being evaluated.';
COMMENT ON COLUMN edfi.EvaluationObjective.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EvaluationObjective.EvaluationObjectiveTitle IS 'The name or title of the evaluation objective.';
COMMENT ON COLUMN edfi.EvaluationObjective.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationObjective.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationObjective.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.EvaluationObjective.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.EvaluationObjective.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.EvaluationObjective.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.EvaluationObjective.EvaluationObjectiveDescription IS 'The long description of the evaluation objective.';
COMMENT ON COLUMN edfi.EvaluationObjective.EvaluationTypeDescriptorId IS 'The type of the evaluation objective.';
COMMENT ON COLUMN edfi.EvaluationObjective.MaxNumericRating IS 'The maximum summary numerical rating or score for the evaluation objective.';
COMMENT ON COLUMN edfi.EvaluationObjective.MinNumericRating IS 'The minimum summary numerical rating or score for the evaluation objective. If omitted, assumed to be 0.0.';
COMMENT ON COLUMN edfi.EvaluationObjective.SortOrder IS 'The sort order of the evaluation objective.';

-- Extended Properties [edfi].[EvaluationObjectiveRating] --
COMMENT ON TABLE edfi.EvaluationObjectiveRating IS 'The rating for the component evaluation objective for an individual educator.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRating.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRating.EvaluationDate IS 'The date for the person''s evaluation.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRating.EvaluationObjectiveTitle IS 'The name or title of the evaluation objective.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRating.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRating.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRating.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRating.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRating.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRating.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRating.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRating.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRating.Comments IS 'Any comments about the performance evaluation to be captured.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRating.ObjectiveRatingLevelDescriptorId IS 'The rating level achieved based upon the rating or score.';

-- Extended Properties [edfi].[EvaluationObjectiveRatingLevel] --
COMMENT ON TABLE edfi.EvaluationObjectiveRatingLevel IS 'The descriptive level(s) of ratings (cut scores) for the evaluation objective.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingLevel.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingLevel.EvaluationObjectiveTitle IS 'The name or title of the evaluation objective.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingLevel.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingLevel.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingLevel.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingLevel.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingLevel.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingLevel.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingLevel.EvaluationRatingLevelDescriptorId IS 'The title for a level of rating or evaluation band.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingLevel.MaxNumericRating IS 'The maximum numerical rating or score to achieve the evaluation rating level.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingLevel.MinNumericRating IS 'The minimum numerical rating or score to achieve the evaluation rating level.';

-- Extended Properties [edfi].[EvaluationObjectiveRatingResult] --
COMMENT ON TABLE edfi.EvaluationObjectiveRatingResult IS 'The numerical summary rating or score for the evaluation objective.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingResult.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingResult.EvaluationDate IS 'The date for the person''s evaluation.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingResult.EvaluationObjectiveTitle IS 'The name or title of the evaluation objective.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingResult.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingResult.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingResult.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingResult.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingResult.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingResult.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingResult.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingResult.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingResult.NumericRating IS 'The numerical summary rating or score for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingResult.RatingResultTitle IS 'The title of the rating result.';
COMMENT ON COLUMN edfi.EvaluationObjectiveRatingResult.ResultDatatypeTypeDescriptorId IS 'The datatype of the rating result.';

-- Extended Properties [edfi].[EvaluationPeriodDescriptor] --
COMMENT ON TABLE edfi.EvaluationPeriodDescriptor IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationPeriodDescriptor.EvaluationPeriodDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EvaluationRating] --
COMMENT ON TABLE edfi.EvaluationRating IS 'The summary weighting for the evaluation instrument for an individual educator.';
COMMENT ON COLUMN edfi.EvaluationRating.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EvaluationRating.EvaluationDate IS 'The date for the person''s evaluation.';
COMMENT ON COLUMN edfi.EvaluationRating.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationRating.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationRating.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.EvaluationRating.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.EvaluationRating.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.EvaluationRating.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.EvaluationRating.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.EvaluationRating.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.EvaluationRating.ActualDuration IS 'The actual or estimated number of clock minutes during which the evaluation was conducted.';
COMMENT ON COLUMN edfi.EvaluationRating.Comments IS 'Any comments about the evaluation to be captured.';
COMMENT ON COLUMN edfi.EvaluationRating.EvaluationRatingLevelDescriptorId IS 'The rating level achieved based upon the rating or score.';
COMMENT ON COLUMN edfi.EvaluationRating.EvaluationRatingStatusDescriptorId IS 'The status of the performance evaluation.';
COMMENT ON COLUMN edfi.EvaluationRating.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.EvaluationRating.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.EvaluationRating.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.EvaluationRating.SessionName IS 'The identifier for the calendar for the academic session.';

-- Extended Properties [edfi].[EvaluationRatingLevel] --
COMMENT ON TABLE edfi.EvaluationRatingLevel IS 'The descriptive level(s) of ratings (cut scores) for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingLevel.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EvaluationRatingLevel.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingLevel.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingLevel.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingLevel.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.EvaluationRatingLevel.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.EvaluationRatingLevel.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.EvaluationRatingLevel.EvaluationRatingLevelDescriptorId IS 'The title for a level of rating or evaluation band.';
COMMENT ON COLUMN edfi.EvaluationRatingLevel.MaxNumericRating IS 'The maximum numerical rating or score to achieve the evaluation rating level.';
COMMENT ON COLUMN edfi.EvaluationRatingLevel.MinNumericRating IS 'The minimum numerical rating or score to achieve the evaluation rating level.';

-- Extended Properties [edfi].[EvaluationRatingLevelDescriptor] --
COMMENT ON TABLE edfi.EvaluationRatingLevelDescriptor IS 'The rating level for evaluations.';
COMMENT ON COLUMN edfi.EvaluationRatingLevelDescriptor.EvaluationRatingLevelDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EvaluationRatingResult] --
COMMENT ON TABLE edfi.EvaluationRatingResult IS 'The numerical summary rating or score for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingResult.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EvaluationRatingResult.EvaluationDate IS 'The date for the person''s evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingResult.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingResult.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingResult.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingResult.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.EvaluationRatingResult.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.EvaluationRatingResult.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.EvaluationRatingResult.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.EvaluationRatingResult.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.EvaluationRatingResult.NumericRating IS 'The numerical summary rating or score for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingResult.RatingResultTitle IS 'The title of the rating result.';
COMMENT ON COLUMN edfi.EvaluationRatingResult.ResultDatatypeTypeDescriptorId IS 'The datatype of the rating result.';

-- Extended Properties [edfi].[EvaluationRatingReviewer] --
COMMENT ON TABLE edfi.EvaluationRatingReviewer IS 'The person(s) that conducted the performance evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewer.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewer.EvaluationDate IS 'The date for the person''s evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewer.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewer.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewer.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewer.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewer.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewer.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewer.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewer.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewer.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewer.LastSurname IS 'The name borne in common by members of a family.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewer.ReviewerPersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewer.ReviewerSourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';

-- Extended Properties [edfi].[EvaluationRatingReviewerReceivedTraining] --
COMMENT ON TABLE edfi.EvaluationRatingReviewerReceivedTraining IS 'An indication that the person administering the performance evaluation has or has not received training on conducting performance measures.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewerReceivedTraining.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewerReceivedTraining.EvaluationDate IS 'The date for the person''s evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewerReceivedTraining.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewerReceivedTraining.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewerReceivedTraining.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewerReceivedTraining.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewerReceivedTraining.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewerReceivedTraining.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewerReceivedTraining.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewerReceivedTraining.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewerReceivedTraining.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewerReceivedTraining.LastSurname IS 'The name borne in common by members of a family.';
COMMENT ON COLUMN edfi.EvaluationRatingReviewerReceivedTraining.InterRaterReliabilityScore IS 'A score indicating how much homogeneity, or consensus, there is in the ratings given by judges. Most commonly a percentage scale (1-100).';
COMMENT ON COLUMN edfi.EvaluationRatingReviewerReceivedTraining.ReceivedTrainingDate IS 'The date on which the person administering the performance measure received training on how to conduct performance measures.';

-- Extended Properties [edfi].[EvaluationRatingStatusDescriptor] --
COMMENT ON TABLE edfi.EvaluationRatingStatusDescriptor IS 'Represents the status of an evaluation rating.';
COMMENT ON COLUMN edfi.EvaluationRatingStatusDescriptor.EvaluationRatingStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EvaluationRubricDimension] --
COMMENT ON TABLE edfi.EvaluationRubricDimension IS 'The cells of a rubric, consisting of a qualitative description, definition, or exemplar with the associated rubric evaluation level.';
COMMENT ON COLUMN edfi.EvaluationRubricDimension.EvaluationRubricRating IS 'The numeric rating associated with the evaluation rubric dimension.';
COMMENT ON COLUMN edfi.EvaluationRubricDimension.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.EvaluationRubricDimension.ProgramEvaluationElementTitle IS 'The name or title of the program evaluation element.';
COMMENT ON COLUMN edfi.EvaluationRubricDimension.ProgramEvaluationPeriodDescriptorId IS 'The name of the period for the program evaluation.';
COMMENT ON COLUMN edfi.EvaluationRubricDimension.ProgramEvaluationTitle IS 'An assigned unique identifier for the student program evaluation.';
COMMENT ON COLUMN edfi.EvaluationRubricDimension.ProgramEvaluationTypeDescriptorId IS 'The type of program evaluation conducted.';
COMMENT ON COLUMN edfi.EvaluationRubricDimension.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.EvaluationRubricDimension.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.EvaluationRubricDimension.EvaluationCriterionDescription IS 'The evaluation criterion description for the evaluation rubric dimension.';
COMMENT ON COLUMN edfi.EvaluationRubricDimension.EvaluationRubricRatingLevelDescriptorId IS 'The rating level achieved for the evaluation rubric dimension.';
COMMENT ON COLUMN edfi.EvaluationRubricDimension.RubricDimensionSortOrder IS 'The sort order of the rubric dimension.';

-- Extended Properties [edfi].[EvaluationTypeDescriptor] --
COMMENT ON TABLE edfi.EvaluationTypeDescriptor IS 'The type of the evaluation.';
COMMENT ON COLUMN edfi.EvaluationTypeDescriptor.EvaluationTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EventCircumstanceDescriptor] --
COMMENT ON TABLE edfi.EventCircumstanceDescriptor IS 'An unusual event occurred during the administration of the assessment. This could include fire alarm, student became ill, etc.';
COMMENT ON COLUMN edfi.EventCircumstanceDescriptor.EventCircumstanceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EventComplianceDescriptor] --
COMMENT ON TABLE edfi.EventComplianceDescriptor IS 'The type of compliance represented by this event.';
COMMENT ON COLUMN edfi.EventComplianceDescriptor.EventComplianceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[EventReasonDescriptor] --
COMMENT ON TABLE edfi.EventReasonDescriptor IS 'The reason why the IDEA event occurred.';
COMMENT ON COLUMN edfi.EventReasonDescriptor.EventReasonDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ExitWithdrawTypeDescriptor] --
COMMENT ON TABLE edfi.ExitWithdrawTypeDescriptor IS 'This descriptor defines the circumstances under which the student exited from membership in an educational institution.';
COMMENT ON COLUMN edfi.ExitWithdrawTypeDescriptor.ExitWithdrawTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[FederalLocaleCodeDescriptor] --
COMMENT ON TABLE edfi.FederalLocaleCodeDescriptor IS 'The federal locale code applicable to an education organization.';
COMMENT ON COLUMN edfi.FederalLocaleCodeDescriptor.FederalLocaleCodeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[FeederSchoolAssociation] --
COMMENT ON TABLE edfi.FeederSchoolAssociation IS 'The association from feeder school to the receiving school.';
COMMENT ON COLUMN edfi.FeederSchoolAssociation.BeginDate IS 'The month, day, and year of the first day of the feeder school association.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.FeederSchoolAssociation.FeederSchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.FeederSchoolAssociation.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.FeederSchoolAssociation.EndDate IS 'The month, day, and year of the last day of the feeder school association.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.FeederSchoolAssociation.FeederRelationshipDescription IS 'Describes the relationship from the feeder school to the receiving school, for example by program emphasis, such as special education, language immersion, science, or performing art.';

-- Extended Properties [edfi].[FieldworkExperience] --
COMMENT ON TABLE edfi.FieldworkExperience IS 'The information regarding a post-secondary instructional course in a particular field of study that typically involves a prescribed number, instruction periods, or meetings for enrolled students.';
COMMENT ON COLUMN edfi.FieldworkExperience.BeginDate IS 'The month, day, and year on which the staff first starts fieldwork. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.FieldworkExperience.FieldworkIdentifier IS 'The unique identifier for the fieldwork experience.';
COMMENT ON COLUMN edfi.FieldworkExperience.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.FieldworkExperience.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.FieldworkExperience.EndDate IS 'The month, day, and year on which the staff ends fieldwork. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.FieldworkExperience.FieldworkTypeDescriptorId IS 'The type of fieldwork being executed by a staff.';
COMMENT ON COLUMN edfi.FieldworkExperience.HoursCompleted IS 'The number of hours completed during the fieldwork experience.';
COMMENT ON COLUMN edfi.FieldworkExperience.ProgramName IS 'The name of the educator preparation program.';
COMMENT ON COLUMN edfi.FieldworkExperience.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.FieldworkExperience.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';

-- Extended Properties [edfi].[FieldworkExperienceCoteaching] --
COMMENT ON TABLE edfi.FieldworkExperienceCoteaching IS 'The act of two teachers (teacher candidate and cooperating teacher) working together with groups of students; sharing the planning, organization, delivery, and assessment of instruction, as well as the physical space.';
COMMENT ON COLUMN edfi.FieldworkExperienceCoteaching.BeginDate IS 'The month, day, and year on which the staff first starts fieldwork. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.FieldworkExperienceCoteaching.FieldworkIdentifier IS 'The unique identifier for the fieldwork experience.';
COMMENT ON COLUMN edfi.FieldworkExperienceCoteaching.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.FieldworkExperienceCoteaching.CoteachingBeginDate IS 'The month, day, and year on which the teacher candidate first starts co-teaching. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.FieldworkExperienceCoteaching.CoteachingEndDate IS 'The month, day, and year on which the teacher candidate stopped co-teaching. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[FieldworkExperienceSectionAssociation] --
COMMENT ON TABLE edfi.FieldworkExperienceSectionAssociation IS 'Associates field work experience with a section.';
COMMENT ON COLUMN edfi.FieldworkExperienceSectionAssociation.BeginDate IS 'The month, day, and year on which the staff first starts fieldwork. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.FieldworkExperienceSectionAssociation.FieldworkIdentifier IS 'The unique identifier for the fieldwork experience.';
COMMENT ON COLUMN edfi.FieldworkExperienceSectionAssociation.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.FieldworkExperienceSectionAssociation.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.FieldworkExperienceSectionAssociation.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.FieldworkExperienceSectionAssociation.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.FieldworkExperienceSectionAssociation.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.FieldworkExperienceSectionAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';

-- Extended Properties [edfi].[FieldworkTypeDescriptor] --
COMMENT ON TABLE edfi.FieldworkTypeDescriptor IS 'The type of fieldwork being executed by a teacher candidate.';
COMMENT ON COLUMN edfi.FieldworkTypeDescriptor.FieldworkTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[FinancialAid] --
COMMENT ON TABLE edfi.FinancialAid IS 'This entity represents the financial aid a person is awarded.';
COMMENT ON COLUMN edfi.FinancialAid.AidTypeDescriptorId IS 'The classification of financial aid awarded to a person for the academic term/year.';
COMMENT ON COLUMN edfi.FinancialAid.BeginDate IS 'The date the award was designated. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.FinancialAid.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.FinancialAid.AidAmount IS 'The amount of financial aid awarded to a person for the term/year.';
COMMENT ON COLUMN edfi.FinancialAid.AidConditionDescription IS 'The description of the condition under which the aid was given.';
COMMENT ON COLUMN edfi.FinancialAid.EndDate IS 'The date the award was removed. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.FinancialAid.PellGrantRecipient IS 'Indicates a person who receives Pell Grant aid.';

-- Extended Properties [edfi].[FinancialCollectionDescriptor] --
COMMENT ON TABLE edfi.FinancialCollectionDescriptor IS 'The accounting period or grouping for which financial information is collected.';
COMMENT ON COLUMN edfi.FinancialCollectionDescriptor.FinancialCollectionDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[FrequencyIntervalDescriptor] --
COMMENT ON TABLE edfi.FrequencyIntervalDescriptor IS 'The frequency period for the prescribed service. Examples include: Session, Week, Month.';
COMMENT ON COLUMN edfi.FrequencyIntervalDescriptor.FrequencyIntervalDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[FunctionDimension] --
COMMENT ON TABLE edfi.FunctionDimension IS 'The NCES function accounting dimension representing an expenditure. The function describes the activity for which a service or material object is acquired. The functions of a school district are generally classified into five broad areas, including instruction, support services, operation of non-instructional services, facilities acquisition and construction, and debt service.';
COMMENT ON COLUMN edfi.FunctionDimension.Code IS 'The code representation of the account function dimension.';
COMMENT ON COLUMN edfi.FunctionDimension.FiscalYear IS 'The fiscal year for which the account function dimension is valid.';
COMMENT ON COLUMN edfi.FunctionDimension.CodeName IS 'A description of the account function dimension.';

-- Extended Properties [edfi].[FunctionDimensionReportingTag] --
COMMENT ON TABLE edfi.FunctionDimensionReportingTag IS 'Optional tag for accountability reporting.';
COMMENT ON COLUMN edfi.FunctionDimensionReportingTag.Code IS 'The code representation of the account function dimension.';
COMMENT ON COLUMN edfi.FunctionDimensionReportingTag.FiscalYear IS 'The fiscal year for which the account function dimension is valid.';
COMMENT ON COLUMN edfi.FunctionDimensionReportingTag.ReportingTagDescriptorId IS 'Optional tag for accountability reporting.';

-- Extended Properties [edfi].[FundDimension] --
COMMENT ON TABLE edfi.FundDimension IS 'The NCES fund accounting dimension. A fund is a fiscal and accounting entity with a self-balancing set of accounts recording cash and other financial resources, together with all related liabilities and residual equities or balances, and changes therein, which are segregated for the purpose of carrying on specific activities or attaining certain objectives in accordance with special regulations, restrictions, or limitations.';
COMMENT ON COLUMN edfi.FundDimension.Code IS 'The code representation of the account fund dimension.';
COMMENT ON COLUMN edfi.FundDimension.FiscalYear IS 'The fiscal year for which the account fund dimension is valid.';
COMMENT ON COLUMN edfi.FundDimension.CodeName IS 'A description of the account fund dimension.';

-- Extended Properties [edfi].[FundDimensionReportingTag] --
COMMENT ON TABLE edfi.FundDimensionReportingTag IS 'Optional tag for accountability reporting.';
COMMENT ON COLUMN edfi.FundDimensionReportingTag.Code IS 'The code representation of the account fund dimension.';
COMMENT ON COLUMN edfi.FundDimensionReportingTag.FiscalYear IS 'The fiscal year for which the account fund dimension is valid.';
COMMENT ON COLUMN edfi.FundDimensionReportingTag.ReportingTagDescriptorId IS 'Optional tag for accountability reporting.';

-- Extended Properties [edfi].[FundingSourceDescriptor] --
COMMENT ON TABLE edfi.FundingSourceDescriptor IS 'The entity or organization providing financial support for a specific activity, project, or position.';
COMMENT ON COLUMN edfi.FundingSourceDescriptor.FundingSourceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[GeneralStudentProgramAssociation] --
COMMENT ON TABLE edfi.GeneralStudentProgramAssociation IS 'This association base class represents the basic relationship between students and programs.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociation.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociation.EndDate IS 'The month, day, and year on which the student exited the program or stopped receiving services.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociation.ReasonExitedDescriptorId IS 'The reason the student left the program within a school or district.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociation.ServedOutsideOfRegularSession IS 'Indicates whether the student received services during the summer session or between sessions.';

-- Extended Properties [edfi].[GeneralStudentProgramAssociationProgramParticipationStatus] --
COMMENT ON TABLE edfi.GeneralStudentProgramAssociationProgramParticipationStatus IS 'The status of the student''s program participation.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociationProgramParticipationStatus.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociationProgramParticipationStatus.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociationProgramParticipationStatus.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociationProgramParticipationStatus.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociationProgramParticipationStatus.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociationProgramParticipationStatus.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociationProgramParticipationStatus.ParticipationStatusDescriptorId IS 'The student''s program participation status.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociationProgramParticipationStatus.StatusBeginDate IS 'The date the student''s program participation status began.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociationProgramParticipationStatus.DesignatedBy IS 'The person, organization, or department that designated the participation status.';
COMMENT ON COLUMN edfi.GeneralStudentProgramAssociationProgramParticipationStatus.StatusEndDate IS 'The date the student''s program participation status ended.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[Goal] --
COMMENT ON TABLE edfi.Goal IS 'The goal for performance improvement assigned to an educator associated with an evaluation element.';
COMMENT ON COLUMN edfi.Goal.AssignmentDate IS 'The month, day, and year on which the goal was assigned.';
COMMENT ON COLUMN edfi.Goal.GoalTitle IS 'The name or title of the goal.';
COMMENT ON COLUMN edfi.Goal.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.Goal.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.Goal.Comments IS 'Any comments about the goal or its completion to be captured.';
COMMENT ON COLUMN edfi.Goal.CompletedDate IS 'The month, day, and year on which the goal was completed.';
COMMENT ON COLUMN edfi.Goal.CompletedIndicator IS 'Indicator that the goal was completed.';
COMMENT ON COLUMN edfi.Goal.DueDate IS 'The month, day, and year on which the goal is due or expected to be completed.';
COMMENT ON COLUMN edfi.Goal.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.Goal.EvaluationElementTitle IS 'The name or title of the evaluation element.';
COMMENT ON COLUMN edfi.Goal.EvaluationObjectiveTitle IS 'The name or title of the evaluation objective.';
COMMENT ON COLUMN edfi.Goal.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.Goal.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.Goal.GoalDescription IS 'The description of the goal.';
COMMENT ON COLUMN edfi.Goal.GoalTypeDescriptorId IS 'The type of the goal.';
COMMENT ON COLUMN edfi.Goal.ParentAssignmentDate IS 'The month, day, and year on which the goal was assigned.';
COMMENT ON COLUMN edfi.Goal.ParentGoalTitle IS 'The name or title of the goal.';
COMMENT ON COLUMN edfi.Goal.ParentPersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.Goal.ParentSourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.Goal.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.Goal.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.Goal.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.Goal.TermDescriptorId IS 'The term for the session during the school year.';

-- Extended Properties [edfi].[GoalTypeDescriptor] --
COMMENT ON TABLE edfi.GoalTypeDescriptor IS 'The type of the goal.';
COMMENT ON COLUMN edfi.GoalTypeDescriptor.GoalTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[Grade] --
COMMENT ON TABLE edfi.Grade IS 'This educational entity represents an overall score or assessment tied to a course over a period of time (i.e., the grading period). Student grades are usually a compilation of marks and other scores.';
COMMENT ON COLUMN edfi.Grade.BeginDate IS 'Month, day, and year of the student''s entry or assignment to the section.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.Grade.GradeTypeDescriptorId IS 'The type of grade reported (e.g., exam, final, grading period).';
COMMENT ON COLUMN edfi.Grade.GradingPeriodDescriptorId IS 'The state''s name of the period for which grades are reported.';
COMMENT ON COLUMN edfi.Grade.GradingPeriodName IS 'The school''s descriptive name of the grading period.';
COMMENT ON COLUMN edfi.Grade.GradingPeriodSchoolYear IS 'The identifier for the grading period school year.';
COMMENT ON COLUMN edfi.Grade.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.Grade.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.Grade.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.Grade.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.Grade.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.Grade.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.Grade.CurrentGradeAsOfDate IS 'As-Of date for a grade posted as the current grade.';
COMMENT ON COLUMN edfi.Grade.CurrentGradeIndicator IS 'An indicator that the posted grade is an interim grade for the grading period and not the final grade.';
COMMENT ON COLUMN edfi.Grade.DiagnosticStatement IS 'A statement provided by the teacher that provides information in addition to the grade or assessment score.';
COMMENT ON COLUMN edfi.Grade.GradeEarnedDescription IS 'A description of the grade earned by the learner.';
COMMENT ON COLUMN edfi.Grade.LetterGradeEarned IS 'A final or interim (grading period) indicator of student performance in a class as submitted by the instructor.';
COMMENT ON COLUMN edfi.Grade.NumericGradeEarned IS 'A final or interim (grading period) indicator of student performance in a class as submitted by the instructor.';
COMMENT ON COLUMN edfi.Grade.PerformanceBaseConversionDescriptorId IS 'A conversion of the level to a standard set of performance levels.';

-- Extended Properties [edfi].[GradebookEntry] --
COMMENT ON TABLE edfi.GradebookEntry IS 'This entity represents an assignment, homework, or classroom assessment to be recorded in a gradebook.';
COMMENT ON COLUMN edfi.GradebookEntry.GradebookEntryIdentifier IS 'A unique number or alphanumeric code assigned to a gradebook entry by the source system.';
COMMENT ON COLUMN edfi.GradebookEntry.Namespace IS 'Namespace URI for the source of the gradebook entry.';
COMMENT ON COLUMN edfi.GradebookEntry.DateAssigned IS 'The date the assignment, homework, or assessment was assigned or executed.';
COMMENT ON COLUMN edfi.GradebookEntry.Description IS 'A description of the assignment, homework, or classroom assessment.';
COMMENT ON COLUMN edfi.GradebookEntry.DueDate IS 'The date the assignment, homework, or assessment is due.';
COMMENT ON COLUMN edfi.GradebookEntry.DueTime IS 'The time the assignment, homework, or assessment is due.';
COMMENT ON COLUMN edfi.GradebookEntry.GradebookEntryTypeDescriptorId IS 'The type of the gradebook entry.';
COMMENT ON COLUMN edfi.GradebookEntry.GradingPeriodDescriptorId IS 'The state''s name of the period for which grades are reported.';
COMMENT ON COLUMN edfi.GradebookEntry.GradingPeriodName IS 'The school''s descriptive name of the grading period.';
COMMENT ON COLUMN edfi.GradebookEntry.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.GradebookEntry.MaxPoints IS 'The maximum number of points  that can be earned for the submission.';
COMMENT ON COLUMN edfi.GradebookEntry.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.GradebookEntry.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.GradebookEntry.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.GradebookEntry.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.GradebookEntry.SourceSectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.GradebookEntry.Title IS 'The name or title of the activity to be recorded in the gradebook entry.';

-- Extended Properties [edfi].[GradebookEntryLearningStandard] --
COMMENT ON TABLE edfi.GradebookEntryLearningStandard IS 'LearningStandard(s) associated with the gradebook entry.';
COMMENT ON COLUMN edfi.GradebookEntryLearningStandard.GradebookEntryIdentifier IS 'A unique number or alphanumeric code assigned to a gradebook entry by the source system.';
COMMENT ON COLUMN edfi.GradebookEntryLearningStandard.Namespace IS 'Namespace URI for the source of the gradebook entry.';
COMMENT ON COLUMN edfi.GradebookEntryLearningStandard.LearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';

-- Extended Properties [edfi].[GradebookEntryTypeDescriptor] --
COMMENT ON TABLE edfi.GradebookEntryTypeDescriptor IS 'The type of the gradebook entry; for example, homework, assignment, quiz, unit test, oral presentation, etc.';
COMMENT ON COLUMN edfi.GradebookEntryTypeDescriptor.GradebookEntryTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[GradeLearningStandardGrade] --
COMMENT ON TABLE edfi.GradeLearningStandardGrade IS 'A collection of learning standards associated with the grade.';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.BeginDate IS 'Month, day, and year of the student''s entry or assignment to the section.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.GradeTypeDescriptorId IS 'The type of grade reported (e.g., exam, final, grading period).';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.GradingPeriodDescriptorId IS 'The state''s name of the period for which grades are reported.';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.GradingPeriodName IS 'The school''s descriptive name of the grading period.';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.GradingPeriodSchoolYear IS 'The identifier for the grading period school year.';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.LearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.DiagnosticStatement IS 'A statement provided by the teacher that provides information in addition to the grade or assessment score.';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.LetterGradeEarned IS 'A final or interim (grading period) indicator of student performance for a learning standard as submitted by the instructor.';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.NumericGradeEarned IS 'A final or interim (grading period) indicator of student performance for a learning standard as submitted by the instructor.';
COMMENT ON COLUMN edfi.GradeLearningStandardGrade.PerformanceBaseConversionDescriptorId IS 'A performance level that describes the student proficiency.';

-- Extended Properties [edfi].[GradeLevelDescriptor] --
COMMENT ON TABLE edfi.GradeLevelDescriptor IS 'This descriptor defines the set of grade levels.';
COMMENT ON COLUMN edfi.GradeLevelDescriptor.GradeLevelDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[GradePointAverageTypeDescriptor] --
COMMENT ON TABLE edfi.GradePointAverageTypeDescriptor IS 'The system used for calculating the grade point average for an individual.';
COMMENT ON COLUMN edfi.GradePointAverageTypeDescriptor.GradePointAverageTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[GradeTypeDescriptor] --
COMMENT ON TABLE edfi.GradeTypeDescriptor IS 'The type of grade in a report card or transcript (e.g., Final, Exam, Grading Period).';
COMMENT ON COLUMN edfi.GradeTypeDescriptor.GradeTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[GradingPeriod] --
COMMENT ON TABLE edfi.GradingPeriod IS 'This entity represents the time span for which grades are reported.';
COMMENT ON COLUMN edfi.GradingPeriod.GradingPeriodDescriptorId IS 'The state''s name of the period for which grades are reported.';
COMMENT ON COLUMN edfi.GradingPeriod.GradingPeriodName IS 'The school''s descriptive name of the grading period.';
COMMENT ON COLUMN edfi.GradingPeriod.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.GradingPeriod.SchoolYear IS 'The identifier for the grading period school year.';
COMMENT ON COLUMN edfi.GradingPeriod.BeginDate IS 'Month, day, and year of the first day of the grading period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.GradingPeriod.EndDate IS 'Month, day, and year of the last day of the grading period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.GradingPeriod.PeriodSequence IS 'The sequential order of this period relative to other periods.';
COMMENT ON COLUMN edfi.GradingPeriod.TotalInstructionalDays IS 'Total days available for educational instruction during the grading period.';

-- Extended Properties [edfi].[GradingPeriodDescriptor] --
COMMENT ON TABLE edfi.GradingPeriodDescriptor IS 'This descriptor defines the state''s name of the period for which grades are reported.';
COMMENT ON COLUMN edfi.GradingPeriodDescriptor.GradingPeriodDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[GraduationPlan] --
COMMENT ON TABLE edfi.GraduationPlan IS 'This entity is a plan outlining the required credits, credits by subject, credits by course, and other criteria required for graduation. A graduation plan may be one or more standard plans defined by an education organization and/or individual plans for some or all students.';
COMMENT ON COLUMN edfi.GraduationPlan.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.GraduationPlan.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.GraduationPlan.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.GraduationPlan.IndividualPlan IS 'An indicator of whether the graduation plan is tailored for an individual.';
COMMENT ON COLUMN edfi.GraduationPlan.TotalRequiredCreditConversion IS 'Conversion factor that when multiplied by the number of credits is equivalent to Carnegie units.';
COMMENT ON COLUMN edfi.GraduationPlan.TotalRequiredCredits IS 'The value of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.GraduationPlan.TotalRequiredCreditTypeDescriptorId IS 'The type of credits or units of value awarded for the completion of a course.';

-- Extended Properties [edfi].[GraduationPlanCreditsByCourse] --
COMMENT ON TABLE edfi.GraduationPlanCreditsByCourse IS 'The total credits required for graduation by taking a specific course, or by taking one or more from a set of courses.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCourse.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCourse.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCourse.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCourse.CourseSetName IS 'Identifying name given to a collection of courses.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCourse.CreditConversion IS 'Conversion factor that when multiplied by the number of credits is equivalent to Carnegie units.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCourse.Credits IS 'The value of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCourse.CreditTypeDescriptorId IS 'The type of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCourse.WhenTakenGradeLevelDescriptorId IS 'The grade level when the student is planned to take the course.';

-- Extended Properties [edfi].[GraduationPlanCreditsByCourseCourse] --
COMMENT ON TABLE edfi.GraduationPlanCreditsByCourseCourse IS 'The course reference that identifies the organization of subject matter and related learning experiences provided for the instruction of students.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCourseCourse.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCourseCourse.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCourseCourse.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCourseCourse.CourseSetName IS 'Identifying name given to a collection of courses.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCourseCourse.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCourseCourse.CourseEducationOrganizationId IS 'The identifier assigned to an education organization.';

-- Extended Properties [edfi].[GraduationPlanCreditsByCreditCategory] --
COMMENT ON TABLE edfi.GraduationPlanCreditsByCreditCategory IS 'The total credits required for graduation based on the credit category.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCreditCategory.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCreditCategory.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCreditCategory.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCreditCategory.CreditCategoryDescriptorId IS 'A categorization for the course transcript credits awarded in the course transcript.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCreditCategory.CreditConversion IS 'Conversion factor that when multiplied by the number of credits is equivalent to Carnegie units.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCreditCategory.Credits IS 'The value of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsByCreditCategory.CreditTypeDescriptorId IS 'The type of credits or units of value awarded for the completion of a course.';

-- Extended Properties [edfi].[GraduationPlanCreditsBySubject] --
COMMENT ON TABLE edfi.GraduationPlanCreditsBySubject IS 'The total credits required in subject to graduate. Only those courses identified as a high school course requirement are eligible to meet subject credit requirements.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsBySubject.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsBySubject.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsBySubject.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsBySubject.AcademicSubjectDescriptorId IS 'The intended major subject area of the graduation requirement.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsBySubject.CreditConversion IS 'Conversion factor that when multiplied by the number of credits is equivalent to Carnegie units.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsBySubject.Credits IS 'The value of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.GraduationPlanCreditsBySubject.CreditTypeDescriptorId IS 'The type of credits or units of value awarded for the completion of a course.';

-- Extended Properties [edfi].[GraduationPlanRequiredAssessment] --
COMMENT ON TABLE edfi.GraduationPlanRequiredAssessment IS 'The assessments and associated required score and performance level needed to satisfy graduation requirements.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessment.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessment.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessment.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessment.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessment.Namespace IS 'Namespace for the assessment.';

-- Extended Properties [edfi].[GraduationPlanRequiredAssessmentPerformanceLevel] --
COMMENT ON TABLE edfi.GraduationPlanRequiredAssessmentPerformanceLevel IS 'Performance level required to be met or exceeded.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentPerformanceLevel.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentPerformanceLevel.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentPerformanceLevel.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentPerformanceLevel.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentPerformanceLevel.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentPerformanceLevel.AssessmentReportingMethodDescriptorId IS 'The method that the instructor of the class uses to report the performance and achievement of all students. It may be a qualitative method such as individualized teacher comments or a quantitative method such as a letter or numerical grade. In some cases, more than one type of reporting method may be used.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentPerformanceLevel.MaximumScore IS 'The maximum score to make the indicated level of performance.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentPerformanceLevel.MinimumScore IS 'The minimum score required to make the indicated level of performance.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentPerformanceLevel.PerformanceLevelDescriptorId IS 'The performance level(s) defined for the assessment.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentPerformanceLevel.PerformanceLevelIndicatorName IS 'The name of the indicator being measured for a collection of performance level values.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentPerformanceLevel.ResultDatatypeTypeDescriptorId IS 'The datatype of the result. The results can be expressed as a number, percentile, range, level, etc.';

-- Extended Properties [edfi].[GraduationPlanRequiredAssessmentScore] --
COMMENT ON TABLE edfi.GraduationPlanRequiredAssessmentScore IS 'Score required to be met or exceeded.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentScore.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentScore.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentScore.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentScore.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentScore.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentScore.AssessmentReportingMethodDescriptorId IS 'The method that the administrator of the assessment uses to report the performance and achievement of all students. It may be a qualitative method such as performance level descriptors or a quantitative method such as a numerical grade or cut score. More than one type of reporting method may be used.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentScore.MaximumScore IS 'The maximum score possible on the assessment.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentScore.MinimumScore IS 'The minimum score possible on the assessment.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredAssessmentScore.ResultDatatypeTypeDescriptorId IS 'The datatype of the result. The results can be expressed as a number, percentile, range, level, etc.';

-- Extended Properties [edfi].[GraduationPlanRequiredCertification] --
COMMENT ON TABLE edfi.GraduationPlanRequiredCertification IS 'The title or reference to the certification(s) required for graduation.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredCertification.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredCertification.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredCertification.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredCertification.CertificationTitle IS 'The title of the certification required for graduation.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredCertification.CertificationIdentifier IS 'Identifier or serial number assigned to the certification.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredCertification.CertificationRouteDescriptorId IS 'The process, program, or pathway used to obtain a certification.';
COMMENT ON COLUMN edfi.GraduationPlanRequiredCertification.Namespace IS 'The namespace for the certification, typically associated with the issuing authority.';

-- Extended Properties [edfi].[GraduationPlanTypeDescriptor] --
COMMENT ON TABLE edfi.GraduationPlanTypeDescriptor IS 'This descriptor defines the set of graduation plan types.';
COMMENT ON COLUMN edfi.GraduationPlanTypeDescriptor.GraduationPlanTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[GunFreeSchoolsActReportingStatusDescriptor] --
COMMENT ON TABLE edfi.GunFreeSchoolsActReportingStatusDescriptor IS 'An indication of whether the school or local education agency (LEA) submitted a Gun-Free Schools Act (GFSA) of 1994 report to the state, as defined by Title 18, Section 921.';
COMMENT ON COLUMN edfi.GunFreeSchoolsActReportingStatusDescriptor.GunFreeSchoolsActReportingStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[HireStatusDescriptor] --
COMMENT ON TABLE edfi.HireStatusDescriptor IS 'The descriptor holds the current status of the application for hire.';
COMMENT ON COLUMN edfi.HireStatusDescriptor.HireStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[HiringSourceDescriptor] --
COMMENT ON TABLE edfi.HiringSourceDescriptor IS 'The descriptor holds the source for the application.';
COMMENT ON COLUMN edfi.HiringSourceDescriptor.HiringSourceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[HomelessPrimaryNighttimeResidenceDescriptor] --
COMMENT ON TABLE edfi.HomelessPrimaryNighttimeResidenceDescriptor IS 'The primary nighttime residence of the student at the time the student is identified as homeless.';
COMMENT ON COLUMN edfi.HomelessPrimaryNighttimeResidenceDescriptor.HomelessPrimaryNighttimeResidenceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[HomelessProgramServiceDescriptor] --
COMMENT ON TABLE edfi.HomelessProgramServiceDescriptor IS 'This descriptor defines the services provided by an education organization to populations of students associated with a homeless program.';
COMMENT ON COLUMN edfi.HomelessProgramServiceDescriptor.HomelessProgramServiceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[IDEAEvent] --
COMMENT ON TABLE edfi.IDEAEvent IS 'EARLY ACCESS: An IDEA related student event describing status, dates and narrative.';
COMMENT ON COLUMN edfi.IDEAEvent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.IDEAEvent.IDEAEventIdentifier IS '	A unique identifier for the event record as assigned by the provider of IEP services.';
COMMENT ON COLUMN edfi.IDEAEvent.IDEAEventTypeDescriptorId IS 'The specific legal step, procedure, or standard event milestone captured as part of IDEA compliance requirements.';
COMMENT ON COLUMN edfi.IDEAEvent.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.IDEAEvent.BeginDate IS 'The date when the IDEA related event started. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.IDEAEvent.EndDate IS 'The date when the IDEA related event concluded. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.IDEAEvent.EventComplianceDescriptorId IS 'The type of compliance represented by this event.';
COMMENT ON COLUMN edfi.IDEAEvent.EventNarrative IS 'Detailed and summary notes recorded during the event.';
COMMENT ON COLUMN edfi.IDEAEvent.EventReasonDescriptorId IS 'The reason why the IDEA event occurred.';

-- Extended Properties [edfi].[IDEAEventTypeDescriptor] --
COMMENT ON TABLE edfi.IDEAEventTypeDescriptor IS 'The specific legal step, procedure, or standard event milestone captured as part of IDEA compliance requirements.';
COMMENT ON COLUMN edfi.IDEAEventTypeDescriptor.IDEAEventTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[IDEAPartDescriptor] --
COMMENT ON TABLE edfi.IDEAPartDescriptor IS 'Indicates if the evaluation is done under Part B IDEA or Part C IDEA.';
COMMENT ON COLUMN edfi.IDEAPartDescriptor.IDEAPartDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[IdentificationDocumentUseDescriptor] --
COMMENT ON TABLE edfi.IdentificationDocumentUseDescriptor IS 'Identifies the type of use given to an identification document.';
COMMENT ON COLUMN edfi.IdentificationDocumentUseDescriptor.IdentificationDocumentUseDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[IEPGoalTypeDescriptor] --
COMMENT ON TABLE edfi.IEPGoalTypeDescriptor IS 'A focused goal for an Individualized Education Program (IEP).';
COMMENT ON COLUMN edfi.IEPGoalTypeDescriptor.IEPGoalTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[IEPStatusDescriptor] --
COMMENT ON TABLE edfi.IEPStatusDescriptor IS 'The current status of the IEP.';
COMMENT ON COLUMN edfi.IEPStatusDescriptor.IEPStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ImmunizationTypeDescriptor] --
COMMENT ON TABLE edfi.ImmunizationTypeDescriptor IS 'An indication of the type of immunization that an individual has satisfactorily received.';
COMMENT ON COLUMN edfi.ImmunizationTypeDescriptor.ImmunizationTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[IncidentLocationDescriptor] --
COMMENT ON TABLE edfi.IncidentLocationDescriptor IS 'Identifies where the incident occurred and whether or not it occurred on school property.';
COMMENT ON COLUMN edfi.IncidentLocationDescriptor.IncidentLocationDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[IndicatorDescriptor] --
COMMENT ON TABLE edfi.IndicatorDescriptor IS 'The name or code for the indicator or metric.';
COMMENT ON COLUMN edfi.IndicatorDescriptor.IndicatorDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[IndicatorGroupDescriptor] --
COMMENT ON TABLE edfi.IndicatorGroupDescriptor IS 'The name for a group of indicators.';
COMMENT ON COLUMN edfi.IndicatorGroupDescriptor.IndicatorGroupDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[IndicatorLevelDescriptor] --
COMMENT ON TABLE edfi.IndicatorLevelDescriptor IS 'The value of the indicator or metric, as a value from a controlled vocabulary. The semantics of an empty value is "not submitted."';
COMMENT ON COLUMN edfi.IndicatorLevelDescriptor.IndicatorLevelDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[InstitutionTelephoneNumberTypeDescriptor] --
COMMENT ON TABLE edfi.InstitutionTelephoneNumberTypeDescriptor IS 'The type of communication number listed for an organization.';
COMMENT ON COLUMN edfi.InstitutionTelephoneNumberTypeDescriptor.InstitutionTelephoneNumberTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[InstructionalSettingDescriptor] --
COMMENT ON TABLE edfi.InstructionalSettingDescriptor IS 'The setting authorized by the certification in which a person receives education and related services.';
COMMENT ON COLUMN edfi.InstructionalSettingDescriptor.InstructionalSettingDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[InteractivityStyleDescriptor] --
COMMENT ON TABLE edfi.InteractivityStyleDescriptor IS 'The predominate mode of learning supported by the learning resource. Acceptable values are active, expositive, or mixed.';
COMMENT ON COLUMN edfi.InteractivityStyleDescriptor.InteractivityStyleDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[InternetAccessDescriptor] --
COMMENT ON TABLE edfi.InternetAccessDescriptor IS 'The type of Internet access available.';
COMMENT ON COLUMN edfi.InternetAccessDescriptor.InternetAccessDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[InternetAccessTypeInResidenceDescriptor] --
COMMENT ON TABLE edfi.InternetAccessTypeInResidenceDescriptor IS 'The primary type of internet service used in the student’s primary place of residence.';
COMMENT ON COLUMN edfi.InternetAccessTypeInResidenceDescriptor.InternetAccessTypeInResidenceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[InternetPerformanceInResidenceDescriptor] --
COMMENT ON TABLE edfi.InternetPerformanceInResidenceDescriptor IS 'An indication of whether the student can complete the full range of learning activities, including video streaming and assignment upload, without interruptions caused by poor internet performance in their primary place of residence.';
COMMENT ON COLUMN edfi.InternetPerformanceInResidenceDescriptor.InternetPerformanceInResidenceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[Intervention] --
COMMENT ON TABLE edfi.Intervention IS 'An implementation of an instructional approach focusing on the specific techniques and materials used to teach a given subject.';
COMMENT ON COLUMN edfi.Intervention.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.Intervention.InterventionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention.';
COMMENT ON COLUMN edfi.Intervention.BeginDate IS 'The start date for the intervention implementation.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.Intervention.DeliveryMethodDescriptorId IS 'The way in which an intervention was implemented.';
COMMENT ON COLUMN edfi.Intervention.EndDate IS 'The end date for the intervention implementation.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.Intervention.InterventionClassDescriptorId IS 'The way in which an intervention is used: curriculum, supplement, or practice.';
COMMENT ON COLUMN edfi.Intervention.MaxDosage IS 'The maximum duration of time in minutes that may be assigned for the intervention.';
COMMENT ON COLUMN edfi.Intervention.MinDosage IS 'The minimum duration of time in minutes that may be assigned for the intervention.';
COMMENT ON COLUMN edfi.Intervention.Namespace IS 'Namespace for the intervention.';

-- Extended Properties [edfi].[InterventionAppropriateGradeLevel] --
COMMENT ON TABLE edfi.InterventionAppropriateGradeLevel IS 'Grade levels for the intervention. If omitted, considered generally applicable.';
COMMENT ON COLUMN edfi.InterventionAppropriateGradeLevel.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionAppropriateGradeLevel.InterventionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention.';
COMMENT ON COLUMN edfi.InterventionAppropriateGradeLevel.GradeLevelDescriptorId IS 'Grade levels for the intervention. If omitted, considered generally applicable.';

-- Extended Properties [edfi].[InterventionAppropriateSex] --
COMMENT ON TABLE edfi.InterventionAppropriateSex IS 'Sexes for the intervention. If omitted, considered generally applicable.';
COMMENT ON COLUMN edfi.InterventionAppropriateSex.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionAppropriateSex.InterventionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention.';
COMMENT ON COLUMN edfi.InterventionAppropriateSex.SexDescriptorId IS 'Sexes for the intervention. If omitted, considered generally applicable.';

-- Extended Properties [edfi].[InterventionClassDescriptor] --
COMMENT ON TABLE edfi.InterventionClassDescriptor IS 'The way in which an intervention is used: curriculum, supplement, or practice.';
COMMENT ON COLUMN edfi.InterventionClassDescriptor.InterventionClassDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[InterventionDiagnosis] --
COMMENT ON TABLE edfi.InterventionDiagnosis IS 'Targeted purpose of the intervention.';
COMMENT ON COLUMN edfi.InterventionDiagnosis.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionDiagnosis.InterventionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention.';
COMMENT ON COLUMN edfi.InterventionDiagnosis.DiagnosisDescriptorId IS 'Targeted purpose of the intervention.';

-- Extended Properties [edfi].[InterventionEducationContent] --
COMMENT ON TABLE edfi.InterventionEducationContent IS 'Relates the education content source to the education content.';
COMMENT ON COLUMN edfi.InterventionEducationContent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionEducationContent.InterventionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention.';
COMMENT ON COLUMN edfi.InterventionEducationContent.ContentIdentifier IS 'A unique identifier for the education content.';

-- Extended Properties [edfi].[InterventionEffectivenessRatingDescriptor] --
COMMENT ON TABLE edfi.InterventionEffectivenessRatingDescriptor IS 'An intervention demonstrates effectiveness if the research has shown that the program caused an improvement in outcomes. Rating Values: positive effects, potentially positive effects, mixed effects, potentially negative effects, negative effects, and no discernible effects.';
COMMENT ON COLUMN edfi.InterventionEffectivenessRatingDescriptor.InterventionEffectivenessRatingDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[InterventionInterventionPrescription] --
COMMENT ON TABLE edfi.InterventionInterventionPrescription IS 'The reference to the intervention prescription being followed in this intervention implementation.';
COMMENT ON COLUMN edfi.InterventionInterventionPrescription.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionInterventionPrescription.InterventionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention.';
COMMENT ON COLUMN edfi.InterventionInterventionPrescription.InterventionPrescriptionEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionInterventionPrescription.InterventionPrescriptionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention prescription.';

-- Extended Properties [edfi].[InterventionLearningResourceMetadataURI] --
COMMENT ON TABLE edfi.InterventionLearningResourceMetadataURI IS 'The URI (typical a URL) pointing to the metadata entry in a LRMI metadata repository, which describes this content item.';
COMMENT ON COLUMN edfi.InterventionLearningResourceMetadataURI.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionLearningResourceMetadataURI.InterventionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention.';
COMMENT ON COLUMN edfi.InterventionLearningResourceMetadataURI.LearningResourceMetadataURI IS 'The URI (typical a URL) pointing to the metadata entry in a LRMI metadata repository, which describes this content item.';

-- Extended Properties [edfi].[InterventionMeetingTime] --
COMMENT ON TABLE edfi.InterventionMeetingTime IS 'The times at which this intervention is scheduled to meet.';
COMMENT ON COLUMN edfi.InterventionMeetingTime.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionMeetingTime.InterventionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention.';
COMMENT ON COLUMN edfi.InterventionMeetingTime.EndTime IS 'An indication of the time of day the meeting time ends.';
COMMENT ON COLUMN edfi.InterventionMeetingTime.StartTime IS 'An indication of the time of day the meeting time begins.';

-- Extended Properties [edfi].[InterventionPopulationServed] --
COMMENT ON TABLE edfi.InterventionPopulationServed IS 'A subset of students that are the focus of the intervention.';
COMMENT ON COLUMN edfi.InterventionPopulationServed.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionPopulationServed.InterventionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention.';
COMMENT ON COLUMN edfi.InterventionPopulationServed.PopulationServedDescriptorId IS 'A subset of students that are the focus of the intervention.';

-- Extended Properties [edfi].[InterventionPrescription] --
COMMENT ON TABLE edfi.InterventionPrescription IS 'This entity represents a formal prescription of an instructional approach focusing on the specific techniques and materials used to teach a given subject. This can be prescribed by academic research, an interventions vendor, or another entity.';
COMMENT ON COLUMN edfi.InterventionPrescription.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionPrescription.InterventionPrescriptionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention prescription.';
COMMENT ON COLUMN edfi.InterventionPrescription.DeliveryMethodDescriptorId IS 'The way in which an intervention was implemented: individual, small group, whole class, or whole school.';
COMMENT ON COLUMN edfi.InterventionPrescription.InterventionClassDescriptorId IS 'The way in which an intervention is used: curriculum, supplement, or practice.';
COMMENT ON COLUMN edfi.InterventionPrescription.MaxDosage IS 'The maximum duration of time in minutes that is recommended for the intervention.';
COMMENT ON COLUMN edfi.InterventionPrescription.MinDosage IS 'The minimum duration of time in minutes that is recommended for the intervention.';
COMMENT ON COLUMN edfi.InterventionPrescription.Namespace IS 'Namespace for the intervention.';

-- Extended Properties [edfi].[InterventionPrescriptionAppropriateGradeLevel] --
COMMENT ON TABLE edfi.InterventionPrescriptionAppropriateGradeLevel IS 'Grade levels for the prescribed intervention. If omitted, considered generally applicable.';
COMMENT ON COLUMN edfi.InterventionPrescriptionAppropriateGradeLevel.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionPrescriptionAppropriateGradeLevel.InterventionPrescriptionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention prescription.';
COMMENT ON COLUMN edfi.InterventionPrescriptionAppropriateGradeLevel.GradeLevelDescriptorId IS 'Grade levels for the prescribed intervention. If omitted, considered generally applicable.';

-- Extended Properties [edfi].[InterventionPrescriptionAppropriateSex] --
COMMENT ON TABLE edfi.InterventionPrescriptionAppropriateSex IS 'Sexes for the intervention prescription. If omitted, considered generally applicable.';
COMMENT ON COLUMN edfi.InterventionPrescriptionAppropriateSex.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionPrescriptionAppropriateSex.InterventionPrescriptionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention prescription.';
COMMENT ON COLUMN edfi.InterventionPrescriptionAppropriateSex.SexDescriptorId IS 'Sexes for the intervention prescription. If omitted, considered generally applicable.';

-- Extended Properties [edfi].[InterventionPrescriptionDiagnosis] --
COMMENT ON TABLE edfi.InterventionPrescriptionDiagnosis IS 'Targeted purpose of the intervention prescription.';
COMMENT ON COLUMN edfi.InterventionPrescriptionDiagnosis.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionPrescriptionDiagnosis.InterventionPrescriptionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention prescription.';
COMMENT ON COLUMN edfi.InterventionPrescriptionDiagnosis.DiagnosisDescriptorId IS 'Targeted purpose of the intervention prescription.';

-- Extended Properties [edfi].[InterventionPrescriptionEducationContent] --
COMMENT ON TABLE edfi.InterventionPrescriptionEducationContent IS 'Relates the education content source to the education content.';
COMMENT ON COLUMN edfi.InterventionPrescriptionEducationContent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionPrescriptionEducationContent.InterventionPrescriptionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention prescription.';
COMMENT ON COLUMN edfi.InterventionPrescriptionEducationContent.ContentIdentifier IS 'A unique identifier for the education content.';

-- Extended Properties [edfi].[InterventionPrescriptionLearningResourceMetadataURI] --
COMMENT ON TABLE edfi.InterventionPrescriptionLearningResourceMetadataURI IS 'The URI (typical a URL) pointing to the metadata entry in a LRMI metadata repository, which describes this content item.';
COMMENT ON COLUMN edfi.InterventionPrescriptionLearningResourceMetadataURI.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionPrescriptionLearningResourceMetadataURI.InterventionPrescriptionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention prescription.';
COMMENT ON COLUMN edfi.InterventionPrescriptionLearningResourceMetadataURI.LearningResourceMetadataURI IS 'The URI (typical a URL) pointing to the metadata entry in a LRMI metadata repository, which describes this content item.';

-- Extended Properties [edfi].[InterventionPrescriptionPopulationServed] --
COMMENT ON TABLE edfi.InterventionPrescriptionPopulationServed IS 'A subset of students that are the focus of the intervention prescription.';
COMMENT ON COLUMN edfi.InterventionPrescriptionPopulationServed.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionPrescriptionPopulationServed.InterventionPrescriptionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention prescription.';
COMMENT ON COLUMN edfi.InterventionPrescriptionPopulationServed.PopulationServedDescriptorId IS 'A subset of students that are the focus of the intervention prescription.';

-- Extended Properties [edfi].[InterventionPrescriptionURI] --
COMMENT ON TABLE edfi.InterventionPrescriptionURI IS 'The URI (typical a URL) pointing to an education content item.';
COMMENT ON COLUMN edfi.InterventionPrescriptionURI.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionPrescriptionURI.InterventionPrescriptionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention prescription.';
COMMENT ON COLUMN edfi.InterventionPrescriptionURI.URI IS 'The URI (typical a URL) pointing to an education content item.';

-- Extended Properties [edfi].[InterventionStaff] --
COMMENT ON TABLE edfi.InterventionStaff IS 'Relates the staff member associated with the Intervention.';
COMMENT ON COLUMN edfi.InterventionStaff.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionStaff.InterventionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention.';
COMMENT ON COLUMN edfi.InterventionStaff.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';

-- Extended Properties [edfi].[InterventionStudy] --
COMMENT ON TABLE edfi.InterventionStudy IS 'An experimental or quasi-experimental study of an intervention technique.';
COMMENT ON COLUMN edfi.InterventionStudy.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionStudy.InterventionStudyIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention study.';
COMMENT ON COLUMN edfi.InterventionStudy.DeliveryMethodDescriptorId IS 'The way in which an intervention was implemented: individual, small group, whole class, or whole school.';
COMMENT ON COLUMN edfi.InterventionStudy.InterventionClassDescriptorId IS 'The way in which an intervention is used: curriculum, supplement, or practice.';
COMMENT ON COLUMN edfi.InterventionStudy.InterventionPrescriptionEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionStudy.InterventionPrescriptionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention prescription.';
COMMENT ON COLUMN edfi.InterventionStudy.Participants IS 'The number of participants observed in the study.';

-- Extended Properties [edfi].[InterventionStudyAppropriateGradeLevel] --
COMMENT ON TABLE edfi.InterventionStudyAppropriateGradeLevel IS 'Grade levels participating in this study.';
COMMENT ON COLUMN edfi.InterventionStudyAppropriateGradeLevel.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionStudyAppropriateGradeLevel.InterventionStudyIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention study.';
COMMENT ON COLUMN edfi.InterventionStudyAppropriateGradeLevel.GradeLevelDescriptorId IS 'Grade levels participating in this study.';

-- Extended Properties [edfi].[InterventionStudyAppropriateSex] --
COMMENT ON TABLE edfi.InterventionStudyAppropriateSex IS 'Sexes participating in this study. If omitted, considered generally applicable.';
COMMENT ON COLUMN edfi.InterventionStudyAppropriateSex.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionStudyAppropriateSex.InterventionStudyIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention study.';
COMMENT ON COLUMN edfi.InterventionStudyAppropriateSex.SexDescriptorId IS 'Sexes participating in this study. If omitted, considered generally applicable.';

-- Extended Properties [edfi].[InterventionStudyEducationContent] --
COMMENT ON TABLE edfi.InterventionStudyEducationContent IS 'Relates the education content source to the education content.';
COMMENT ON COLUMN edfi.InterventionStudyEducationContent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionStudyEducationContent.InterventionStudyIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention study.';
COMMENT ON COLUMN edfi.InterventionStudyEducationContent.ContentIdentifier IS 'A unique identifier for the education content.';

-- Extended Properties [edfi].[InterventionStudyInterventionEffectiveness] --
COMMENT ON TABLE edfi.InterventionStudyInterventionEffectiveness IS 'Measurement of the effectiveness of the intervention study per diagnosis.';
COMMENT ON COLUMN edfi.InterventionStudyInterventionEffectiveness.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionStudyInterventionEffectiveness.InterventionStudyIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention study.';
COMMENT ON COLUMN edfi.InterventionStudyInterventionEffectiveness.DiagnosisDescriptorId IS 'Targeted purpose of the intervention (e.g., attendance issue, dropout risk) for which the effectiveness is measured.';
COMMENT ON COLUMN edfi.InterventionStudyInterventionEffectiveness.GradeLevelDescriptorId IS 'Grade level for which effectiveness is measured.';
COMMENT ON COLUMN edfi.InterventionStudyInterventionEffectiveness.PopulationServedDescriptorId IS 'Population for which effectiveness is measured.';
COMMENT ON COLUMN edfi.InterventionStudyInterventionEffectiveness.ImprovementIndex IS 'Along a percentile distribution of students, the improvement index represents the change in an average student''s percentile rank that is considered to be due to the intervention.';
COMMENT ON COLUMN edfi.InterventionStudyInterventionEffectiveness.InterventionEffectivenessRatingDescriptorId IS 'An intervention demonstrates effectiveness if the research has shown that the program caused an improvement in outcomes. Values: positive effects, potentially positive effects, mixed effects, potentially negative effects, negative effects, and no discernible effects.';

-- Extended Properties [edfi].[InterventionStudyLearningResourceMetadataURI] --
COMMENT ON TABLE edfi.InterventionStudyLearningResourceMetadataURI IS 'The URI (typical a URL) pointing to the metadata entry in a LRMI metadata repository, which describes this content item.';
COMMENT ON COLUMN edfi.InterventionStudyLearningResourceMetadataURI.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionStudyLearningResourceMetadataURI.InterventionStudyIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention study.';
COMMENT ON COLUMN edfi.InterventionStudyLearningResourceMetadataURI.LearningResourceMetadataURI IS 'The URI (typical a URL) pointing to the metadata entry in a LRMI metadata repository, which describes this content item.';

-- Extended Properties [edfi].[InterventionStudyPopulationServed] --
COMMENT ON TABLE edfi.InterventionStudyPopulationServed IS 'A subset of students that are the focus of the intervention study.';
COMMENT ON COLUMN edfi.InterventionStudyPopulationServed.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionStudyPopulationServed.InterventionStudyIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention study.';
COMMENT ON COLUMN edfi.InterventionStudyPopulationServed.PopulationServedDescriptorId IS 'A subset of students that are the focus of the intervention study.';

-- Extended Properties [edfi].[InterventionStudyStateAbbreviation] --
COMMENT ON TABLE edfi.InterventionStudyStateAbbreviation IS 'The abbreviation for the state (within the United States) or outlying area, the school system of which the participants of the study are considered to be a part.';
COMMENT ON COLUMN edfi.InterventionStudyStateAbbreviation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionStudyStateAbbreviation.InterventionStudyIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention study.';
COMMENT ON COLUMN edfi.InterventionStudyStateAbbreviation.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area, the school system of which the participants of the study are considered to be a part.';

-- Extended Properties [edfi].[InterventionStudyURI] --
COMMENT ON TABLE edfi.InterventionStudyURI IS 'The URI (typical a URL) pointing to an education content item.';
COMMENT ON COLUMN edfi.InterventionStudyURI.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionStudyURI.InterventionStudyIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention study.';
COMMENT ON COLUMN edfi.InterventionStudyURI.URI IS 'The URI (typical a URL) pointing to an education content item.';

-- Extended Properties [edfi].[InterventionURI] --
COMMENT ON TABLE edfi.InterventionURI IS 'The URI (typical a URL) pointing to an education content item.';
COMMENT ON COLUMN edfi.InterventionURI.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.InterventionURI.InterventionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention.';
COMMENT ON COLUMN edfi.InterventionURI.URI IS 'The URI (typical a URL) pointing to an education content item.';

-- Extended Properties [edfi].[LanguageDescriptor] --
COMMENT ON TABLE edfi.LanguageDescriptor IS 'This descriptor defines the language(s) that are spoken or written. It is strongly recommended that entries use only ISO 639-2 language codes: for CodeValue, use the 3 character code; for ShortDescription and Description use the full language name.';
COMMENT ON COLUMN edfi.LanguageDescriptor.LanguageDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[LanguageInstructionProgramServiceDescriptor] --
COMMENT ON TABLE edfi.LanguageInstructionProgramServiceDescriptor IS 'This descriptor defines the services provided by an education organization to populations of students associated with a language instruction program.';
COMMENT ON COLUMN edfi.LanguageInstructionProgramServiceDescriptor.LanguageInstructionProgramServiceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[LanguageUseDescriptor] --
COMMENT ON TABLE edfi.LanguageUseDescriptor IS 'The category denoting how a language is used.';
COMMENT ON COLUMN edfi.LanguageUseDescriptor.LanguageUseDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[LearningStandard] --
COMMENT ON TABLE edfi.LearningStandard IS 'A statement that describes a specific competency or academic standard.';
COMMENT ON COLUMN edfi.LearningStandard.LearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';
COMMENT ON COLUMN edfi.LearningStandard.CourseTitle IS 'The official course title with which this learning standard is associated.';
COMMENT ON COLUMN edfi.LearningStandard.Description IS 'The text of the statement. The textual content that either describes a specific competency such as "Apply the Pythagorean Theorem to determine unknown side lengths in right triangles in real-world and mathematical problems in two and three dimensions." or describes a less granular group of competencies within the taxonomy of the standards document, e.g. "Understand and apply the Pythagorean Theorem," or "Geometry".';
COMMENT ON COLUMN edfi.LearningStandard.LearningStandardCategoryDescriptorId IS 'An additional classification of the type of a specific learning standard.';
COMMENT ON COLUMN edfi.LearningStandard.LearningStandardItemCode IS 'A code designated by the promulgating body to identify the statement, e.g. 1.N.3 (usually not globally unique).';
COMMENT ON COLUMN edfi.LearningStandard.LearningStandardScopeDescriptorId IS 'Signals the scope of usage the standard. Does not necessarily relate the standard to the governing body.';
COMMENT ON COLUMN edfi.LearningStandard.Namespace IS 'The namespace of the organization or entity who governs the standard. It is recommended the namespaces observe a URI format and begin with a domain name under the governing organization or entity control.';
COMMENT ON COLUMN edfi.LearningStandard.ParentLearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';
COMMENT ON COLUMN edfi.LearningStandard.SuccessCriteria IS 'One or more statements that describes the criteria used by teachers and students to check for attainment of a learning standard. This criteria gives clear indications as to the degree to which learning is moving through the Zone or Proximal Development toward independent achievement of the learning standard.';
COMMENT ON COLUMN edfi.LearningStandard.URI IS 'An unambiguous reference to the statement using a network-resolvable URI.';

-- Extended Properties [edfi].[LearningStandardAcademicSubject] --
COMMENT ON TABLE edfi.LearningStandardAcademicSubject IS 'Subject area for the learning standard.';
COMMENT ON COLUMN edfi.LearningStandardAcademicSubject.LearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';
COMMENT ON COLUMN edfi.LearningStandardAcademicSubject.AcademicSubjectDescriptorId IS 'Subject area for the learning standard.';

-- Extended Properties [edfi].[LearningStandardCategoryDescriptor] --
COMMENT ON TABLE edfi.LearningStandardCategoryDescriptor IS 'An additional classification of the type of a specific learning standard.';
COMMENT ON COLUMN edfi.LearningStandardCategoryDescriptor.LearningStandardCategoryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[LearningStandardContentStandard] --
COMMENT ON TABLE edfi.LearningStandardContentStandard IS 'The content standard from which the learning standard was derived.';
COMMENT ON COLUMN edfi.LearningStandardContentStandard.LearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';
COMMENT ON COLUMN edfi.LearningStandardContentStandard.BeginDate IS 'The beginning of the period during which this learning standard document is intended for use.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.LearningStandardContentStandard.EndDate IS 'The end of the period during which this learning standard document is intended for use.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.LearningStandardContentStandard.MandatingEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.LearningStandardContentStandard.PublicationDate IS 'The date on which this content was first published.';
COMMENT ON COLUMN edfi.LearningStandardContentStandard.PublicationStatusDescriptorId IS 'The publication status of the document (i.e., Adopted, Draft, Published, Deprecated, Unknown).';
COMMENT ON COLUMN edfi.LearningStandardContentStandard.PublicationYear IS 'The year at which this content was first published.';
COMMENT ON COLUMN edfi.LearningStandardContentStandard.Title IS 'The name of the content standard, for example Common Core.';
COMMENT ON COLUMN edfi.LearningStandardContentStandard.URI IS 'An unambiguous reference to the standards using a network-resolvable URI.';
COMMENT ON COLUMN edfi.LearningStandardContentStandard.Version IS 'The version identifier for the content.';

-- Extended Properties [edfi].[LearningStandardContentStandardAuthor] --
COMMENT ON TABLE edfi.LearningStandardContentStandardAuthor IS 'The person or organization chiefly responsible for the intellectual content of the standard.';
COMMENT ON COLUMN edfi.LearningStandardContentStandardAuthor.LearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';
COMMENT ON COLUMN edfi.LearningStandardContentStandardAuthor.Author IS 'The person or organization chiefly responsible for the intellectual content of the standard.';

-- Extended Properties [edfi].[LearningStandardEquivalenceAssociation] --
COMMENT ON TABLE edfi.LearningStandardEquivalenceAssociation IS 'Indicates a directional association of equivalence from a source to a target learning standard.';
COMMENT ON COLUMN edfi.LearningStandardEquivalenceAssociation.Namespace IS 'The namespace of the organization that has created and owns the association.';
COMMENT ON COLUMN edfi.LearningStandardEquivalenceAssociation.SourceLearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';
COMMENT ON COLUMN edfi.LearningStandardEquivalenceAssociation.TargetLearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';
COMMENT ON COLUMN edfi.LearningStandardEquivalenceAssociation.EffectiveDate IS 'The date that the association is considered to be applicable or effective.';
COMMENT ON COLUMN edfi.LearningStandardEquivalenceAssociation.LearningStandardEquivalenceStrengthDescription IS 'Captures supplemental information on the relationship. Recommended for use only when the match is partial.';
COMMENT ON COLUMN edfi.LearningStandardEquivalenceAssociation.LearningStandardEquivalenceStrengthDescriptorId IS 'A measure that indicates the strength or quality of the equivalence relationship.';

-- Extended Properties [edfi].[LearningStandardEquivalenceStrengthDescriptor] --
COMMENT ON TABLE edfi.LearningStandardEquivalenceStrengthDescriptor IS 'A measure that indicates the strength or quality of the equivalence relationship.';
COMMENT ON COLUMN edfi.LearningStandardEquivalenceStrengthDescriptor.LearningStandardEquivalenceStrengthDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[LearningStandardGradeLevel] --
COMMENT ON TABLE edfi.LearningStandardGradeLevel IS 'The grade levels for the specific learning standard.';
COMMENT ON COLUMN edfi.LearningStandardGradeLevel.LearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';
COMMENT ON COLUMN edfi.LearningStandardGradeLevel.GradeLevelDescriptorId IS 'The grade levels for the specific learning standard.';

-- Extended Properties [edfi].[LearningStandardIdentificationCode] --
COMMENT ON TABLE edfi.LearningStandardIdentificationCode IS 'A coding scheme that is used for identification and record-keeping purposes by schools, social services, or other agencies to refer to a learning standard.';
COMMENT ON COLUMN edfi.LearningStandardIdentificationCode.LearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';
COMMENT ON COLUMN edfi.LearningStandardIdentificationCode.ContentStandardName IS 'The name of the content standard, for example Common Core.';
COMMENT ON COLUMN edfi.LearningStandardIdentificationCode.IdentificationCode IS 'A unique number or alphanumeric code assigned to a Learning Standard.';

-- Extended Properties [edfi].[LearningStandardScopeDescriptor] --
COMMENT ON TABLE edfi.LearningStandardScopeDescriptor IS 'Signals the scope of usage the standard. Does not necessarily relate the standard to the governing body.';
COMMENT ON COLUMN edfi.LearningStandardScopeDescriptor.LearningStandardScopeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[LengthOfContractDescriptor] --
COMMENT ON TABLE edfi.LengthOfContractDescriptor IS 'The length of contract.';
COMMENT ON COLUMN edfi.LengthOfContractDescriptor.LengthOfContractDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[LevelOfEducationDescriptor] --
COMMENT ON TABLE edfi.LevelOfEducationDescriptor IS 'This descriptor defines the different levels of education achievable.';
COMMENT ON COLUMN edfi.LevelOfEducationDescriptor.LevelOfEducationDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[LicenseStatusDescriptor] --
COMMENT ON TABLE edfi.LicenseStatusDescriptor IS 'This descriptor defines the license statuses.';
COMMENT ON COLUMN edfi.LicenseStatusDescriptor.LicenseStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[LicenseTypeDescriptor] --
COMMENT ON TABLE edfi.LicenseTypeDescriptor IS 'This descriptor defines the type of a license.';
COMMENT ON COLUMN edfi.LicenseTypeDescriptor.LicenseTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[LimitedEnglishProficiencyDescriptor] --
COMMENT ON TABLE edfi.LimitedEnglishProficiencyDescriptor IS 'This descriptor defines the indications that the student has been identified as limited English proficient by the Language Proficiency Assessment Committee (LPAC), or English proficient.';
COMMENT ON COLUMN edfi.LimitedEnglishProficiencyDescriptor.LimitedEnglishProficiencyDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[LocalAccount] --
COMMENT ON TABLE edfi.LocalAccount IS 'The set of account codes defined by an education organization for a fiscal year. It provides a formal record of the debits and credits relating to the specific account.';
COMMENT ON COLUMN edfi.LocalAccount.AccountIdentifier IS 'Code value for the valid combination of account dimensions by LEA under which financials are reported. ';
COMMENT ON COLUMN edfi.LocalAccount.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.LocalAccount.FiscalYear IS 'The fiscal year for the account.';
COMMENT ON COLUMN edfi.LocalAccount.AccountName IS 'A descriptive name for the account.';
COMMENT ON COLUMN edfi.LocalAccount.ChartOfAccountIdentifier IS 'SEA populated code value for the valid combination of account dimensions under which financials are reported.';
COMMENT ON COLUMN edfi.LocalAccount.ChartOfAccountEducationOrganizationId IS 'The identifier assigned to an education organization.';

-- Extended Properties [edfi].[LocalAccountReportingTag] --
COMMENT ON TABLE edfi.LocalAccountReportingTag IS 'Optional tag for accountability reporting.';
COMMENT ON COLUMN edfi.LocalAccountReportingTag.AccountIdentifier IS 'Code value for the valid combination of account dimensions by LEA under which financials are reported. ';
COMMENT ON COLUMN edfi.LocalAccountReportingTag.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.LocalAccountReportingTag.FiscalYear IS 'The fiscal year for the account.';
COMMENT ON COLUMN edfi.LocalAccountReportingTag.ReportingTagDescriptorId IS 'A descriptor used at the dimension and/or chart of account levels to demote specific state needs for reporting.';
COMMENT ON COLUMN edfi.LocalAccountReportingTag.TagValue IS 'The value associated with the reporting tag.';

-- Extended Properties [edfi].[LocalActual] --
COMMENT ON TABLE edfi.LocalActual IS 'The set of local education agency or charter management organization expense or revenue amounts.';
COMMENT ON COLUMN edfi.LocalActual.AccountIdentifier IS 'Code value for the valid combination of account dimensions by LEA under which financials are reported. ';
COMMENT ON COLUMN edfi.LocalActual.AsOfDate IS 'The date of the reported amount for the account.';
COMMENT ON COLUMN edfi.LocalActual.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.LocalActual.FiscalYear IS 'The fiscal year for the account.';
COMMENT ON COLUMN edfi.LocalActual.Amount IS 'Current balance for the account.';
COMMENT ON COLUMN edfi.LocalActual.FinancialCollectionDescriptorId IS 'The accounting period or grouping for which the amount is collected.';

-- Extended Properties [edfi].[LocalBudget] --
COMMENT ON TABLE edfi.LocalBudget IS 'The set of local education agency or charter management organization budget amounts.';
COMMENT ON COLUMN edfi.LocalBudget.AccountIdentifier IS 'Code value for the valid combination of account dimensions by LEA under which financials are reported. ';
COMMENT ON COLUMN edfi.LocalBudget.AsOfDate IS 'The date of the reported amount for the account.';
COMMENT ON COLUMN edfi.LocalBudget.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.LocalBudget.FiscalYear IS 'The fiscal year for the account.';
COMMENT ON COLUMN edfi.LocalBudget.Amount IS 'Current balance for the account.';
COMMENT ON COLUMN edfi.LocalBudget.FinancialCollectionDescriptorId IS 'The accounting period or grouping for which the amount is collected.';

-- Extended Properties [edfi].[LocalContractedStaff] --
COMMENT ON TABLE edfi.LocalContractedStaff IS 'The set of local education agency or charter management organization contracted staff amounts.';
COMMENT ON COLUMN edfi.LocalContractedStaff.AccountIdentifier IS 'Code value for the valid combination of account dimensions by LEA under which financials are reported. ';
COMMENT ON COLUMN edfi.LocalContractedStaff.AsOfDate IS 'The date of the reported amount for the account.';
COMMENT ON COLUMN edfi.LocalContractedStaff.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.LocalContractedStaff.FiscalYear IS 'The fiscal year for the account.';
COMMENT ON COLUMN edfi.LocalContractedStaff.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.LocalContractedStaff.Amount IS 'Current balance for the account.';
COMMENT ON COLUMN edfi.LocalContractedStaff.FinancialCollectionDescriptorId IS 'The accounting period or grouping for which the amount is collected.';

-- Extended Properties [edfi].[LocaleDescriptor] --
COMMENT ON TABLE edfi.LocaleDescriptor IS 'A general geographic indicator that categorizes U.S. territory (e.g., City, Suburban).';
COMMENT ON COLUMN edfi.LocaleDescriptor.LocaleDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[LocalEducationAgency] --
COMMENT ON TABLE edfi.LocalEducationAgency IS 'This entity represents an administrative unit at the local level which exists primarily to operate schools or to contract for educational services. It includes school districts, charter schools, charter management organizations, or other local administrative organizations.';
COMMENT ON COLUMN edfi.LocalEducationAgency.LocalEducationAgencyId IS 'The identifier assigned to a local education agency. It must be distinct from any other identifier assigned to educational organizations, such as a SchoolId, to prevent duplication.';
COMMENT ON COLUMN edfi.LocalEducationAgency.CharterStatusDescriptorId IS 'A school or agency providing free public elementary or secondary education to eligible students under a specific charter granted by the state legislature or other appropriate authority and designated by such authority to be a charter school.';
COMMENT ON COLUMN edfi.LocalEducationAgency.EducationServiceCenterId IS 'The identifier assigned to an education service center. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.LocalEducationAgency.FederalLocaleCodeDescriptorId IS 'The federal locale code associated with an education organization.';
COMMENT ON COLUMN edfi.LocalEducationAgency.LocalEducationAgencyCategoryDescriptorId IS 'The category of local education agency/district.';
COMMENT ON COLUMN edfi.LocalEducationAgency.ParentLocalEducationAgencyId IS 'The identifier assigned to a local education agency. It must be distinct from any other identifier assigned to educational organizations, such as a SchoolId, to prevent duplication.';
COMMENT ON COLUMN edfi.LocalEducationAgency.StateEducationAgencyId IS 'The identifier assigned to a state education agency. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';

-- Extended Properties [edfi].[LocalEducationAgencyAccountability] --
COMMENT ON TABLE edfi.LocalEducationAgencyAccountability IS 'This entity maintains information about federal reporting and accountability for local education agencies.';
COMMENT ON COLUMN edfi.LocalEducationAgencyAccountability.LocalEducationAgencyId IS 'The identifier assigned to a local education agency. It must be distinct from any other identifier assigned to educational organizations, such as a SchoolId, to prevent duplication.';
COMMENT ON COLUMN edfi.LocalEducationAgencyAccountability.SchoolYear IS 'The school year for which the accountability is reported.';
COMMENT ON COLUMN edfi.LocalEducationAgencyAccountability.GunFreeSchoolsActReportingStatusDescriptorId IS 'An indication of whether the school or Local Education Agency (LEA) submitted a Gun-Free Schools Act (GFSA) of 1994 report to the state, as defined by Title 18, Section 921.';
COMMENT ON COLUMN edfi.LocalEducationAgencyAccountability.SchoolChoiceImplementStatusDescriptorId IS 'An indication of whether the LEA was able to implement the provisions for public school choice under Title I, Part A, Section 1116 of ESEA as amended.';

-- Extended Properties [edfi].[LocalEducationAgencyCategoryDescriptor] --
COMMENT ON TABLE edfi.LocalEducationAgencyCategoryDescriptor IS 'The category of local education agency/district. For example: Independent or Charter.';
COMMENT ON COLUMN edfi.LocalEducationAgencyCategoryDescriptor.LocalEducationAgencyCategoryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[LocalEducationAgencyFederalFunds] --
COMMENT ON TABLE edfi.LocalEducationAgencyFederalFunds IS 'Contains the information about the reception and use of federal funds for reporting purposes.';
COMMENT ON COLUMN edfi.LocalEducationAgencyFederalFunds.LocalEducationAgencyId IS 'The identifier assigned to a local education agency. It must be distinct from any other identifier assigned to educational organizations, such as a SchoolId, to prevent duplication.';
COMMENT ON COLUMN edfi.LocalEducationAgencyFederalFunds.FiscalYear IS 'The fiscal year for which the federal funds are received.';
COMMENT ON COLUMN edfi.LocalEducationAgencyFederalFunds.InnovativeDollarsSpent IS 'The total Title V, Part A funds expended by LEAs.';
COMMENT ON COLUMN edfi.LocalEducationAgencyFederalFunds.InnovativeDollarsSpentStrategicPriorities IS 'The total amount of Title V, Part A funds expended by LEAs for the four strategic priorities.';
COMMENT ON COLUMN edfi.LocalEducationAgencyFederalFunds.InnovativeProgramsFundsReceived IS 'The total Title V, Part A funds received by LEAs.';
COMMENT ON COLUMN edfi.LocalEducationAgencyFederalFunds.SchoolImprovementAllocation IS 'The amount of Section 1003(a) and 1003(g) allocations to LEAs.';
COMMENT ON COLUMN edfi.LocalEducationAgencyFederalFunds.SchoolImprovementReservedFundsPercentage IS 'An indication of the percentage of the Title I, Part A allocation that the SEA reserved in accordance with Section 1003(a) of ESEA and 200.100(a) of ED''s regulations governing the reservation of funds for school improvement under Section 1003(a) of ESEA.';
COMMENT ON COLUMN edfi.LocalEducationAgencyFederalFunds.StateAssessmentAdministrationFunding IS 'The percentage of funds used to administer assessments required by Section 1111(b) or to carry out other activities described in Section 6111 and other activities related to ensuring that the state''s schools and LEAs are held accountable for results.';
COMMENT ON COLUMN edfi.LocalEducationAgencyFederalFunds.SupplementalEducationalServicesFundsSpent IS 'The dollar amount spent on supplemental educational services during the school year under Title I, Part A, Section 1116 of ESEA as amended.';
COMMENT ON COLUMN edfi.LocalEducationAgencyFederalFunds.SupplementalEducationalServicesPerPupilExpenditure IS 'The maximum dollar amount that may be spent per child for expenditures related to supplemental educational services under Title I of the ESEA.';

-- Extended Properties [edfi].[LocalEncumbrance] --
COMMENT ON TABLE edfi.LocalEncumbrance IS 'The set of local education agency or charter management organization encumbrance amounts.';
COMMENT ON COLUMN edfi.LocalEncumbrance.AccountIdentifier IS 'Code value for the valid combination of account dimensions by LEA under which financials are reported. ';
COMMENT ON COLUMN edfi.LocalEncumbrance.AsOfDate IS 'The date of the reported amount for the account.';
COMMENT ON COLUMN edfi.LocalEncumbrance.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.LocalEncumbrance.FiscalYear IS 'The fiscal year for the account.';
COMMENT ON COLUMN edfi.LocalEncumbrance.Amount IS 'Current balance for the account.';
COMMENT ON COLUMN edfi.LocalEncumbrance.FinancialCollectionDescriptorId IS 'The accounting period or grouping for which the amount is collected.';

-- Extended Properties [edfi].[LocalPayroll] --
COMMENT ON TABLE edfi.LocalPayroll IS 'The set of local education agency or charter management organization payroll amounts.';
COMMENT ON COLUMN edfi.LocalPayroll.AccountIdentifier IS 'Code value for the valid combination of account dimensions by LEA under which financials are reported. ';
COMMENT ON COLUMN edfi.LocalPayroll.AsOfDate IS 'The date of the reported amount for the account.';
COMMENT ON COLUMN edfi.LocalPayroll.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.LocalPayroll.FiscalYear IS 'The fiscal year for the account.';
COMMENT ON COLUMN edfi.LocalPayroll.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.LocalPayroll.Amount IS 'Current balance for the account.';
COMMENT ON COLUMN edfi.LocalPayroll.FinancialCollectionDescriptorId IS 'The accounting period or grouping for which the amount is collected.';

-- Extended Properties [edfi].[Location] --
COMMENT ON TABLE edfi.Location IS 'This entity represents the physical space where students gather for a particular class/section. The location may be an indoor or outdoor area designated for the purpose of meeting the educational needs of students.';
COMMENT ON COLUMN edfi.Location.ClassroomIdentificationCode IS 'A unique number or alphanumeric code assigned to a room by a school, school system, state, or other agency or entity.';
COMMENT ON COLUMN edfi.Location.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.Location.MaximumNumberOfSeats IS 'The most number of seats the class can maintain.';
COMMENT ON COLUMN edfi.Location.OptimalNumberOfSeats IS 'The number of seats that is most favorable to the class.';

-- Extended Properties [edfi].[MagnetSpecialProgramEmphasisSchoolDescriptor] --
COMMENT ON TABLE edfi.MagnetSpecialProgramEmphasisSchoolDescriptor IS 'A school that has been designed to attract students of different racial/ethnic backgrounds for the purpose of reducing, preventing or eliminating racial isolation; and/or to provide an academic or social focus on a particular theme (e.g., science/math, performing arts, gifted/talented, or foreign language).';
COMMENT ON COLUMN edfi.MagnetSpecialProgramEmphasisSchoolDescriptor.MagnetSpecialProgramEmphasisSchoolDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[MediumOfInstructionDescriptor] --
COMMENT ON TABLE edfi.MediumOfInstructionDescriptor IS 'The media through which teachers provide instruction to students and students and teachers communicate about instructional matters.';
COMMENT ON COLUMN edfi.MediumOfInstructionDescriptor.MediumOfInstructionDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[MeetingTypeDescriptor] --
COMMENT ON TABLE edfi.MeetingTypeDescriptor IS 'The purpose of a meeting held about a student graduation plan.';
COMMENT ON COLUMN edfi.MeetingTypeDescriptor.MeetingTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[MethodCreditEarnedDescriptor] --
COMMENT ON TABLE edfi.MethodCreditEarnedDescriptor IS 'The method the credits were earned, for example:  Classroom, Examination, Transfer.';
COMMENT ON COLUMN edfi.MethodCreditEarnedDescriptor.MethodCreditEarnedDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[MigrantEducationProgramServiceDescriptor] --
COMMENT ON TABLE edfi.MigrantEducationProgramServiceDescriptor IS 'This descriptor defines the services provided by an education organization to populations of students associated with a migrant education program.';
COMMENT ON COLUMN edfi.MigrantEducationProgramServiceDescriptor.MigrantEducationProgramServiceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ModelEntityDescriptor] --
COMMENT ON TABLE edfi.ModelEntityDescriptor IS 'The class of a domain entity in the Ed-Fi data model.';
COMMENT ON COLUMN edfi.ModelEntityDescriptor.ModelEntityDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[MonitoredDescriptor] --
COMMENT ON TABLE edfi.MonitoredDescriptor IS 'This descriptor defines monitorization statuses for students who are no longer receiving language instruction program services.';
COMMENT ON COLUMN edfi.MonitoredDescriptor.MonitoredDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[NeglectedOrDelinquentProgramDescriptor] --
COMMENT ON TABLE edfi.NeglectedOrDelinquentProgramDescriptor IS 'This descriptor defines the type of program under ESEA Title I, Part D, Subpart 1 (state programs) or Subpart 2 (LEA).';
COMMENT ON COLUMN edfi.NeglectedOrDelinquentProgramDescriptor.NeglectedOrDelinquentProgramDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[NeglectedOrDelinquentProgramServiceDescriptor] --
COMMENT ON TABLE edfi.NeglectedOrDelinquentProgramServiceDescriptor IS 'This descriptor defines the services provided by an education organization to populations of students associated with a neglected or delinquent program.';
COMMENT ON COLUMN edfi.NeglectedOrDelinquentProgramServiceDescriptor.NeglectedOrDelinquentProgramServiceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[NetworkPurposeDescriptor] --
COMMENT ON TABLE edfi.NetworkPurposeDescriptor IS 'The purpose(s) of the network, e.g. shared services, collective procurement, etc.';
COMMENT ON COLUMN edfi.NetworkPurposeDescriptor.NetworkPurposeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[NonMedicalImmunizationExemptionDescriptor] --
COMMENT ON TABLE edfi.NonMedicalImmunizationExemptionDescriptor IS 'The type of nonmedical exemption from vaccination claimed by the student''s parent or guardian.';
COMMENT ON COLUMN edfi.NonMedicalImmunizationExemptionDescriptor.NonMedicalImmunizationExemptionDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ObjectDimension] --
COMMENT ON TABLE edfi.ObjectDimension IS 'The NCES object accounting dimension representing an expenditure. Per the NCES definition, this classification is used to describe the service or commodity obtained as the result of a specific expenditure, such as salaries, benefits, tuition reimbursement, and so forth.';
COMMENT ON COLUMN edfi.ObjectDimension.Code IS 'The code representation of the account object dimension.';
COMMENT ON COLUMN edfi.ObjectDimension.FiscalYear IS 'The fiscal year for which the account object dimension is valid.';
COMMENT ON COLUMN edfi.ObjectDimension.CodeName IS 'A description of the account object dimension.';

-- Extended Properties [edfi].[ObjectDimensionReportingTag] --
COMMENT ON TABLE edfi.ObjectDimensionReportingTag IS 'Optional tag for accountability reporting.';
COMMENT ON COLUMN edfi.ObjectDimensionReportingTag.Code IS 'The code representation of the account object dimension.';
COMMENT ON COLUMN edfi.ObjectDimensionReportingTag.FiscalYear IS 'The fiscal year for which the account object dimension is valid.';
COMMENT ON COLUMN edfi.ObjectDimensionReportingTag.ReportingTagDescriptorId IS 'Optional tag for accountability reporting.';

-- Extended Properties [edfi].[ObjectiveAssessment] --
COMMENT ON TABLE edfi.ObjectiveAssessment IS 'This entity represents subtests that assess specific learning objectives.';
COMMENT ON COLUMN edfi.ObjectiveAssessment.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessment.IdentificationCode IS 'A unique number or alphanumeric code assigned to an objective assessment by a school, school system, a state, or other agency or entity.';
COMMENT ON COLUMN edfi.ObjectiveAssessment.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessment.AcademicSubjectDescriptorId IS 'The subject area of the objective assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessment.Description IS 'The description of the objective assessment (e.g., vocabulary, measurement, or geometry).';
COMMENT ON COLUMN edfi.ObjectiveAssessment.MaxRawScore IS 'The maximum raw score achievable across all assessment items that are correct and scored at the maximum.';
COMMENT ON COLUMN edfi.ObjectiveAssessment.Nomenclature IS 'Reflects the specific nomenclature used for this level of objective assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessment.PercentOfAssessment IS 'The percentage of the assessment that tests this objective.';

-- Extended Properties [edfi].[ObjectiveAssessmentAssessmentItem] --
COMMENT ON TABLE edfi.ObjectiveAssessmentAssessmentItem IS 'References individual test items, if appropriate.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentAssessmentItem.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentAssessmentItem.IdentificationCode IS 'A unique number or alphanumeric code assigned to an objective assessment by a school, school system, a state, or other agency or entity.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentAssessmentItem.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentAssessmentItem.AssessmentItemIdentificationCode IS 'A unique number or alphanumeric code assigned to a space, room, site, building, individual, organization, program, or institution by a school, school system, state, or other agency or entity.';

-- Extended Properties [edfi].[ObjectiveAssessmentLearningStandard] --
COMMENT ON TABLE edfi.ObjectiveAssessmentLearningStandard IS 'Learning standard tested by this objective assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentLearningStandard.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentLearningStandard.IdentificationCode IS 'A unique number or alphanumeric code assigned to an objective assessment by a school, school system, a state, or other agency or entity.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentLearningStandard.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentLearningStandard.LearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';

-- Extended Properties [edfi].[ObjectiveAssessmentParentObjectiveAssessment] --
COMMENT ON TABLE edfi.ObjectiveAssessmentParentObjectiveAssessment IS 'Provide user information to lookup and link to the parent objective assessment containing this objective assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentParentObjectiveAssessment.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentParentObjectiveAssessment.IdentificationCode IS 'A unique number or alphanumeric code assigned to an objective assessment by a school, school system, a state, or other agency or entity.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentParentObjectiveAssessment.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentParentObjectiveAssessment.ParentIdentificationCode IS 'A unique number or alphanumeric code assigned to an objective assessment by a school, school system, a state, or other agency or entity.';

-- Extended Properties [edfi].[ObjectiveAssessmentPerformanceLevel] --
COMMENT ON TABLE edfi.ObjectiveAssessmentPerformanceLevel IS 'Definition of the performance levels and the associated cut scores. Three styles are supported: 1. Specification of performance level by minimum and maximum score, 2. Specification of performance level by cut score, using only minimum score, 3. Specification of performance level without any mapping to scores';
COMMENT ON COLUMN edfi.ObjectiveAssessmentPerformanceLevel.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentPerformanceLevel.IdentificationCode IS 'A unique number or alphanumeric code assigned to an objective assessment by a school, school system, a state, or other agency or entity.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentPerformanceLevel.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentPerformanceLevel.AssessmentReportingMethodDescriptorId IS 'The method that the instructor of the class uses to report the performance and achievement of all students. It may be a qualitative method such as individualized teacher comments or a quantitative method such as a letter or numerical grade. In some cases, more than one type of reporting method may be used.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentPerformanceLevel.PerformanceLevelDescriptorId IS 'The performance level(s) defined for the assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentPerformanceLevel.MaximumScore IS 'The maximum score to make the indicated level of performance.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentPerformanceLevel.MinimumScore IS 'The minimum score required to make the indicated level of performance.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentPerformanceLevel.PerformanceLevelIndicatorName IS 'The name of the indicator being measured for a collection of performance level values.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentPerformanceLevel.ResultDatatypeTypeDescriptorId IS 'The datatype of the result. The results can be expressed as a number, percentile, range, level, etc.';

-- Extended Properties [edfi].[ObjectiveAssessmentScore] --
COMMENT ON TABLE edfi.ObjectiveAssessmentScore IS 'Definition of the scores to be expected from this objective assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentScore.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentScore.IdentificationCode IS 'A unique number or alphanumeric code assigned to an objective assessment by a school, school system, a state, or other agency or entity.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentScore.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentScore.AssessmentReportingMethodDescriptorId IS 'The method that the administrator of the assessment uses to report the performance and achievement of all students. It may be a qualitative method such as performance level descriptors or a quantitative method such as a numerical grade or cut score. More than one type of reporting method may be used.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentScore.MaximumScore IS 'The maximum score possible on the assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentScore.MinimumScore IS 'The minimum score possible on the assessment.';
COMMENT ON COLUMN edfi.ObjectiveAssessmentScore.ResultDatatypeTypeDescriptorId IS 'The datatype of the result. The results can be expressed as a number, percentile, range, level, etc.';

-- Extended Properties [edfi].[ObjectiveRatingLevelDescriptor] --
COMMENT ON TABLE edfi.ObjectiveRatingLevelDescriptor IS 'The rating levels for evaluation objectives.';
COMMENT ON COLUMN edfi.ObjectiveRatingLevelDescriptor.ObjectiveRatingLevelDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[OpenStaffPosition] --
COMMENT ON TABLE edfi.OpenStaffPosition IS 'This entity represents an open staff position that the education organization is seeking to fill.';
COMMENT ON COLUMN edfi.OpenStaffPosition.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.OpenStaffPosition.RequisitionNumber IS 'The number or identifier assigned to an open staff position, typically a requisition number assigned by Human Resources.';
COMMENT ON COLUMN edfi.OpenStaffPosition.DatePosted IS 'Date the open staff position was posted.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.OpenStaffPosition.DatePostingRemoved IS 'The date the posting was removed or filled.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.OpenStaffPosition.EmploymentStatusDescriptorId IS 'Reflects the type of employment or contract desired for the position.';
COMMENT ON COLUMN edfi.OpenStaffPosition.FullTimeEquivalency IS 'The ratio between the hours of work expected in a position and the hours of work normally expected in a full-time position in the same setting.';
COMMENT ON COLUMN edfi.OpenStaffPosition.FundingSourceDescriptorId IS 'The funding source for the open staff position.';
COMMENT ON COLUMN edfi.OpenStaffPosition.HighNeedAcademicSubject IS 'Indicator as to whether the open staff position is filling a high-need subject area designated as a teacher shortage that may be eligible for special grants, aid, or compensation.';
COMMENT ON COLUMN edfi.OpenStaffPosition.IsActive IS 'Indicator of whether the open staff position is currently active.';
COMMENT ON COLUMN edfi.OpenStaffPosition.MaxSalary IS 'The maximum salary or wage a person is paid before deductions (excluding differentials) but including annuities.';
COMMENT ON COLUMN edfi.OpenStaffPosition.MinSalary IS 'The minimum salary or wage a person is paid before deductions (excluding differentials) but including annuities.';
COMMENT ON COLUMN edfi.OpenStaffPosition.OpenStaffPositionReasonDescriptorId IS 'The reason for the open staff position.';
COMMENT ON COLUMN edfi.OpenStaffPosition.PositionControlNumber IS 'Identifier assigned to the position to be filled.';
COMMENT ON COLUMN edfi.OpenStaffPosition.PositionTitle IS 'The descriptive name of an individual''s position.';
COMMENT ON COLUMN edfi.OpenStaffPosition.PostingResultDescriptorId IS 'Indication of whether the OpenStaffPosition was filled or retired without filling.';
COMMENT ON COLUMN edfi.OpenStaffPosition.ProgramAssignmentDescriptorId IS 'The name of the program for which the open staff position will be assigned.';
COMMENT ON COLUMN edfi.OpenStaffPosition.SchoolYear IS 'The identifier for the school year for which the open staff position is seeking to fill.';
COMMENT ON COLUMN edfi.OpenStaffPosition.StaffClassificationDescriptorId IS 'The titles of employment, official status, or rank of education staff.';
COMMENT ON COLUMN edfi.OpenStaffPosition.TermDescriptorId IS 'The first term for the session during the school year for which the open staff position is seeking to fill.';
COMMENT ON COLUMN edfi.OpenStaffPosition.TotalBudgeted IS 'The fully loaded cost budgeted for this teacher, including salary.';

-- Extended Properties [edfi].[OpenStaffPositionAcademicSubject] --
COMMENT ON TABLE edfi.OpenStaffPositionAcademicSubject IS 'The teaching field required for the open staff position.';
COMMENT ON COLUMN edfi.OpenStaffPositionAcademicSubject.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.OpenStaffPositionAcademicSubject.RequisitionNumber IS 'The number or identifier assigned to an open staff position, typically a requisition number assigned by Human Resources.';
COMMENT ON COLUMN edfi.OpenStaffPositionAcademicSubject.AcademicSubjectDescriptorId IS 'The teaching field required for the open staff position.';

-- Extended Properties [edfi].[OpenStaffPositionEvent] --
COMMENT ON TABLE edfi.OpenStaffPositionEvent IS 'Represents significant milestones related to an open staff position.';
COMMENT ON COLUMN edfi.OpenStaffPositionEvent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.OpenStaffPositionEvent.EventDate IS 'The date when the open staff position event occurred.';
COMMENT ON COLUMN edfi.OpenStaffPositionEvent.OpenStaffPositionEventTypeDescriptorId IS 'Specifies the type of milestone event.';
COMMENT ON COLUMN edfi.OpenStaffPositionEvent.RequisitionNumber IS 'The number or identifier assigned to an open staff position, typically a requisition number assigned by Human Resources.';
COMMENT ON COLUMN edfi.OpenStaffPositionEvent.OpenStaffPositionEventStatusDescriptorId IS 'Reflects the status of the milestone event.';

-- Extended Properties [edfi].[OpenStaffPositionEventStatusDescriptor] --
COMMENT ON TABLE edfi.OpenStaffPositionEventStatusDescriptor IS 'The status of the open staff position milestone event.';
COMMENT ON COLUMN edfi.OpenStaffPositionEventStatusDescriptor.OpenStaffPositionEventStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[OpenStaffPositionEventTypeDescriptor] --
COMMENT ON TABLE edfi.OpenStaffPositionEventTypeDescriptor IS 'The type of open staff position milestone event.';
COMMENT ON COLUMN edfi.OpenStaffPositionEventTypeDescriptor.OpenStaffPositionEventTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[OpenStaffPositionInstructionalGradeLevel] --
COMMENT ON TABLE edfi.OpenStaffPositionInstructionalGradeLevel IS 'The set of grade levels for which the position''s assignment is responsible.';
COMMENT ON COLUMN edfi.OpenStaffPositionInstructionalGradeLevel.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.OpenStaffPositionInstructionalGradeLevel.RequisitionNumber IS 'The number or identifier assigned to an open staff position, typically a requisition number assigned by Human Resources.';
COMMENT ON COLUMN edfi.OpenStaffPositionInstructionalGradeLevel.GradeLevelDescriptorId IS 'The set of grade levels for which the position''s assignment is responsible.';

-- Extended Properties [edfi].[OpenStaffPositionReasonDescriptor] --
COMMENT ON TABLE edfi.OpenStaffPositionReasonDescriptor IS 'The primary reason for the current vacancy or opening within a position.';
COMMENT ON COLUMN edfi.OpenStaffPositionReasonDescriptor.OpenStaffPositionReasonDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[OperationalStatusDescriptor] --
COMMENT ON TABLE edfi.OperationalStatusDescriptor IS 'The current operational status of the education organization (e.g., active, inactive).';
COMMENT ON COLUMN edfi.OperationalStatusDescriptor.OperationalStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[OperationalUnitDimension] --
COMMENT ON TABLE edfi.OperationalUnitDimension IS 'The NCES operational unit accounting dimension. This dimension is used to segregate costs by school and operational unit such as physical location, department, or other method.';
COMMENT ON COLUMN edfi.OperationalUnitDimension.Code IS 'The code representation of the account operational unit dimension.';
COMMENT ON COLUMN edfi.OperationalUnitDimension.FiscalYear IS 'The fiscal year for which the account operational unit dimension is valid.';
COMMENT ON COLUMN edfi.OperationalUnitDimension.CodeName IS 'A description of the account operational unit dimension.';

-- Extended Properties [edfi].[OperationalUnitDimensionReportingTag] --
COMMENT ON TABLE edfi.OperationalUnitDimensionReportingTag IS 'Optional tag for accountability reporting.';
COMMENT ON COLUMN edfi.OperationalUnitDimensionReportingTag.Code IS 'The code representation of the account operational unit dimension.';
COMMENT ON COLUMN edfi.OperationalUnitDimensionReportingTag.FiscalYear IS 'The fiscal year for which the account operational unit dimension is valid.';
COMMENT ON COLUMN edfi.OperationalUnitDimensionReportingTag.ReportingTagDescriptorId IS 'Optional tag for accountability reporting.';

-- Extended Properties [edfi].[OrganizationDepartment] --
COMMENT ON TABLE edfi.OrganizationDepartment IS 'An organizational unit of another education organization, often devoted to a particular academic discipline, area of study, or organization function.';
COMMENT ON COLUMN edfi.OrganizationDepartment.OrganizationDepartmentId IS 'The unique identification code for the organization department. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.OrganizationDepartment.AcademicSubjectDescriptorId IS 'The intended major subject area of the department.';
COMMENT ON COLUMN edfi.OrganizationDepartment.ParentEducationOrganizationId IS 'The identifier assigned to an education organization.';

-- Extended Properties [edfi].[OtherNameTypeDescriptor] --
COMMENT ON TABLE edfi.OtherNameTypeDescriptor IS 'The types of alternate names for a person.';
COMMENT ON COLUMN edfi.OtherNameTypeDescriptor.OtherNameTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ParticipantTypeDescriptor] --
COMMENT ON TABLE edfi.ParticipantTypeDescriptor IS 'The role of a person who took part in a graduation plan meeting.';
COMMENT ON COLUMN edfi.ParticipantTypeDescriptor.ParticipantTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ParticipationDescriptor] --
COMMENT ON TABLE edfi.ParticipationDescriptor IS 'This descriptor defines participation in a yearly English language assessment.';
COMMENT ON COLUMN edfi.ParticipationDescriptor.ParticipationDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ParticipationMethodDescriptor] --
COMMENT ON TABLE edfi.ParticipationMethodDescriptor IS 'How a participant took part in a graduation plan meeting.';
COMMENT ON COLUMN edfi.ParticipationMethodDescriptor.ParticipationMethodDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ParticipationStatusDescriptor] --
COMMENT ON TABLE edfi.ParticipationStatusDescriptor IS 'The student''s program participation status.';
COMMENT ON COLUMN edfi.ParticipationStatusDescriptor.ParticipationStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[Path] --
COMMENT ON TABLE edfi.Path IS 'A scheme for achieving milestones organized by phases for students to follow and be tracked against.';
COMMENT ON COLUMN edfi.Path.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.Path.PathName IS 'The name of the path of study.';
COMMENT ON COLUMN edfi.Path.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.Path.GraduationSchoolYear IS 'The school year the student is expected to graduate.';

-- Extended Properties [edfi].[PathMilestone] --
COMMENT ON TABLE edfi.PathMilestone IS 'A significant event or achievement as part of a path of study.';
COMMENT ON COLUMN edfi.PathMilestone.PathMilestoneName IS 'The descriptive name of the path milestone.';
COMMENT ON COLUMN edfi.PathMilestone.PathMilestoneTypeDescriptorId IS 'The type of milestone defined for the student''s path of study.';
COMMENT ON COLUMN edfi.PathMilestone.PathMilestoneCode IS 'The code or identifier associated with an element associated with the path milestone.';
COMMENT ON COLUMN edfi.PathMilestone.PathMilestoneDescription IS 'Additional information describing the path milestone to be achieved.';

-- Extended Properties [edfi].[PathMilestoneStatusDescriptor] --
COMMENT ON TABLE edfi.PathMilestoneStatusDescriptor IS 'The student''s status associated with the path milestone.';
COMMENT ON COLUMN edfi.PathMilestoneStatusDescriptor.PathMilestoneStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PathMilestoneTypeDescriptor] --
COMMENT ON TABLE edfi.PathMilestoneTypeDescriptor IS 'The type of milestone defined for the student''s path.';
COMMENT ON COLUMN edfi.PathMilestoneTypeDescriptor.PathMilestoneTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PathPhase] --
COMMENT ON TABLE edfi.PathPhase IS 'A stage in the process of a student achieving milestones.';
COMMENT ON COLUMN edfi.PathPhase.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.PathPhase.PathName IS 'The name of the path of study.';
COMMENT ON COLUMN edfi.PathPhase.PathPhaseName IS 'The name of the phase associated with the path of study.';
COMMENT ON COLUMN edfi.PathPhase.PathPhaseSequence IS 'Indicates the number in order, starting with 1, that the phases are organized into.';
COMMENT ON COLUMN edfi.PathPhase.PhasePathDescription IS 'Additional information describing the path''s phase.';

-- Extended Properties [edfi].[PathPhasePathMilestone] --
COMMENT ON TABLE edfi.PathPhasePathMilestone IS 'A reference to the path milestones associated with this phase.';
COMMENT ON COLUMN edfi.PathPhasePathMilestone.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.PathPhasePathMilestone.PathName IS 'The name of the path of study.';
COMMENT ON COLUMN edfi.PathPhasePathMilestone.PathPhaseName IS 'The name of the phase associated with the path of study.';
COMMENT ON COLUMN edfi.PathPhasePathMilestone.PathMilestoneName IS 'The descriptive name of the path milestone.';
COMMENT ON COLUMN edfi.PathPhasePathMilestone.PathMilestoneTypeDescriptorId IS 'The type of milestone defined for the student''s path of study.';

-- Extended Properties [edfi].[PathPhaseStatusDescriptor] --
COMMENT ON TABLE edfi.PathPhaseStatusDescriptor IS 'The student''s status associated with entering or completing the path phase.';
COMMENT ON COLUMN edfi.PathPhaseStatusDescriptor.PathPhaseStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PerformanceBaseConversionDescriptor] --
COMMENT ON TABLE edfi.PerformanceBaseConversionDescriptor IS 'Defines standard levels of competency or performance that can be used for dashboard visualizations: advanced, proficient, basic, and below basic.';
COMMENT ON COLUMN edfi.PerformanceBaseConversionDescriptor.PerformanceBaseConversionDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PerformanceEvaluation] --
COMMENT ON TABLE edfi.PerformanceEvaluation IS 'A performance evaluation of an educator, typically regularly scheduled and uniformly applied, composed of one or more evaluations.';
COMMENT ON COLUMN edfi.PerformanceEvaluation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.PerformanceEvaluation.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluation.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluation.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.PerformanceEvaluation.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.PerformanceEvaluation.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.PerformanceEvaluation.AcademicSubjectDescriptorId IS 'The description of the content or subject area of the performance evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluation.PerformanceEvaluationDescription IS 'The long description of the performance evaluation.';

-- Extended Properties [edfi].[PerformanceEvaluationGradeLevel] --
COMMENT ON TABLE edfi.PerformanceEvaluationGradeLevel IS 'The grade levels involved with the performance evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationGradeLevel.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.PerformanceEvaluationGradeLevel.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationGradeLevel.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationGradeLevel.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.PerformanceEvaluationGradeLevel.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.PerformanceEvaluationGradeLevel.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.PerformanceEvaluationGradeLevel.GradeLevelDescriptorId IS 'The grade levels involved with the performance evaluation.';

-- Extended Properties [edfi].[PerformanceEvaluationRating] --
COMMENT ON TABLE edfi.PerformanceEvaluationRating IS 'The summary rating for a performance evaluation across all evaluation instruments for an individual educator.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.ActualDate IS 'The month, day, and year on which the performance evaluation was conducted.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.ActualDuration IS 'The actual or estimated number of minutes during which the performance evaluation was conducted.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.ActualTime IS 'An indication of the time at which the performance evaluation was conducted.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.Announced IS 'An indicator of whether the performance evaluation was announced or not.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.Comments IS 'Any comments about the performance evaluation to be captured.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.CoteachingStyleObservedDescriptorId IS 'A type of co-teaching observed as part of the performance evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.PerformanceEvaluationRatingLevelDescriptorId IS 'The rating level achieved based upon the rating or score.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRating.ScheduleDate IS 'The month, day, and year on which the performance evaluation was scheduled.';

-- Extended Properties [edfi].[PerformanceEvaluationRatingLevel] --
COMMENT ON TABLE edfi.PerformanceEvaluationRatingLevel IS 'The descriptive level(s) of ratings (cut scores) for the evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingLevel.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingLevel.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingLevel.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingLevel.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingLevel.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingLevel.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingLevel.EvaluationRatingLevelDescriptorId IS 'The title for a level of rating or evaluation band.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingLevel.MaxNumericRating IS 'The maximum numerical rating or score to achieve the evaluation rating level.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingLevel.MinNumericRating IS 'The minimum numerical rating or score to achieve the evaluation rating level.';

-- Extended Properties [edfi].[PerformanceEvaluationRatingLevelDescriptor] --
COMMENT ON TABLE edfi.PerformanceEvaluationRatingLevelDescriptor IS 'The rating levels for performance evaluations.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingLevelDescriptor.PerformanceEvaluationRatingLevelDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PerformanceEvaluationRatingResult] --
COMMENT ON TABLE edfi.PerformanceEvaluationRatingResult IS 'The numerical summary rating or score for the performance evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingResult.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingResult.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingResult.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingResult.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingResult.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingResult.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingResult.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingResult.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingResult.NumericRating IS 'The numerical summary rating or score for the evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingResult.RatingResultTitle IS 'The title of the rating result.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingResult.ResultDatatypeTypeDescriptorId IS 'The datatype of the rating result.';

-- Extended Properties [edfi].[PerformanceEvaluationRatingReviewer] --
COMMENT ON TABLE edfi.PerformanceEvaluationRatingReviewer IS 'The person(s) that conducted the performance evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewer.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewer.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewer.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewer.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewer.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewer.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewer.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewer.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewer.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewer.LastSurname IS 'The name borne in common by members of a family.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewer.ReviewerPersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewer.ReviewerSourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';

-- Extended Properties [edfi].[PerformanceEvaluationRatingReviewerReceivedTraining] --
COMMENT ON TABLE edfi.PerformanceEvaluationRatingReviewerReceivedTraining IS 'An indication that the person administering the performance evaluation has or has not received training on conducting performance measures.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewerReceivedTraining.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewerReceivedTraining.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewerReceivedTraining.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewerReceivedTraining.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewerReceivedTraining.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewerReceivedTraining.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewerReceivedTraining.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewerReceivedTraining.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewerReceivedTraining.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewerReceivedTraining.LastSurname IS 'The name borne in common by members of a family.';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewerReceivedTraining.InterRaterReliabilityScore IS 'A score indicating how much homogeneity, or consensus, there is in the ratings given by judges. Most commonly a percentage scale (1-100).';
COMMENT ON COLUMN edfi.PerformanceEvaluationRatingReviewerReceivedTraining.ReceivedTrainingDate IS 'The date on which the person administering the performance measure received training on how to conduct performance measures.';

-- Extended Properties [edfi].[PerformanceEvaluationTypeDescriptor] --
COMMENT ON TABLE edfi.PerformanceEvaluationTypeDescriptor IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.PerformanceEvaluationTypeDescriptor.PerformanceEvaluationTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PerformanceLevelDescriptor] --
COMMENT ON TABLE edfi.PerformanceLevelDescriptor IS 'This descriptor defines various levels or thresholds for performance on the assessment.';
COMMENT ON COLUMN edfi.PerformanceLevelDescriptor.PerformanceLevelDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[Person] --
COMMENT ON TABLE edfi.Person IS 'This entity represents a human being.';
COMMENT ON COLUMN edfi.Person.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.Person.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';

-- Extended Properties [edfi].[PersonalInformationVerificationDescriptor] --
COMMENT ON TABLE edfi.PersonalInformationVerificationDescriptor IS 'The evidence presented to verify one''s personal identity; for example: driver''s license, passport, birth certificate, etc.';
COMMENT ON COLUMN edfi.PersonalInformationVerificationDescriptor.PersonalInformationVerificationDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PlanChoiceTypeDescriptor] --
COMMENT ON TABLE edfi.PlanChoiceTypeDescriptor IS 'The kind of selection recorded in a graduation plan, such as a career cluster, major, or post-secondary plan.';
COMMENT ON COLUMN edfi.PlanChoiceTypeDescriptor.PlanChoiceTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PlanDesignationDescriptor] --
COMMENT ON TABLE edfi.PlanDesignationDescriptor IS 'Whether a student graduation plan is the student''s primary plan or an alternative plan.';
COMMENT ON COLUMN edfi.PlanDesignationDescriptor.PlanDesignationDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PlanGoalTypeDescriptor] --
COMMENT ON TABLE edfi.PlanGoalTypeDescriptor IS 'The category of a goal in a graduation plan.';
COMMENT ON COLUMN edfi.PlanGoalTypeDescriptor.PlanGoalTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PlatformTypeDescriptor] --
COMMENT ON TABLE edfi.PlatformTypeDescriptor IS 'The platforms with which an assessment may be delivered.';
COMMENT ON COLUMN edfi.PlatformTypeDescriptor.PlatformTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PopulationServedDescriptor] --
COMMENT ON TABLE edfi.PopulationServedDescriptor IS 'The type of students the Section is offered and tailored to.';
COMMENT ON COLUMN edfi.PopulationServedDescriptor.PopulationServedDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PostingResultDescriptor] --
COMMENT ON TABLE edfi.PostingResultDescriptor IS 'Indication of whether the position was filled or retired without filling.';
COMMENT ON COLUMN edfi.PostingResultDescriptor.PostingResultDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PostSecondaryEvent] --
COMMENT ON TABLE edfi.PostSecondaryEvent IS 'This entity captures significant post-secondary events during a student''s high school tenure (e.g., FAFSA application or college application, acceptance, and enrollment) or during a student''s enrollment at a post-secondary institution.';
COMMENT ON COLUMN edfi.PostSecondaryEvent.EventDate IS 'The date the event occurred or was recorded.';
COMMENT ON COLUMN edfi.PostSecondaryEvent.PostSecondaryEventCategoryDescriptorId IS 'The post secondary event that is logged.';
COMMENT ON COLUMN edfi.PostSecondaryEvent.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.PostSecondaryEvent.PostSecondaryInstitutionId IS 'The ID of the post secondary institution. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';

-- Extended Properties [edfi].[PostSecondaryEventCategoryDescriptor] --
COMMENT ON TABLE edfi.PostSecondaryEventCategoryDescriptor IS 'A code describing the type of post-secondary event (e.g., college application or acceptance).';
COMMENT ON COLUMN edfi.PostSecondaryEventCategoryDescriptor.PostSecondaryEventCategoryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PostSecondaryInstitution] --
COMMENT ON TABLE edfi.PostSecondaryInstitution IS 'An organization that provides educational programs for individuals who have completed or otherwise left educational programs in secondary school(s).';
COMMENT ON COLUMN edfi.PostSecondaryInstitution.PostSecondaryInstitutionId IS 'The ID of the post secondary institution. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.PostSecondaryInstitution.AdministrativeFundingControlDescriptorId IS 'A classification of whether a postsecondary institution is operated by publicly elected or appointed officials (public control) or by privately elected or appointed officials and derives its major source of funds from private sources (private control).';
COMMENT ON COLUMN edfi.PostSecondaryInstitution.FederalLocaleCodeDescriptorId IS 'The federal locale code associated with an education organization.';
COMMENT ON COLUMN edfi.PostSecondaryInstitution.PostSecondaryInstitutionLevelDescriptorId IS 'A classification of whether a post secondary institution''s highest level of offering is a program of 4-years or higher (4 year), 2-but-less-than 4-years (2 year), or less than 2-years.';

-- Extended Properties [edfi].[PostSecondaryInstitutionLevelDescriptor] --
COMMENT ON TABLE edfi.PostSecondaryInstitutionLevelDescriptor IS 'A classification of a postsecondary institution''s highest level of offering. Default values are based on the Carnegie Classifications.';
COMMENT ON COLUMN edfi.PostSecondaryInstitutionLevelDescriptor.PostSecondaryInstitutionLevelDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PostSecondaryInstitutionMediumOfInstruction] --
COMMENT ON TABLE edfi.PostSecondaryInstitutionMediumOfInstruction IS 'The categories in which an institution serves the students.';
COMMENT ON COLUMN edfi.PostSecondaryInstitutionMediumOfInstruction.PostSecondaryInstitutionId IS 'The ID of the post secondary institution. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.PostSecondaryInstitutionMediumOfInstruction.MediumOfInstructionDescriptorId IS 'The categories in which an institution serves the students.';

-- Extended Properties [edfi].[PreviousCareerDescriptor] --
COMMENT ON TABLE edfi.PreviousCareerDescriptor IS 'The previous career(s) of an individual.';
COMMENT ON COLUMN edfi.PreviousCareerDescriptor.PreviousCareerDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PrimaryLearningDeviceAccessDescriptor] --
COMMENT ON TABLE edfi.PrimaryLearningDeviceAccessDescriptor IS 'An indication of whether the primary learning device is shared or not shared with another individual.';
COMMENT ON COLUMN edfi.PrimaryLearningDeviceAccessDescriptor.PrimaryLearningDeviceAccessDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PrimaryLearningDeviceAwayFromSchoolDescriptor] --
COMMENT ON TABLE edfi.PrimaryLearningDeviceAwayFromSchoolDescriptor IS 'The type of device the student uses most often to complete learning activities away from school.';
COMMENT ON COLUMN edfi.PrimaryLearningDeviceAwayFromSchoolDescriptor.PrimaryLearningDeviceAwayFromSchoolDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PrimaryLearningDeviceProviderDescriptor] --
COMMENT ON TABLE edfi.PrimaryLearningDeviceProviderDescriptor IS 'The provider of the primary learning device.';
COMMENT ON COLUMN edfi.PrimaryLearningDeviceProviderDescriptor.PrimaryLearningDeviceProviderDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ProfessionalDevelopmentEvent] --
COMMENT ON TABLE edfi.ProfessionalDevelopmentEvent IS 'Information about a professional development event.';
COMMENT ON COLUMN edfi.ProfessionalDevelopmentEvent.Namespace IS 'Namespace for the event, typically associated with the issuing authority.';
COMMENT ON COLUMN edfi.ProfessionalDevelopmentEvent.ProfessionalDevelopmentTitle IS 'The title or name for a professional development.';
COMMENT ON COLUMN edfi.ProfessionalDevelopmentEvent.MultipleSession IS 'An indication of whether a professional development event is comprised of multiple sessions.';
COMMENT ON COLUMN edfi.ProfessionalDevelopmentEvent.ProfessionalDevelopmentOfferedByDescriptorId IS 'A code describing an organization that is offering a specific professional development.';
COMMENT ON COLUMN edfi.ProfessionalDevelopmentEvent.ProfessionalDevelopmentReason IS 'The reported reason for a teacher candidate''s professional development.';
COMMENT ON COLUMN edfi.ProfessionalDevelopmentEvent.Required IS 'An indication of whether a teacher candidate is active in a professional development.';
COMMENT ON COLUMN edfi.ProfessionalDevelopmentEvent.TotalHours IS 'The number of total hours the professional development contains.';

-- Extended Properties [edfi].[ProfessionalDevelopmentEventAttendance] --
COMMENT ON TABLE edfi.ProfessionalDevelopmentEventAttendance IS 'This event entity represents the recording of whether a staff is in attendance for professional development.';
COMMENT ON COLUMN edfi.ProfessionalDevelopmentEventAttendance.AttendanceDate IS 'Date for this attendance event.';
COMMENT ON COLUMN edfi.ProfessionalDevelopmentEventAttendance.Namespace IS 'Namespace for the event, typically associated with the issuing authority.';
COMMENT ON COLUMN edfi.ProfessionalDevelopmentEventAttendance.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.ProfessionalDevelopmentEventAttendance.ProfessionalDevelopmentTitle IS 'The title or name for a professional development.';
COMMENT ON COLUMN edfi.ProfessionalDevelopmentEventAttendance.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.ProfessionalDevelopmentEventAttendance.AttendanceEventCategoryDescriptorId IS 'A code describing the attendance event.';
COMMENT ON COLUMN edfi.ProfessionalDevelopmentEventAttendance.AttendanceEventReason IS 'The reported reason for a teacher candidate''s absence.';

-- Extended Properties [edfi].[ProfessionalDevelopmentOfferedByDescriptor] --
COMMENT ON TABLE edfi.ProfessionalDevelopmentOfferedByDescriptor IS 'The descriptor holds the organization that a professional development is offered by.';
COMMENT ON COLUMN edfi.ProfessionalDevelopmentOfferedByDescriptor.ProfessionalDevelopmentOfferedByDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ProficiencyDescriptor] --
COMMENT ON TABLE edfi.ProficiencyDescriptor IS 'This descriptor defines proficiency levels for a yearly English language assessment.';
COMMENT ON COLUMN edfi.ProficiencyDescriptor.ProficiencyDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[Program] --
COMMENT ON TABLE edfi.Program IS 'This entity represents any program designed to work in conjunction with, or as a supplement to, the main academic program. Programs may provide instruction, training, services, or benefits through federal, state, or local agencies. Programs may also include organized extracurricular activities for students.';
COMMENT ON COLUMN edfi.Program.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.Program.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.Program.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.Program.ProgramId IS 'A unique number or alphanumeric code assigned to a program by a school, school system, a state, or other agency or entity.';

-- Extended Properties [edfi].[ProgramAssignmentDescriptor] --
COMMENT ON TABLE edfi.ProgramAssignmentDescriptor IS 'This descriptor defines the name of the education program for which a teacher is assigned to a school.';
COMMENT ON COLUMN edfi.ProgramAssignmentDescriptor.ProgramAssignmentDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ProgramCharacteristic] --
COMMENT ON TABLE edfi.ProgramCharacteristic IS 'Reflects important characteristics of the program, such as categories or particular indications.';
COMMENT ON COLUMN edfi.ProgramCharacteristic.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ProgramCharacteristic.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.ProgramCharacteristic.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.ProgramCharacteristic.ProgramCharacteristicDescriptorId IS 'Reflects important characteristics of the program, such as categories or particular indications.';

-- Extended Properties [edfi].[ProgramCharacteristicDescriptor] --
COMMENT ON TABLE edfi.ProgramCharacteristicDescriptor IS 'This descriptor defines important characteristics of the Program, such as categories or particular indications.';
COMMENT ON COLUMN edfi.ProgramCharacteristicDescriptor.ProgramCharacteristicDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ProgramDimension] --
COMMENT ON TABLE edfi.ProgramDimension IS 'The NCES program accounting dimension. A program is defined by the NCES as a plan of activities and procedures designed to accomplish a predetermined objective or set of objectives. These are often categorized into broad program areas such as regular education, special education, vocational education, other PK-12 instructional, nonpublic school, adult and continuing education, community and junior college education, community services, and co-curricular or extracurricular activities.';
COMMENT ON COLUMN edfi.ProgramDimension.Code IS 'The code representation of the account program dimension.';
COMMENT ON COLUMN edfi.ProgramDimension.FiscalYear IS 'The fiscal year for which the account program dimension is valid.';
COMMENT ON COLUMN edfi.ProgramDimension.CodeName IS 'A description of the account program dimension.';

-- Extended Properties [edfi].[ProgramDimensionReportingTag] --
COMMENT ON TABLE edfi.ProgramDimensionReportingTag IS 'Optional tag for accountability reporting.';
COMMENT ON COLUMN edfi.ProgramDimensionReportingTag.Code IS 'The code representation of the account program dimension.';
COMMENT ON COLUMN edfi.ProgramDimensionReportingTag.FiscalYear IS 'The fiscal year for which the account program dimension is valid.';
COMMENT ON COLUMN edfi.ProgramDimensionReportingTag.ReportingTagDescriptorId IS 'Optional tag for accountability reporting.';

-- Extended Properties [edfi].[ProgramEvaluation] --
COMMENT ON TABLE edfi.ProgramEvaluation IS 'An evaluation instrument applied to evaluate a student in the context of a program. Student evaluations are typically applied by a staff member based upon a rubric.';
COMMENT ON COLUMN edfi.ProgramEvaluation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ProgramEvaluation.ProgramEvaluationPeriodDescriptorId IS 'The name of the period for the program evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluation.ProgramEvaluationTitle IS 'An assigned unique identifier for the student program evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluation.ProgramEvaluationTypeDescriptorId IS 'The type of program evaluation conducted.';
COMMENT ON COLUMN edfi.ProgramEvaluation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.ProgramEvaluation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.ProgramEvaluation.EvaluationMaxNumericRating IS 'The maximum summary numerical rating or score for the program evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluation.EvaluationMinNumericRating IS 'The minimum summary numerical rating or score for the program evaluation. If omitted, assumed to be 0.0';
COMMENT ON COLUMN edfi.ProgramEvaluation.ProgramEvaluationDescription IS 'The long description of the program evaluation.';

-- Extended Properties [edfi].[ProgramEvaluationElement] --
COMMENT ON TABLE edfi.ProgramEvaluationElement IS 'The lowest level elements or criterion of a students''s performance that is being evaluated, typically by a rubric.';
COMMENT ON COLUMN edfi.ProgramEvaluationElement.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ProgramEvaluationElement.ProgramEvaluationElementTitle IS 'The name or title of the program evaluation element.';
COMMENT ON COLUMN edfi.ProgramEvaluationElement.ProgramEvaluationPeriodDescriptorId IS 'The name of the period for the program evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluationElement.ProgramEvaluationTitle IS 'An assigned unique identifier for the student program evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluationElement.ProgramEvaluationTypeDescriptorId IS 'The type of program evaluation conducted.';
COMMENT ON COLUMN edfi.ProgramEvaluationElement.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.ProgramEvaluationElement.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.ProgramEvaluationElement.ElementMaxNumericRating IS 'The maximum summary numerical rating or score for the program evaluation element.';
COMMENT ON COLUMN edfi.ProgramEvaluationElement.ElementMinNumericRating IS 'The minimum summary numerical rating or score for the program evaluation element. If omitted, assumed to be 0.0.';
COMMENT ON COLUMN edfi.ProgramEvaluationElement.ElementSortOrder IS 'The sort order of this program evaluation element.';
COMMENT ON COLUMN edfi.ProgramEvaluationElement.ProgramEvaluationElementDescription IS 'The long description of the program evaluation element.';
COMMENT ON COLUMN edfi.ProgramEvaluationElement.ProgramEvaluationObjectiveTitle IS 'The name or title of the program evaluation objective.';

-- Extended Properties [edfi].[ProgramEvaluationElementProgramEvaluationLevel] --
COMMENT ON TABLE edfi.ProgramEvaluationElementProgramEvaluationLevel IS 'The descriptive level(s) of ratings (cut scores) for the program evaluation element.';
COMMENT ON COLUMN edfi.ProgramEvaluationElementProgramEvaluationLevel.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ProgramEvaluationElementProgramEvaluationLevel.ProgramEvaluationElementTitle IS 'The name or title of the program evaluation element.';
COMMENT ON COLUMN edfi.ProgramEvaluationElementProgramEvaluationLevel.ProgramEvaluationPeriodDescriptorId IS 'The name of the period for the program evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluationElementProgramEvaluationLevel.ProgramEvaluationTitle IS 'An assigned unique identifier for the student program evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluationElementProgramEvaluationLevel.ProgramEvaluationTypeDescriptorId IS 'The type of program evaluation conducted.';
COMMENT ON COLUMN edfi.ProgramEvaluationElementProgramEvaluationLevel.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.ProgramEvaluationElementProgramEvaluationLevel.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.ProgramEvaluationElementProgramEvaluationLevel.RatingLevelDescriptorId IS 'The title for a level of rating or evaluation band (e.g., Excellent, Acceptable, Needs Improvement, Unacceptable).';
COMMENT ON COLUMN edfi.ProgramEvaluationElementProgramEvaluationLevel.MaxNumericRating IS 'The maximum numerical rating or score to achieve the evaluation rating level.';
COMMENT ON COLUMN edfi.ProgramEvaluationElementProgramEvaluationLevel.MinNumericRating IS 'The minimum numerical rating or score to achieve the evaluation rating level.';

-- Extended Properties [edfi].[ProgramEvaluationLevel] --
COMMENT ON TABLE edfi.ProgramEvaluationLevel IS 'The descriptive level(s) of ratings (cut scores) for the program evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluationLevel.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ProgramEvaluationLevel.ProgramEvaluationPeriodDescriptorId IS 'The name of the period for the program evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluationLevel.ProgramEvaluationTitle IS 'An assigned unique identifier for the student program evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluationLevel.ProgramEvaluationTypeDescriptorId IS 'The type of program evaluation conducted.';
COMMENT ON COLUMN edfi.ProgramEvaluationLevel.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.ProgramEvaluationLevel.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.ProgramEvaluationLevel.RatingLevelDescriptorId IS 'The title for a level of rating or evaluation band (e.g., Excellent, Acceptable, Needs Improvement, Unacceptable).';
COMMENT ON COLUMN edfi.ProgramEvaluationLevel.MaxNumericRating IS 'The maximum numerical rating or score to achieve the evaluation rating level.';
COMMENT ON COLUMN edfi.ProgramEvaluationLevel.MinNumericRating IS 'The minimum numerical rating or score to achieve the evaluation rating level.';

-- Extended Properties [edfi].[ProgramEvaluationObjective] --
COMMENT ON TABLE edfi.ProgramEvaluationObjective IS 'A subcomponent of a ProgramEvaluation, a specific student objective or domain of performance that is being evaluated.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjective.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjective.ProgramEvaluationObjectiveTitle IS 'The name or title of the program evaluation objective.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjective.ProgramEvaluationPeriodDescriptorId IS 'The name of the period for the program evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjective.ProgramEvaluationTitle IS 'An assigned unique identifier for the student program evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjective.ProgramEvaluationTypeDescriptorId IS 'The type of program evaluation conducted.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjective.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjective.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjective.ObjectiveMaxNumericRating IS 'The maximum summary numerical rating or score for the program evaluation objective.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjective.ObjectiveMinNumericRating IS 'The minimum summary numerical rating or score for the program evaluation objective. If omitted, assumed to be 0.0';
COMMENT ON COLUMN edfi.ProgramEvaluationObjective.ObjectiveSortOrder IS 'The sort order of this program evaluation objective.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjective.ProgramEvaluationObjectiveDescription IS 'The long description of the program evaluation objective.';

-- Extended Properties [edfi].[ProgramEvaluationObjectiveProgramEvaluationLevel] --
COMMENT ON TABLE edfi.ProgramEvaluationObjectiveProgramEvaluationLevel IS 'The descriptive level(s) of ratings (cut scores) for the program evaluation objective.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjectiveProgramEvaluationLevel.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjectiveProgramEvaluationLevel.ProgramEvaluationObjectiveTitle IS 'The name or title of the program evaluation objective.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjectiveProgramEvaluationLevel.ProgramEvaluationPeriodDescriptorId IS 'The name of the period for the program evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjectiveProgramEvaluationLevel.ProgramEvaluationTitle IS 'An assigned unique identifier for the student program evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjectiveProgramEvaluationLevel.ProgramEvaluationTypeDescriptorId IS 'The type of program evaluation conducted.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjectiveProgramEvaluationLevel.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjectiveProgramEvaluationLevel.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjectiveProgramEvaluationLevel.RatingLevelDescriptorId IS 'The title for a level of rating or evaluation band (e.g., Excellent, Acceptable, Needs Improvement, Unacceptable).';
COMMENT ON COLUMN edfi.ProgramEvaluationObjectiveProgramEvaluationLevel.MaxNumericRating IS 'The maximum numerical rating or score to achieve the evaluation rating level.';
COMMENT ON COLUMN edfi.ProgramEvaluationObjectiveProgramEvaluationLevel.MinNumericRating IS 'The minimum numerical rating or score to achieve the evaluation rating level.';

-- Extended Properties [edfi].[ProgramEvaluationPeriodDescriptor] --
COMMENT ON TABLE edfi.ProgramEvaluationPeriodDescriptor IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluationPeriodDescriptor.ProgramEvaluationPeriodDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ProgramEvaluationTypeDescriptor] --
COMMENT ON TABLE edfi.ProgramEvaluationTypeDescriptor IS 'The type of the evaluation.';
COMMENT ON COLUMN edfi.ProgramEvaluationTypeDescriptor.ProgramEvaluationTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ProgramLearningStandard] --
COMMENT ON TABLE edfi.ProgramLearningStandard IS 'Learning standard followed by this program.';
COMMENT ON COLUMN edfi.ProgramLearningStandard.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ProgramLearningStandard.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.ProgramLearningStandard.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.ProgramLearningStandard.LearningStandardId IS 'The identifier for the specific learning standard (e.g., 111.15.3.1.A).';

-- Extended Properties [edfi].[ProgramSponsor] --
COMMENT ON TABLE edfi.ProgramSponsor IS 'Ultimate and intermediate providers of funds for a particular educational or service program or activity, or for an individual''s participation in the program or activity (e.g., Federal, State, ESC, District, School, Private Organization).';
COMMENT ON COLUMN edfi.ProgramSponsor.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ProgramSponsor.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.ProgramSponsor.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.ProgramSponsor.ProgramSponsorDescriptorId IS 'Ultimate and intermediate providers of funds for a particular educational or service program or activity, or for an individual''s participation in the program or activity (e.g., Federal, State, ESC, District, School, Private Organization).';

-- Extended Properties [edfi].[ProgramSponsorDescriptor] --
COMMENT ON TABLE edfi.ProgramSponsorDescriptor IS 'Ultimate and intermediate providers of funds for a particular educational or service program or activity or for an individual''s participation in the program or activity (e.g., Federal, State, ESC, District, School, Private Org).';
COMMENT ON COLUMN edfi.ProgramSponsorDescriptor.ProgramSponsorDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ProgramTypeDescriptor] --
COMMENT ON TABLE edfi.ProgramTypeDescriptor IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.ProgramTypeDescriptor.ProgramTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ProgressDescriptor] --
COMMENT ON TABLE edfi.ProgressDescriptor IS 'This descriptor defines yearly progress or growth from last year''s assessment.';
COMMENT ON COLUMN edfi.ProgressDescriptor.ProgressDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ProgressLevelDescriptor] --
COMMENT ON TABLE edfi.ProgressLevelDescriptor IS 'This descriptor defines progress measured from pre- to post-test.';
COMMENT ON COLUMN edfi.ProgressLevelDescriptor.ProgressLevelDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ProjectDimension] --
COMMENT ON TABLE edfi.ProjectDimension IS 'The NCES project accounting dimension. The project dimension reporting code permits school districts to accumulate expenditures to meet a variety of specialized reporting requirements at the local, state, and federal levels.';
COMMENT ON COLUMN edfi.ProjectDimension.Code IS 'The code representation of the account project dimension.';
COMMENT ON COLUMN edfi.ProjectDimension.FiscalYear IS 'The fiscal year for which the account project dimension is valid.';
COMMENT ON COLUMN edfi.ProjectDimension.CodeName IS 'A description of the account project dimension.';

-- Extended Properties [edfi].[ProjectDimensionReportingTag] --
COMMENT ON TABLE edfi.ProjectDimensionReportingTag IS 'Optional tag for accountability reporting.';
COMMENT ON COLUMN edfi.ProjectDimensionReportingTag.Code IS 'The code representation of the account project dimension.';
COMMENT ON COLUMN edfi.ProjectDimensionReportingTag.FiscalYear IS 'The fiscal year for which the account project dimension is valid.';
COMMENT ON COLUMN edfi.ProjectDimensionReportingTag.ReportingTagDescriptorId IS 'Optional tag for accountability reporting.';

-- Extended Properties [edfi].[ProviderCategoryDescriptor] --
COMMENT ON TABLE edfi.ProviderCategoryDescriptor IS 'This descriptor holds the category of the provider.';
COMMENT ON COLUMN edfi.ProviderCategoryDescriptor.ProviderCategoryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ProviderProfitabilityDescriptor] --
COMMENT ON TABLE edfi.ProviderProfitabilityDescriptor IS 'This descriptor indicates the profitability status of the provider.';
COMMENT ON COLUMN edfi.ProviderProfitabilityDescriptor.ProviderProfitabilityDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ProviderStatusDescriptor] --
COMMENT ON TABLE edfi.ProviderStatusDescriptor IS 'This descriptor defines the status of the provider.';
COMMENT ON COLUMN edfi.ProviderStatusDescriptor.ProviderStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[PublicationStatusDescriptor] --
COMMENT ON TABLE edfi.PublicationStatusDescriptor IS 'The publication status of the document (i.e., Adopted, Draft, Published, Deprecated, Unknown).';
COMMENT ON COLUMN edfi.PublicationStatusDescriptor.PublicationStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[QuantitativeMeasure] --
COMMENT ON TABLE edfi.QuantitativeMeasure IS 'A quantitative measure of the educator performance associated with an evaluation element.';
COMMENT ON COLUMN edfi.QuantitativeMeasure.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.QuantitativeMeasure.EvaluationElementTitle IS 'The name or title of the evaluation element.';
COMMENT ON COLUMN edfi.QuantitativeMeasure.EvaluationObjectiveTitle IS 'The name or title of the evaluation objective.';
COMMENT ON COLUMN edfi.QuantitativeMeasure.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.QuantitativeMeasure.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.QuantitativeMeasure.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.QuantitativeMeasure.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.QuantitativeMeasure.QuantitativeMeasureIdentifier IS 'An assigned unique identifier for the quantitative measure.';
COMMENT ON COLUMN edfi.QuantitativeMeasure.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.QuantitativeMeasure.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.QuantitativeMeasure.QuantitativeMeasureDatatypeDescriptorId IS 'The datatype of the result. The results can be expressed as a number, percentile, range, level, etc.';
COMMENT ON COLUMN edfi.QuantitativeMeasure.QuantitativeMeasureTypeDescriptorId IS 'The type of the quantitative measure.';

-- Extended Properties [edfi].[QuantitativeMeasureDatatypeDescriptor] --
COMMENT ON TABLE edfi.QuantitativeMeasureDatatypeDescriptor IS 'The datatype of the result. The results can be expressed as a number, percentile, range, level, etc.';
COMMENT ON COLUMN edfi.QuantitativeMeasureDatatypeDescriptor.QuantitativeMeasureDatatypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[QuantitativeMeasureScore] --
COMMENT ON TABLE edfi.QuantitativeMeasureScore IS 'The score or value for a quantitative measure achieved by an individual educator.';
COMMENT ON COLUMN edfi.QuantitativeMeasureScore.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.QuantitativeMeasureScore.EvaluationDate IS 'The date for the person''s evaluation.';
COMMENT ON COLUMN edfi.QuantitativeMeasureScore.EvaluationElementTitle IS 'The name or title of the evaluation element.';
COMMENT ON COLUMN edfi.QuantitativeMeasureScore.EvaluationObjectiveTitle IS 'The name or title of the evaluation objective.';
COMMENT ON COLUMN edfi.QuantitativeMeasureScore.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.QuantitativeMeasureScore.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.QuantitativeMeasureScore.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.QuantitativeMeasureScore.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.QuantitativeMeasureScore.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.QuantitativeMeasureScore.QuantitativeMeasureIdentifier IS 'An assigned unique identifier for the quantitative measure.';
COMMENT ON COLUMN edfi.QuantitativeMeasureScore.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.QuantitativeMeasureScore.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.QuantitativeMeasureScore.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.QuantitativeMeasureScore.ScoreValue IS 'The score value for the quantitive measure.';
COMMENT ON COLUMN edfi.QuantitativeMeasureScore.StandardError IS 'The standard error for the quantitative measure.';

-- Extended Properties [edfi].[QuantitativeMeasureTypeDescriptor] --
COMMENT ON TABLE edfi.QuantitativeMeasureTypeDescriptor IS 'The type of the quantitative measure.';
COMMENT ON COLUMN edfi.QuantitativeMeasureTypeDescriptor.QuantitativeMeasureTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[QuestionFormDescriptor] --
COMMENT ON TABLE edfi.QuestionFormDescriptor IS 'The form or type of question.';
COMMENT ON COLUMN edfi.QuestionFormDescriptor.QuestionFormDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[RaceDescriptor] --
COMMENT ON TABLE edfi.RaceDescriptor IS 'The enumeration items defining the racial categories which most clearly reflects the individual''s recognition of his or her community or with which the individual most identifies.';
COMMENT ON COLUMN edfi.RaceDescriptor.RaceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[RatingLevelDescriptor] --
COMMENT ON TABLE edfi.RatingLevelDescriptor IS 'The descriptive level(s) of ratings (cut scores) for evaluation.';
COMMENT ON COLUMN edfi.RatingLevelDescriptor.RatingLevelDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ReasonExitedDescriptor] --
COMMENT ON TABLE edfi.ReasonExitedDescriptor IS 'This descriptor defines the reason a student exited a program.';
COMMENT ON COLUMN edfi.ReasonExitedDescriptor.ReasonExitedDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ReasonNotTestedDescriptor] --
COMMENT ON TABLE edfi.ReasonNotTestedDescriptor IS 'The primary reason student is not tested.';
COMMENT ON COLUMN edfi.ReasonNotTestedDescriptor.ReasonNotTestedDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[RecognitionTypeDescriptor] --
COMMENT ON TABLE edfi.RecognitionTypeDescriptor IS 'The nature of recognition given to the student for accomplishments in a co-curricular, or extra-curricular activity.';
COMMENT ON COLUMN edfi.RecognitionTypeDescriptor.RecognitionTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[RecruitmentEvent] --
COMMENT ON TABLE edfi.RecruitmentEvent IS 'Events associated with the recruitment process.';
COMMENT ON COLUMN edfi.RecruitmentEvent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.RecruitmentEvent.EventDate IS 'The date of the event.';
COMMENT ON COLUMN edfi.RecruitmentEvent.EventTitle IS 'The title of the event.';
COMMENT ON COLUMN edfi.RecruitmentEvent.EventDescription IS 'The long description of the event.';
COMMENT ON COLUMN edfi.RecruitmentEvent.EventLocation IS 'The location of the event.';
COMMENT ON COLUMN edfi.RecruitmentEvent.RecruitmentEventTypeDescriptorId IS 'The type of event.';

-- Extended Properties [edfi].[RecruitmentEventAttendance] --
COMMENT ON TABLE edfi.RecruitmentEventAttendance IS 'A prospect for employment or acceptance that has not yet made a formal application but has attended a recruitment event, such as a job fair or university recruiting visit.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.EventDate IS 'The date of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.EventTitle IS 'The title of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.RecruitmentEventAttendeeIdentifier IS 'The identifier for the attendee to a recruitment event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.Applied IS 'Indicator of whether the prospect applied for a position.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.ElectronicMailAddress IS 'The numbers, letters, and symbols used to identify an electronic mail (e-mail) user within the network to which the individual or organization belongs.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.GenderIdentity IS 'The gender the person identifies themselves as.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.GenerationCodeSuffix IS 'An appendage, if any, used to denote an individual''s generation in his family (e.g., Jr., Sr., III).';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.HispanicLatinoEthnicity IS 'An indication that the individual traces his or her origin or descent to Mexico, Puerto Rico, Cuba, Central, and South America, and other Spanish cultures, regardless of race. The term, "Spanish origin," can be used in addition to "Hispanic or Latino".';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.LastSurname IS 'The name borne in common by members of a family.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.MaidenName IS 'The individual''s maiden name.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.Met IS 'Indicator whether the person was met by a representative of the education organization.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.MiddleName IS 'A secondary name given to an individual at birth, baptism, or during another naming ceremony.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.Notes IS 'Additional notes about the prospect.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.PersonalTitlePrefix IS 'A prefix used to denote the title, degree, position, or seniority of the individual.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.PreferredFirstName IS 'The first name the individual prefers, if different from their legal first name';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.PreferredLastSurname IS 'The last name the individual prefers, if different from their legal last name';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.PreScreeningRating IS 'The rating initially assigned to the prospect prior to an official screening.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.RecruitmentEventAttendeeTypeDescriptorId IS 'Reflects the type of prospect, such as EPP Applicant, Hire, or Mentor Teacher.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.Referral IS 'Indicator of whether the prospect was a referral.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.ReferredBy IS 'The person making the referral.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.SexDescriptorId IS 'A person''s birth sex.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.SocialMediaNetworkName IS 'The social media network name associated with the social media user name.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendance.SocialMediaUserName IS 'The user name of the person on social media.';

-- Extended Properties [edfi].[RecruitmentEventAttendanceCurrentPosition] --
COMMENT ON TABLE edfi.RecruitmentEventAttendanceCurrentPosition IS 'The current position of the prospect.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceCurrentPosition.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceCurrentPosition.EventDate IS 'The date of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceCurrentPosition.EventTitle IS 'The title of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceCurrentPosition.RecruitmentEventAttendeeIdentifier IS 'The identifier for the attendee to a recruitment event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceCurrentPosition.AcademicSubjectDescriptorId IS 'The academic subject of the staff person''s assignment to a school.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceCurrentPosition.Location IS 'The location, typically city and state, for the institution.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceCurrentPosition.NameOfInstitution IS 'The formal name of the education organization.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceCurrentPosition.PositionTitle IS 'The descriptive name of an individual''s position.';

-- Extended Properties [edfi].[RecruitmentEventAttendanceCurrentPositionGradeLevel] --
COMMENT ON TABLE edfi.RecruitmentEventAttendanceCurrentPositionGradeLevel IS 'The set of grade levels for which the individual''s assignment is responsible.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceCurrentPositionGradeLevel.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceCurrentPositionGradeLevel.EventDate IS 'The date of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceCurrentPositionGradeLevel.EventTitle IS 'The title of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceCurrentPositionGradeLevel.RecruitmentEventAttendeeIdentifier IS 'The identifier for the attendee to a recruitment event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceCurrentPositionGradeLevel.GradeLevelDescriptorId IS 'The set of grade levels for which the individual''s assignment is responsible.';

-- Extended Properties [edfi].[RecruitmentEventAttendanceDisability] --
COMMENT ON TABLE edfi.RecruitmentEventAttendanceDisability IS 'The disability condition(s) that best describes an individual''s impairment.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceDisability.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceDisability.EventDate IS 'The date of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceDisability.EventTitle IS 'The title of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceDisability.RecruitmentEventAttendeeIdentifier IS 'The identifier for the attendee to a recruitment event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceDisability.DisabilityDescriptorId IS 'A disability category that describes a individual''s impairment.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceDisability.DisabilityDeterminationSourceTypeDescriptorId IS 'The source that provided the disability determination.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceDisability.DisabilityDiagnosis IS 'A description of the disability diagnosis.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceDisability.OrderOfDisability IS 'The order by severity of individual''s disabilities: 1- Primary, 2 -  Secondary, 3 - Tertiary, etc.';

-- Extended Properties [edfi].[RecruitmentEventAttendanceDisabilityDesignation] --
COMMENT ON TABLE edfi.RecruitmentEventAttendanceDisabilityDesignation IS 'Whether the disability is IDEA, Section 504, or other disability designation.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceDisabilityDesignation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceDisabilityDesignation.EventDate IS 'The date of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceDisabilityDesignation.EventTitle IS 'The title of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceDisabilityDesignation.RecruitmentEventAttendeeIdentifier IS 'The identifier for the attendee to a recruitment event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceDisabilityDesignation.DisabilityDescriptorId IS 'A disability category that describes a individual''s impairment.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceDisabilityDesignation.DisabilityDesignationDescriptorId IS 'Whether the disability is IDEA, Section 504, or other disability designation.';

-- Extended Properties [edfi].[RecruitmentEventAttendancePersonalIdentificationDocument] --
COMMENT ON TABLE edfi.RecruitmentEventAttendancePersonalIdentificationDocument IS 'The documents presented as evident to verify one''s personal identity; for example: drivers license, passport, birth certificate, etc.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendancePersonalIdentificationDocument.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendancePersonalIdentificationDocument.EventDate IS 'The date of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendancePersonalIdentificationDocument.EventTitle IS 'The title of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendancePersonalIdentificationDocument.RecruitmentEventAttendeeIdentifier IS 'The identifier for the attendee to a recruitment event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendancePersonalIdentificationDocument.IdentificationDocumentUseDescriptorId IS 'The primary function of the document used for establishing identity.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendancePersonalIdentificationDocument.PersonalInformationVerificationDescriptorId IS 'The category of the document relative to its purpose.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendancePersonalIdentificationDocument.DocumentExpirationDate IS 'The day when the document  expires, if null then never expires.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendancePersonalIdentificationDocument.DocumentTitle IS 'The title of the document given by the issuer.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendancePersonalIdentificationDocument.IssuerCountryDescriptorId IS 'Country of origin of the document. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendancePersonalIdentificationDocument.IssuerDocumentIdentificationCode IS 'The unique identifier on the issuer''s identification system.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendancePersonalIdentificationDocument.IssuerName IS 'Name of the entity or institution that issued the document.';

-- Extended Properties [edfi].[RecruitmentEventAttendanceRace] --
COMMENT ON TABLE edfi.RecruitmentEventAttendanceRace IS 'The general racial category which most clearly reflects the individual''s recognition of his or her community or with which the individual most identifies. The way this data element is listed, it must allow for multiple entries so that each individual can specify all appropriate races.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceRace.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceRace.EventDate IS 'The date of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceRace.EventTitle IS 'The title of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceRace.RecruitmentEventAttendeeIdentifier IS 'The identifier for the attendee to a recruitment event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceRace.RaceDescriptorId IS 'The general racial category which most clearly reflects the individual''s recognition of his or her community or with which the individual most identifies. The way this data element is listed, it must allow for multiple entries so that each individual can specify all appropriate races.';

-- Extended Properties [edfi].[RecruitmentEventAttendanceRecruitmentEventAttendeeQualif_82dbb7] --
COMMENT ON TABLE edfi.RecruitmentEventAttendanceRecruitmentEventAttendeeQualif_82dbb7 IS 'The qualifications of a prospective educator.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceRecruitmentEventAttendeeQualif_82dbb7.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceRecruitmentEventAttendeeQualif_82dbb7.EventDate IS 'The date of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceRecruitmentEventAttendeeQualif_82dbb7.EventTitle IS 'The title of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceRecruitmentEventAttendeeQualif_82dbb7.RecruitmentEventAttendeeIdentifier IS 'The identifier for the attendee to a recruitment event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceRecruitmentEventAttendeeQualif_82dbb7.CapacityToServe IS 'An indication of whether or not a prospect mentor teacher has capacity to serve.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceRecruitmentEventAttendeeQualif_82dbb7.Eligible IS 'An indication of whether the prospect is eligible for the position.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceRecruitmentEventAttendeeQualif_82dbb7.YearsOfServiceCurrentPlacement IS 'The total number of years of service at the current school.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceRecruitmentEventAttendeeQualif_82dbb7.YearsOfServiceTotal IS 'The total number of years of service as a teacher.';

-- Extended Properties [edfi].[RecruitmentEventAttendanceTelephone] --
COMMENT ON TABLE edfi.RecruitmentEventAttendanceTelephone IS 'The 10-digit telephone number, including the area code, for the person.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceTelephone.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceTelephone.EventDate IS 'The date of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceTelephone.EventTitle IS 'The title of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceTelephone.RecruitmentEventAttendeeIdentifier IS 'The identifier for the attendee to a recruitment event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceTelephone.TelephoneNumber IS 'The telephone number including the area code, and extension, if applicable.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceTelephone.TelephoneNumberTypeDescriptorId IS 'The type of communication number listed for an individual or organization.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceTelephone.DoNotPublishIndicator IS 'An indication that the telephone number should not be published.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceTelephone.OrderOfPriority IS 'The order of priority assigned to telephone numbers to define which number to attempt first, second, etc.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceTelephone.TextMessageCapabilityIndicator IS 'An indication that the telephone number is technically capable of sending and receiving Short Message Service (SMS) text messages.';

-- Extended Properties [edfi].[RecruitmentEventAttendanceTouchpoint] --
COMMENT ON TABLE edfi.RecruitmentEventAttendanceTouchpoint IS 'Content associated with different touchpoints with the prospect.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceTouchpoint.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceTouchpoint.EventDate IS 'The date of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceTouchpoint.EventTitle IS 'The title of the event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceTouchpoint.RecruitmentEventAttendeeIdentifier IS 'The identifier for the attendee to a recruitment event.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceTouchpoint.TouchpointContent IS 'The content associated with or an artifact from the touchpoint.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendanceTouchpoint.TouchpointDate IS 'The date of the touchpoint.';

-- Extended Properties [edfi].[RecruitmentEventAttendeeTypeDescriptor] --
COMMENT ON TABLE edfi.RecruitmentEventAttendeeTypeDescriptor IS 'Reflects the type of prospect.';
COMMENT ON COLUMN edfi.RecruitmentEventAttendeeTypeDescriptor.RecruitmentEventAttendeeTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[RecruitmentEventTypeDescriptor] --
COMMENT ON TABLE edfi.RecruitmentEventTypeDescriptor IS 'The type of event.';
COMMENT ON COLUMN edfi.RecruitmentEventTypeDescriptor.RecruitmentEventTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[RelationDescriptor] --
COMMENT ON TABLE edfi.RelationDescriptor IS 'The nature of an individual''s relationship to a student.';
COMMENT ON COLUMN edfi.RelationDescriptor.RelationDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[RepeatIdentifierDescriptor] --
COMMENT ON TABLE edfi.RepeatIdentifierDescriptor IS 'An indication as to whether a student has previously taken a given course.';
COMMENT ON COLUMN edfi.RepeatIdentifierDescriptor.RepeatIdentifierDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ReportCard] --
COMMENT ON TABLE edfi.ReportCard IS 'This educational entity represents the collection of student grades for courses taken during a grading period.';
COMMENT ON COLUMN edfi.ReportCard.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ReportCard.GradingPeriodDescriptorId IS 'The state''s name of the period for which grades are reported.';
COMMENT ON COLUMN edfi.ReportCard.GradingPeriodName IS 'The school''s descriptive name of the grading period.';
COMMENT ON COLUMN edfi.ReportCard.GradingPeriodSchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.ReportCard.GradingPeriodSchoolYear IS 'The identifier for the grading period school year.';
COMMENT ON COLUMN edfi.ReportCard.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.ReportCard.NumberOfDaysAbsent IS 'The number of days an individual is absent when school is in session during a given reporting period.';
COMMENT ON COLUMN edfi.ReportCard.NumberOfDaysInAttendance IS 'The number of days an individual is present when school is in session during a given reporting period.';
COMMENT ON COLUMN edfi.ReportCard.NumberOfDaysTardy IS 'The number of days an individual is tardy during a given reporting period.';

-- Extended Properties [edfi].[ReportCardGrade] --
COMMENT ON TABLE edfi.ReportCardGrade IS 'Grades for the classes attended by the student for this grading period.';
COMMENT ON COLUMN edfi.ReportCardGrade.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ReportCardGrade.GradingPeriodDescriptorId IS 'The state''s name of the period for which grades are reported.';
COMMENT ON COLUMN edfi.ReportCardGrade.GradingPeriodName IS 'The school''s descriptive name of the grading period.';
COMMENT ON COLUMN edfi.ReportCardGrade.GradingPeriodSchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.ReportCardGrade.GradingPeriodSchoolYear IS 'The identifier for the grading period school year.';
COMMENT ON COLUMN edfi.ReportCardGrade.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.ReportCardGrade.BeginDate IS 'Month, day, and year of the student''s entry or assignment to the section.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.ReportCardGrade.GradeTypeDescriptorId IS 'The type of grade reported (e.g., exam, final, grading period).';
COMMENT ON COLUMN edfi.ReportCardGrade.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.ReportCardGrade.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.ReportCardGrade.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.ReportCardGrade.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.ReportCardGrade.SessionName IS 'The identifier for the calendar for the academic session.';

-- Extended Properties [edfi].[ReportCardGradePointAverage] --
COMMENT ON TABLE edfi.ReportCardGradePointAverage IS 'A measure of average performance for courses taken by an individual.';
COMMENT ON COLUMN edfi.ReportCardGradePointAverage.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ReportCardGradePointAverage.GradingPeriodDescriptorId IS 'The state''s name of the period for which grades are reported.';
COMMENT ON COLUMN edfi.ReportCardGradePointAverage.GradingPeriodName IS 'The school''s descriptive name of the grading period.';
COMMENT ON COLUMN edfi.ReportCardGradePointAverage.GradingPeriodSchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.ReportCardGradePointAverage.GradingPeriodSchoolYear IS 'The identifier for the grading period school year.';
COMMENT ON COLUMN edfi.ReportCardGradePointAverage.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.ReportCardGradePointAverage.GradePointAverageTypeDescriptorId IS 'The system used for calculating the grade point average for an individual.';
COMMENT ON COLUMN edfi.ReportCardGradePointAverage.GradePointAverageValue IS 'The value of the grade points earned divided by the number of credits attempted.';
COMMENT ON COLUMN edfi.ReportCardGradePointAverage.IsCumulative IS 'Indicator of whether or not the Grade Point Average value is cumulative.';
COMMENT ON COLUMN edfi.ReportCardGradePointAverage.MaxGradePointAverageValue IS 'The maximum value for the grade point average.';

-- Extended Properties [edfi].[ReportCardStudentCompetencyObjective] --
COMMENT ON TABLE edfi.ReportCardStudentCompetencyObjective IS 'The student competency evaluations associated for this grading period.';
COMMENT ON COLUMN edfi.ReportCardStudentCompetencyObjective.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ReportCardStudentCompetencyObjective.GradingPeriodDescriptorId IS 'The state''s name of the period for which grades are reported.';
COMMENT ON COLUMN edfi.ReportCardStudentCompetencyObjective.GradingPeriodName IS 'The school''s descriptive name of the grading period.';
COMMENT ON COLUMN edfi.ReportCardStudentCompetencyObjective.GradingPeriodSchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.ReportCardStudentCompetencyObjective.GradingPeriodSchoolYear IS 'The identifier for the grading period school year.';
COMMENT ON COLUMN edfi.ReportCardStudentCompetencyObjective.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.ReportCardStudentCompetencyObjective.ObjectiveEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.ReportCardStudentCompetencyObjective.Objective IS 'The designated title of the competency objective.';
COMMENT ON COLUMN edfi.ReportCardStudentCompetencyObjective.ObjectiveGradeLevelDescriptorId IS 'The grade level for which the competency objective is targeted.';

-- Extended Properties [edfi].[ReporterDescriptionDescriptor] --
COMMENT ON TABLE edfi.ReporterDescriptionDescriptor IS 'This descriptor defines the type of individual who reported an incident.';
COMMENT ON COLUMN edfi.ReporterDescriptionDescriptor.ReporterDescriptionDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ReportingTagDescriptor] --
COMMENT ON TABLE edfi.ReportingTagDescriptor IS 'A descriptor used at the dimension and/or chart of account levels to demote specific state needs for reporting.';
COMMENT ON COLUMN edfi.ReportingTagDescriptor.ReportingTagDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ResidencyStatusDescriptor] --
COMMENT ON TABLE edfi.ResidencyStatusDescriptor IS 'This descriptor defines indications of the location of a person''s legal residence relative to (within or outside of) the boundaries of the public school attended and its administrative unit.';
COMMENT ON COLUMN edfi.ResidencyStatusDescriptor.ResidencyStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ResponseIndicatorDescriptor] --
COMMENT ON TABLE edfi.ResponseIndicatorDescriptor IS 'Indicator of the response.';
COMMENT ON COLUMN edfi.ResponseIndicatorDescriptor.ResponseIndicatorDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ResponsibilityDescriptor] --
COMMENT ON TABLE edfi.ResponsibilityDescriptor IS 'This descriptor defines types of responsibility an education organization may have for a student (e.g., accountability, attendance, funding).';
COMMENT ON COLUMN edfi.ResponsibilityDescriptor.ResponsibilityDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[RestraintEvent] --
COMMENT ON TABLE edfi.RestraintEvent IS 'This event entity represents the instances where a special education student was physically or mechanically restrained due to imminent serious physical harm to themselves or others, imminent serious property destruction or a combination of both imminent serious physical harm to themselves or others and imminent serious property destruction.';
COMMENT ON COLUMN edfi.RestraintEvent.RestraintEventIdentifier IS 'A unique number or alphanumeric code assigned to a restraint event by a school, school system, state, or other agency or entity.';
COMMENT ON COLUMN edfi.RestraintEvent.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.RestraintEvent.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.RestraintEvent.EducationalEnvironmentDescriptorId IS 'The setting where the RestraintEvent was exercised.';
COMMENT ON COLUMN edfi.RestraintEvent.EventDate IS 'Month, day, and year of the restraint event.';
COMMENT ON COLUMN edfi.RestraintEvent.IncidentIdentifier IS 'A locally assigned unique identifier (within the school or school district) to identify each specific DisciplineIncident or occurrence. The same identifier should be used to document the entire discipline incident even if it included multiple offenses and multiple offenders.';

-- Extended Properties [edfi].[RestraintEventProgram] --
COMMENT ON TABLE edfi.RestraintEventProgram IS 'The special education program associated with the restraint event.';
COMMENT ON COLUMN edfi.RestraintEventProgram.RestraintEventIdentifier IS 'A unique number or alphanumeric code assigned to a restraint event by a school, school system, state, or other agency or entity.';
COMMENT ON COLUMN edfi.RestraintEventProgram.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.RestraintEventProgram.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.RestraintEventProgram.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.RestraintEventProgram.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.RestraintEventProgram.ProgramTypeDescriptorId IS 'The type of program.';

-- Extended Properties [edfi].[RestraintEventReason] --
COMMENT ON TABLE edfi.RestraintEventReason IS 'A categorization of the circumstances or reason for the RestraintEvent.';
COMMENT ON COLUMN edfi.RestraintEventReason.RestraintEventIdentifier IS 'A unique number or alphanumeric code assigned to a restraint event by a school, school system, state, or other agency or entity.';
COMMENT ON COLUMN edfi.RestraintEventReason.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.RestraintEventReason.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.RestraintEventReason.RestraintEventReasonDescriptorId IS 'A categorization of the circumstances or reason for the RestraintEvent.';

-- Extended Properties [edfi].[RestraintEventReasonDescriptor] --
COMMENT ON TABLE edfi.RestraintEventReasonDescriptor IS 'The items of categorization of the circumstances or reason for the restraint.';
COMMENT ON COLUMN edfi.RestraintEventReasonDescriptor.RestraintEventReasonDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ResultDatatypeTypeDescriptor] --
COMMENT ON TABLE edfi.ResultDatatypeTypeDescriptor IS 'The results can be expressed as a number, percentile, range, level, etc.';
COMMENT ON COLUMN edfi.ResultDatatypeTypeDescriptor.ResultDatatypeTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[RetestIndicatorDescriptor] --
COMMENT ON TABLE edfi.RetestIndicatorDescriptor IS 'Indicator if the test was retaken.';
COMMENT ON COLUMN edfi.RetestIndicatorDescriptor.RetestIndicatorDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[RubricDimension] --
COMMENT ON TABLE edfi.RubricDimension IS 'The cells of a rubric, consisting of a qualitative decription, definition, or exemplar with the associated rubric rating and rating level.';
COMMENT ON COLUMN edfi.RubricDimension.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.RubricDimension.EvaluationElementTitle IS 'The name or title of the evaluation element.';
COMMENT ON COLUMN edfi.RubricDimension.EvaluationObjectiveTitle IS 'The name or title of the evaluation objective.';
COMMENT ON COLUMN edfi.RubricDimension.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.RubricDimension.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.RubricDimension.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.RubricDimension.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.RubricDimension.RubricRating IS 'The rating achieved for the rubric dimension.';
COMMENT ON COLUMN edfi.RubricDimension.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.RubricDimension.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.RubricDimension.CriterionDescription IS 'The criterion description for the rubric dimension.';
COMMENT ON COLUMN edfi.RubricDimension.DimensionOrder IS 'The order for the rubric dimension.';
COMMENT ON COLUMN edfi.RubricDimension.RubricRatingLevelDescriptorId IS 'The rating level achieved for the rubric dimension.';

-- Extended Properties [edfi].[RubricRatingLevelDescriptor] --
COMMENT ON TABLE edfi.RubricRatingLevelDescriptor IS 'The rating levels for rubric dimensions.';
COMMENT ON COLUMN edfi.RubricRatingLevelDescriptor.RubricRatingLevelDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SalaryTypeDescriptor] --
COMMENT ON TABLE edfi.SalaryTypeDescriptor IS 'The type of salary that a staff member is receiving.';
COMMENT ON COLUMN edfi.SalaryTypeDescriptor.SalaryTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[School] --
COMMENT ON TABLE edfi.School IS 'This entity represents an educational organization that includes staff, students and candidates who participate in classes and educational activity groups, inclusive of school in a post secondary institution.';
COMMENT ON COLUMN edfi.School.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.School.AccreditationStatusDescriptorId IS 'The accreditation status for an education preparation provider.';
COMMENT ON COLUMN edfi.School.AdministrativeFundingControlDescriptorId IS 'The type of education institution as classified by its funding source, for example public or private.';
COMMENT ON COLUMN edfi.School.CharterApprovalAgencyTypeDescriptorId IS 'The type of agency that approved the establishment or continuation of a charter school.';
COMMENT ON COLUMN edfi.School.CharterApprovalSchoolYear IS 'The school year in which a charter school was initially approved.';
COMMENT ON COLUMN edfi.School.CharterStatusDescriptorId IS 'A school or agency providing free public elementary or secondary education to eligible students under a specific charter granted by the state legislature or other appropriate authority and designated by such authority to be a charter school.';
COMMENT ON COLUMN edfi.School.FederalLocaleCodeDescriptorId IS 'The federal locale code associated with an education organization.';
COMMENT ON COLUMN edfi.School.ImprovingSchool IS 'An indication of whether a school is identified as an improving school.';
COMMENT ON COLUMN edfi.School.InternetAccessDescriptorId IS 'The type of Internet access available.';
COMMENT ON COLUMN edfi.School.LocalEducationAgencyId IS 'The identifier assigned to a local education agency. It must be distinct from any other identifier assigned to educational organizations, such as a SchoolId, to prevent duplication.';
COMMENT ON COLUMN edfi.School.MagnetSpecialProgramEmphasisSchoolDescriptorId IS 'A school that has been designed: 1) to attract students of different racial/ethnic backgrounds for the purpose of reducing, preventing, or eliminating racial isolation; and/or 2) to provide an academic or social focus on a particular theme (e.g., science/math, performing arts, gifted/talented, or foreign language).';
COMMENT ON COLUMN edfi.School.PostSecondaryInstitutionId IS 'The ID of the post secondary institution. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.School.SchoolTypeDescriptorId IS 'The type of education institution as classified by its primary focus.';
COMMENT ON COLUMN edfi.School.TitleIPartASchoolDesignationDescriptorId IS 'Denotes the Title I Part A designation for the school.';

-- Extended Properties [edfi].[SchoolCategory] --
COMMENT ON TABLE edfi.SchoolCategory IS 'The one or more categories of school.';
COMMENT ON COLUMN edfi.SchoolCategory.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.SchoolCategory.SchoolCategoryDescriptorId IS 'The one or more categories of school.';

-- Extended Properties [edfi].[SchoolCategoryDescriptor] --
COMMENT ON TABLE edfi.SchoolCategoryDescriptor IS 'The category of school. For example: High School, Middle School, Elementary School.';
COMMENT ON COLUMN edfi.SchoolCategoryDescriptor.SchoolCategoryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SchoolChoiceBasisDescriptor] --
COMMENT ON TABLE edfi.SchoolChoiceBasisDescriptor IS 'The legal basis for the school choice enrollment according to local, state or federal policy or regulation. (The descriptor provides the list of available bases specific to the state).';
COMMENT ON COLUMN edfi.SchoolChoiceBasisDescriptor.SchoolChoiceBasisDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SchoolChoiceImplementStatusDescriptor] --
COMMENT ON TABLE edfi.SchoolChoiceImplementStatusDescriptor IS 'An indication of whether the LEA was able to implement the provisions for public school choice under Title I, Part A, Section 1116 of ESEA, as amended.';
COMMENT ON COLUMN edfi.SchoolChoiceImplementStatusDescriptor.SchoolChoiceImplementStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SchoolFoodServiceProgramServiceDescriptor] --
COMMENT ON TABLE edfi.SchoolFoodServiceProgramServiceDescriptor IS 'This descriptor defines the services provided by an education organization to populations of students associated with a school food service program.';
COMMENT ON COLUMN edfi.SchoolFoodServiceProgramServiceDescriptor.SchoolFoodServiceProgramServiceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SchoolGradeLevel] --
COMMENT ON TABLE edfi.SchoolGradeLevel IS 'The grade levels served at the school.';
COMMENT ON COLUMN edfi.SchoolGradeLevel.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.SchoolGradeLevel.GradeLevelDescriptorId IS 'The grade levels served at the school.';

-- Extended Properties [edfi].[SchoolTypeDescriptor] --
COMMENT ON TABLE edfi.SchoolTypeDescriptor IS 'The type of education institution as classified by its primary focus such as Alternative, Career and Technical Education, Regular, or Special Education schools.';
COMMENT ON COLUMN edfi.SchoolTypeDescriptor.SchoolTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SchoolYearType] --
COMMENT ON TABLE edfi.SchoolYearType IS 'Identifier for a school year.';
COMMENT ON COLUMN edfi.SchoolYearType.SchoolYear IS 'Key for School Year';
COMMENT ON COLUMN edfi.SchoolYearType.SchoolYearDescription IS 'The description for the SchoolYear type.';
COMMENT ON COLUMN edfi.SchoolYearType.CurrentSchoolYear IS 'The code for the current school year.';

-- Extended Properties [edfi].[Section] --
COMMENT ON TABLE edfi.Section IS 'This entity represents a setting in which organized instruction of course content is provided, in-person or otherwise, to one or more students for a given period of time. A course offering may be offered to more than one section.';
COMMENT ON COLUMN edfi.Section.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.Section.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.Section.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.Section.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.Section.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.Section.AvailableCreditConversion IS 'Conversion factor that when multiplied by the number of credits is equivalent to Carnegie units.';
COMMENT ON COLUMN edfi.Section.AvailableCredits IS 'The value of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.Section.AvailableCreditTypeDescriptorId IS 'The type of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.Section.EducationalEnvironmentDescriptorId IS 'The setting in which a student receives education and related services.';
COMMENT ON COLUMN edfi.Section.InstructionLanguageDescriptorId IS 'The primary language of instruction. If omitted, English is assumed.';
COMMENT ON COLUMN edfi.Section.LocationClassroomIdentificationCode IS 'A unique number or alphanumeric code assigned to a room by a school, school system, state, or other agency or entity.';
COMMENT ON COLUMN edfi.Section.LocationSchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.Section.MediumOfInstructionDescriptorId IS 'The media through which teachers provide instruction to students and students and teachers communicate about instructional matters.';
COMMENT ON COLUMN edfi.Section.OfficialAttendancePeriod IS 'Indicator of whether this section is used for official daily attendance. Alternatively, official daily attendance may be tied to a class period.';
COMMENT ON COLUMN edfi.Section.PopulationServedDescriptorId IS 'The type of students the section is offered and tailored to.';
COMMENT ON COLUMN edfi.Section.SectionName IS 'A locally-defined name for the section, generally created to make the section more recognizable in informal contexts and generally distinct from the section identifier.';
COMMENT ON COLUMN edfi.Section.SectionTypeDescriptorId IS 'Specifies whether the section is for attendance only, credit only, or both.';
COMMENT ON COLUMN edfi.Section.SequenceOfCourse IS 'When a section is part of a sequence of parts for a course, the number of the sequence. If the course has only one part, the value of this section attribute should be 1.';

-- Extended Properties [edfi].[Section504DisabilityDescriptor] --
COMMENT ON TABLE edfi.Section504DisabilityDescriptor IS 'This descriptor defines the reason(s) why student qualifies for Section 504 consideration.';
COMMENT ON COLUMN edfi.Section504DisabilityDescriptor.Section504DisabilityDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SectionAttendanceTakenEvent] --
COMMENT ON TABLE edfi.SectionAttendanceTakenEvent IS 'Captures attendance taken event for given section.';
COMMENT ON COLUMN edfi.SectionAttendanceTakenEvent.CalendarCode IS 'The identifier for the calendar.';
COMMENT ON COLUMN edfi.SectionAttendanceTakenEvent.Date IS 'The month, day, and year of the calendar event.';
COMMENT ON COLUMN edfi.SectionAttendanceTakenEvent.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.SectionAttendanceTakenEvent.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.SectionAttendanceTakenEvent.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.SectionAttendanceTakenEvent.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.SectionAttendanceTakenEvent.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.SectionAttendanceTakenEvent.EventDate IS 'The date the section attendance taken event was submitted, which could be a different date than the instructional day.';
COMMENT ON COLUMN edfi.SectionAttendanceTakenEvent.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';

-- Extended Properties [edfi].[SectionCharacteristic] --
COMMENT ON TABLE edfi.SectionCharacteristic IS 'Reflects important characteristics of the section, such as whether or not attendance is taken and the section is graded.';
COMMENT ON COLUMN edfi.SectionCharacteristic.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.SectionCharacteristic.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.SectionCharacteristic.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.SectionCharacteristic.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.SectionCharacteristic.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.SectionCharacteristic.SectionCharacteristicDescriptorId IS 'Reflects important characteristics of the section, such as whether or not attendance is taken and the section is graded.';

-- Extended Properties [edfi].[SectionCharacteristicDescriptor] --
COMMENT ON TABLE edfi.SectionCharacteristicDescriptor IS 'This descriptor defines characteristics of a Section, such as whether attendance is taken and the Section is graded.';
COMMENT ON COLUMN edfi.SectionCharacteristicDescriptor.SectionCharacteristicDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SectionClassPeriod] --
COMMENT ON TABLE edfi.SectionClassPeriod IS 'The class period during which the section meets.';
COMMENT ON COLUMN edfi.SectionClassPeriod.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.SectionClassPeriod.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.SectionClassPeriod.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.SectionClassPeriod.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.SectionClassPeriod.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.SectionClassPeriod.ClassPeriodName IS 'An indication of the portion of a typical daily session in which students receive instruction in a specified subject (e.g., morning, sixth period, block period, or AB schedules).';

-- Extended Properties [edfi].[SectionCourseLevelCharacteristic] --
COMMENT ON TABLE edfi.SectionCourseLevelCharacteristic IS 'The type of specific program or designation with which the section is associated. This collection should only be populated if it differs from the course level characteristics identified at the course offering level.';
COMMENT ON COLUMN edfi.SectionCourseLevelCharacteristic.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.SectionCourseLevelCharacteristic.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.SectionCourseLevelCharacteristic.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.SectionCourseLevelCharacteristic.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.SectionCourseLevelCharacteristic.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.SectionCourseLevelCharacteristic.CourseLevelCharacteristicDescriptorId IS 'The type of specific program or designation with which the section is associated. This collection should only be populated if it differs from the course level characteristics identified at the course offering level.';

-- Extended Properties [edfi].[SectionOfferedGradeLevel] --
COMMENT ON TABLE edfi.SectionOfferedGradeLevel IS 'The grade levels in which the section is offered. This collection should only be populated if it differs from the Offered Grade Levels identified at the course offering level.';
COMMENT ON COLUMN edfi.SectionOfferedGradeLevel.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.SectionOfferedGradeLevel.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.SectionOfferedGradeLevel.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.SectionOfferedGradeLevel.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.SectionOfferedGradeLevel.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.SectionOfferedGradeLevel.GradeLevelDescriptorId IS 'The grade levels in which the section is offered. This collection should only be populated if it differs from the Offered Grade Levels identified at the course offering level.';

-- Extended Properties [edfi].[SectionProgram] --
COMMENT ON TABLE edfi.SectionProgram IS 'Optional reference to program to which the section is associated.';
COMMENT ON COLUMN edfi.SectionProgram.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.SectionProgram.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.SectionProgram.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.SectionProgram.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.SectionProgram.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.SectionProgram.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.SectionProgram.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.SectionProgram.ProgramTypeDescriptorId IS 'The type of program.';

-- Extended Properties [edfi].[SectionTypeDescriptor] --
COMMENT ON TABLE edfi.SectionTypeDescriptor IS 'Specifies whether the section is for attendance only, credit only, or both.';
COMMENT ON COLUMN edfi.SectionTypeDescriptor.SectionTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SeparationDescriptor] --
COMMENT ON TABLE edfi.SeparationDescriptor IS 'Type of employment separation; for example:  Voluntary separation, Involuntary separation, Mutual agreement. Other, etc.';
COMMENT ON COLUMN edfi.SeparationDescriptor.SeparationDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SeparationReasonDescriptor] --
COMMENT ON TABLE edfi.SeparationReasonDescriptor IS 'This descriptor defines the reasons for terminating the employment.';
COMMENT ON COLUMN edfi.SeparationReasonDescriptor.SeparationReasonDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ServiceDeliveryDescriptor] --
COMMENT ON TABLE edfi.ServiceDeliveryDescriptor IS 'The type of service provided to a student.';
COMMENT ON COLUMN edfi.ServiceDeliveryDescriptor.ServiceDeliveryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ServiceDescriptor] --
COMMENT ON TABLE edfi.ServiceDescriptor IS 'This descriptor defines the services provided by an education organization to populations of students associated with a program.';
COMMENT ON COLUMN edfi.ServiceDescriptor.ServiceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ServiceLocationTypeDescriptor] --
COMMENT ON TABLE edfi.ServiceLocationTypeDescriptor IS 'The location type where the prescribed service is to be provided. Examples include: Home, Hospital, School.';
COMMENT ON COLUMN edfi.ServiceLocationTypeDescriptor.ServiceLocationTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ServicePrescriptionDescriptor] --
COMMENT ON TABLE edfi.ServicePrescriptionDescriptor IS 'The type of service prescribed.';
COMMENT ON COLUMN edfi.ServicePrescriptionDescriptor.ServicePrescriptionDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[ServiceProviderTypeDescriptor] --
COMMENT ON TABLE edfi.ServiceProviderTypeDescriptor IS 'Indicates service provider type, including specialist, internal staff, external staff, etc.';
COMMENT ON COLUMN edfi.ServiceProviderTypeDescriptor.ServiceProviderTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[Session] --
COMMENT ON TABLE edfi.Session IS 'A specific designated unit of time during which instruction is provided, grades are reported and academic credits are awarded to students (whenever applicable). Sessions serve as organized segments of the academic year and can be interrupted by vacations or other events.';
COMMENT ON COLUMN edfi.Session.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.Session.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.Session.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.Session.BeginDate IS 'Month, day, and year of the first day of the session.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.Session.EndDate IS 'Month, day and year of the last day of the session.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.Session.TermDescriptorId IS 'A descriptor value to indicate the term that the session is associated with.';
COMMENT ON COLUMN edfi.Session.TotalInstructionalDays IS 'The total number of instructional days in the school calendar.';

-- Extended Properties [edfi].[SessionAcademicWeek] --
COMMENT ON TABLE edfi.SessionAcademicWeek IS 'The academic weeks associated with the school year.';
COMMENT ON COLUMN edfi.SessionAcademicWeek.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.SessionAcademicWeek.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.SessionAcademicWeek.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.SessionAcademicWeek.WeekIdentifier IS 'The school label for the week.';

-- Extended Properties [edfi].[SessionGradingPeriod] --
COMMENT ON TABLE edfi.SessionGradingPeriod IS 'Grading periods associated with the session.';
COMMENT ON COLUMN edfi.SessionGradingPeriod.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.SessionGradingPeriod.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.SessionGradingPeriod.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.SessionGradingPeriod.GradingPeriodDescriptorId IS 'The state''s name of the period for which grades are reported.';
COMMENT ON COLUMN edfi.SessionGradingPeriod.GradingPeriodName IS 'The school''s descriptive name of the grading period.';

-- Extended Properties [edfi].[SexDescriptor] --
COMMENT ON TABLE edfi.SexDescriptor IS 'A person''s birth sex.';
COMMENT ON COLUMN edfi.SexDescriptor.SexDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SourceDimension] --
COMMENT ON TABLE edfi.SourceDimension IS 'The NCES source dimension. This dimension is used to segregate costs by school and operational unit such as physical location, department, or other method.';
COMMENT ON COLUMN edfi.SourceDimension.Code IS 'The code representation of the account source dimension.';
COMMENT ON COLUMN edfi.SourceDimension.FiscalYear IS 'The fiscal year for which the account source dimension is valid.';
COMMENT ON COLUMN edfi.SourceDimension.CodeName IS 'A description of the account source dimension.';

-- Extended Properties [edfi].[SourceDimensionReportingTag] --
COMMENT ON TABLE edfi.SourceDimensionReportingTag IS 'Optional tag for accountability reporting.';
COMMENT ON COLUMN edfi.SourceDimensionReportingTag.Code IS 'The code representation of the account source dimension.';
COMMENT ON COLUMN edfi.SourceDimensionReportingTag.FiscalYear IS 'The fiscal year for which the account source dimension is valid.';
COMMENT ON COLUMN edfi.SourceDimensionReportingTag.ReportingTagDescriptorId IS 'Optional tag for accountability reporting.';

-- Extended Properties [edfi].[SourceSystemDescriptor] --
COMMENT ON TABLE edfi.SourceSystemDescriptor IS 'This descriptor defines the originating record source system.';
COMMENT ON COLUMN edfi.SourceSystemDescriptor.SourceSystemDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SpecialEducationExitReasonDescriptor] --
COMMENT ON TABLE edfi.SpecialEducationExitReasonDescriptor IS 'The reason why a person stops receiving special education services.';
COMMENT ON COLUMN edfi.SpecialEducationExitReasonDescriptor.SpecialEducationExitReasonDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SpecialEducationProgramServiceDescriptor] --
COMMENT ON TABLE edfi.SpecialEducationProgramServiceDescriptor IS 'This descriptor defines the services provided by an education organization to populations of students associated with a special education program.';
COMMENT ON COLUMN edfi.SpecialEducationProgramServiceDescriptor.SpecialEducationProgramServiceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SpecialEducationSettingDescriptor] --
COMMENT ON TABLE edfi.SpecialEducationSettingDescriptor IS 'This descriptor defines the major instructional setting (more than 50 percent of a student''s special education program).';
COMMENT ON COLUMN edfi.SpecialEducationSettingDescriptor.SpecialEducationSettingDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[Staff] --
COMMENT ON TABLE edfi.Staff IS 'This entity represents an individual who performs specified activities for any public or private education institution or agency that provides instructional and/or support services to students or staff at the early childhood level through high school completion.';
COMMENT ON COLUMN edfi.Staff.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.Staff.BirthDate IS 'The month, day, and year on which an individual was born.';
COMMENT ON COLUMN edfi.Staff.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.Staff.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.Staff.GenerationCodeSuffix IS 'An appendage, if any, used to denote an individual''s generation in his family (e.g., Jr., Sr., III).';
COMMENT ON COLUMN edfi.Staff.HighestCompletedLevelOfEducationDescriptorId IS 'The extent of formal instruction an individual has received (e.g., the highest grade in school completed or its equivalent or the highest degree received).';
COMMENT ON COLUMN edfi.Staff.HighlyQualifiedTeacher IS 'An indication of whether a teacher is classified as highly qualified for his/her assignment according to state definition. This attribute indicates the teacher is highly qualified for ALL Sections being taught.';
COMMENT ON COLUMN edfi.Staff.LastSurname IS 'The name borne in common by members of a family.';
COMMENT ON COLUMN edfi.Staff.LoginId IS 'The login ID for the user; used for security access control interface.';
COMMENT ON COLUMN edfi.Staff.MaidenName IS 'The individual''s maiden name.';
COMMENT ON COLUMN edfi.Staff.MiddleName IS 'A secondary name given to an individual at birth, baptism, or during another naming ceremony.';
COMMENT ON COLUMN edfi.Staff.PersonalTitlePrefix IS 'A prefix used to denote the title, degree, position, or seniority of the individual.';
COMMENT ON COLUMN edfi.Staff.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.Staff.PreferredFirstName IS 'The first name the individual prefers, if different from their legal first name';
COMMENT ON COLUMN edfi.Staff.PreferredLastSurname IS 'The last name the individual prefers, if different from their legal last name';
COMMENT ON COLUMN edfi.Staff.RequisitionNumber IS 'The number or identifier assigned to an open staff position, typically a requisition number assigned by Human Resources.';
COMMENT ON COLUMN edfi.Staff.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.Staff.StaffUniqueId IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.Staff.YearsOfPriorProfessionalExperience IS 'The total number of years that an individual has previously held a similar professional position in one or more education institutions prior to the current school year.';
COMMENT ON COLUMN edfi.Staff.YearsOfPriorTeachingExperience IS 'The total number of years that an individual has previously held a teaching position in one or more education institutions prior to the current school year.';

-- Extended Properties [edfi].[StaffAbsenceEvent] --
COMMENT ON TABLE edfi.StaffAbsenceEvent IS 'This event entity represents the recording of the dates of staff absence.';
COMMENT ON COLUMN edfi.StaffAbsenceEvent.AbsenceEventCategoryDescriptorId IS 'The code describing the type of absence.';
COMMENT ON COLUMN edfi.StaffAbsenceEvent.EventDate IS 'Date for this leave event.';
COMMENT ON COLUMN edfi.StaffAbsenceEvent.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffAbsenceEvent.AbsenceEventReason IS 'Expanded reason for the staff absence.';
COMMENT ON COLUMN edfi.StaffAbsenceEvent.HoursAbsent IS 'The hours the staff was absent, if not the entire working day.';

-- Extended Properties [edfi].[StaffClassificationDescriptor] --
COMMENT ON TABLE edfi.StaffClassificationDescriptor IS 'This descriptor defines an individual''s title of employment, official status or rank.';
COMMENT ON COLUMN edfi.StaffClassificationDescriptor.StaffClassificationDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[StaffCohortAssociation] --
COMMENT ON TABLE edfi.StaffCohortAssociation IS 'This association indicates the staff associated with a cohort of students.';
COMMENT ON COLUMN edfi.StaffCohortAssociation.BeginDate IS 'Start date for the association of staff to this cohort.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffCohortAssociation.CohortIdentifier IS 'The name or ID for the cohort.';
COMMENT ON COLUMN edfi.StaffCohortAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffCohortAssociation.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffCohortAssociation.EndDate IS 'End date for the association of staff to this cohort.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffCohortAssociation.StudentRecordAccess IS 'Indicator of whether the staff has access to the student records of the cohort per district interpretation of FERPA and other privacy laws, regulations, and policies.';

-- Extended Properties [edfi].[StaffCredential] --
COMMENT ON TABLE edfi.StaffCredential IS 'The legal document giving authorization to perform teaching assignment services.';
COMMENT ON COLUMN edfi.StaffCredential.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffCredential.CredentialIdentifier IS 'Identifier or serial number assigned to the credential.';
COMMENT ON COLUMN edfi.StaffCredential.StateOfIssueStateAbbreviationDescriptorId IS 'The abbreviation for the name of the state (within the United States) or extra-state jurisdiction in which a license/credential was issued.';

-- Extended Properties [edfi].[StaffDemographic] --
COMMENT ON TABLE edfi.StaffDemographic IS 'The demographic information associated to a Staff member';
COMMENT ON COLUMN edfi.StaffDemographic.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffDemographic.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffDemographic.CitizenshipStatusDescriptorId IS 'An indicator of whether or not the person is a U.S. citizen.';
COMMENT ON COLUMN edfi.StaffDemographic.GenderIdentity IS 'The Staff''s gender as last reported to the education organization.';
COMMENT ON COLUMN edfi.StaffDemographic.HispanicLatinoEthnicity IS 'An indication that the individual traces his or her origin or descent to Mexico, Puerto Rico, Cuba, Central, and South America, and other Spanish cultures, regardless of race, as last reported to the education organization. The term "Spanish origin", can be used in addition to "Hispanic or Latino".';
COMMENT ON COLUMN edfi.StaffDemographic.SexDescriptorId IS 'The Staff''s birth sex as reported to the education organization.';

-- Extended Properties [edfi].[StaffDemographicAncestryEthnicOrigin] --
COMMENT ON TABLE edfi.StaffDemographicAncestryEthnicOrigin IS 'The original peoples or cultures with which the individual identifies.';
COMMENT ON COLUMN edfi.StaffDemographicAncestryEthnicOrigin.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffDemographicAncestryEthnicOrigin.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffDemographicAncestryEthnicOrigin.AncestryEthnicOriginDescriptorId IS 'The original peoples or cultures with which the individual identifies.';

-- Extended Properties [edfi].[StaffDemographicIdentificationDocument] --
COMMENT ON TABLE edfi.StaffDemographicIdentificationDocument IS 'Describe the documentation of citizenship.';
COMMENT ON COLUMN edfi.StaffDemographicIdentificationDocument.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffDemographicIdentificationDocument.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffDemographicIdentificationDocument.IdentificationDocumentUseDescriptorId IS 'The primary function of the document used for establishing identity.';
COMMENT ON COLUMN edfi.StaffDemographicIdentificationDocument.PersonalInformationVerificationDescriptorId IS 'The category of the document relative to its purpose.';
COMMENT ON COLUMN edfi.StaffDemographicIdentificationDocument.DocumentExpirationDate IS 'The day when the document  expires, if null then never expires.';
COMMENT ON COLUMN edfi.StaffDemographicIdentificationDocument.DocumentTitle IS 'The title of the document given by the issuer.';
COMMENT ON COLUMN edfi.StaffDemographicIdentificationDocument.IssuerCountryDescriptorId IS 'Country of origin of the document. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.StaffDemographicIdentificationDocument.IssuerDocumentIdentificationCode IS 'The unique identifier on the issuer''s identification system.';
COMMENT ON COLUMN edfi.StaffDemographicIdentificationDocument.IssuerName IS 'Name of the entity or institution that issued the document.';

-- Extended Properties [edfi].[StaffDemographicLanguage] --
COMMENT ON TABLE edfi.StaffDemographicLanguage IS 'The language(s) the individual uses to communicate. It is strongly recommended that entries use only ISO 639-3 languages codes.';
COMMENT ON COLUMN edfi.StaffDemographicLanguage.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffDemographicLanguage.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffDemographicLanguage.LanguageDescriptorId IS 'A specification of which written or spoken communication is being used.';

-- Extended Properties [edfi].[StaffDemographicLanguageUse] --
COMMENT ON TABLE edfi.StaffDemographicLanguageUse IS 'A description of how the language is used (e.g. Home Language, Native Language, Spoken Language).';
COMMENT ON COLUMN edfi.StaffDemographicLanguageUse.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffDemographicLanguageUse.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffDemographicLanguageUse.LanguageDescriptorId IS 'A specification of which written or spoken communication is being used.';
COMMENT ON COLUMN edfi.StaffDemographicLanguageUse.LanguageUseDescriptorId IS 'A description of how the language is used (e.g. Home Language, Native Language, Spoken Language).';

-- Extended Properties [edfi].[StaffDemographicRace] --
COMMENT ON TABLE edfi.StaffDemographicRace IS 'The general racial category which most clearly reflects the individual''s recognition of his or her community or with the which the individual most identifies as last reported to the education organization. The data model allows for multiple entries so that each individual can specify all appropriate races.';
COMMENT ON COLUMN edfi.StaffDemographicRace.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffDemographicRace.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffDemographicRace.RaceDescriptorId IS 'The general racial category which most clearly reflects the individual''s recognition of his or her community or with the which the individual most identifies as last reported to the education organization. The data model allows for multiple entries so that each individual can specify all appropriate races.';

-- Extended Properties [edfi].[StaffDemographicTribalAffiliation] --
COMMENT ON TABLE edfi.StaffDemographicTribalAffiliation IS 'An American Indian tribe with which the Staff is affiliated as last reported to the education organization.';
COMMENT ON COLUMN edfi.StaffDemographicTribalAffiliation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffDemographicTribalAffiliation.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffDemographicTribalAffiliation.TribalAffiliationDescriptorId IS 'An American Indian tribe with which the Staff is affiliated as last reported to the education organization.';

-- Extended Properties [edfi].[StaffDemographicVisa] --
COMMENT ON TABLE edfi.StaffDemographicVisa IS 'An indicator of a non-US citizen''s Visa type.';
COMMENT ON COLUMN edfi.StaffDemographicVisa.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffDemographicVisa.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffDemographicVisa.VisaDescriptorId IS 'An indicator of a non-US citizen''s Visa type.';

-- Extended Properties [edfi].[StaffDirectory] --
COMMENT ON TABLE edfi.StaffDirectory IS 'The contact information associated to a staff member.';
COMMENT ON COLUMN edfi.StaffDirectory.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffDirectory.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';

-- Extended Properties [edfi].[StaffDirectoryAddress] --
COMMENT ON TABLE edfi.StaffDirectoryAddress IS 'The set of elements that describes an address, including the street address, city, state, and ZIP code.';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.ApartmentRoomSuiteNumber IS 'The apartment, room, or suite number of an address.';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.BuildingSiteNumber IS 'The number of the building on the site, if more than one building shares the same address.';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.CongressionalDistrict IS 'The congressional district in which an address is located.';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.CountyFIPSCode IS 'The Federal Information Processing Standards (FIPS) numeric code for the county issued by the National Institute of Standards and Technology (NIST). Counties are considered to be the "first-order subdivisions" of each State and statistically equivalent entity, regardless of their local designations (county, parish, borough, etc.) Counties in different States will have the same code. A unique county number is created when combined with the 2-digit FIPS State Code.';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.DoNotPublishIndicator IS 'An indication that the address should not be published.';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.Latitude IS 'The geographic latitude of the physical address.';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.LocaleDescriptorId IS 'A general geographic indicator that categorizes U.S. territory (e.g., City, Suburban).';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.Longitude IS 'The geographic longitude of the physical address.';
COMMENT ON COLUMN edfi.StaffDirectoryAddress.NameOfCounty IS 'The name of the county, parish, borough, or comparable unit (within a state) in which an address is located.';

-- Extended Properties [edfi].[StaffDirectoryAddressCharacteristic] --
COMMENT ON TABLE edfi.StaffDirectoryAddressCharacteristic IS 'The address characteristic mainly to reflect if Primary and type of communication to be received, e.g.: Primary, Validated, Gets Copy of Report, Discipline Correspondence.';
COMMENT ON COLUMN edfi.StaffDirectoryAddressCharacteristic.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffDirectoryAddressCharacteristic.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffDirectoryAddressCharacteristic.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.StaffDirectoryAddressCharacteristic.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.StaffDirectoryAddressCharacteristic.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.StaffDirectoryAddressCharacteristic.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.StaffDirectoryAddressCharacteristic.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.StaffDirectoryAddressCharacteristic.AddressCharacteristicDescriptorId IS 'The address characteristic mainly to reflect if Primary and type of communication to be received, e.g.: Primary, Validated, Gets Copy of Report, Discipline Correspondence.';

-- Extended Properties [edfi].[StaffDirectoryAddressPeriod] --
COMMENT ON TABLE edfi.StaffDirectoryAddressPeriod IS 'The time periods for which the address is valid. For physical addresses, the periods in which the person lived at that address.';
COMMENT ON COLUMN edfi.StaffDirectoryAddressPeriod.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffDirectoryAddressPeriod.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffDirectoryAddressPeriod.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.StaffDirectoryAddressPeriod.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.StaffDirectoryAddressPeriod.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.StaffDirectoryAddressPeriod.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.StaffDirectoryAddressPeriod.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.StaffDirectoryAddressPeriod.BeginDate IS 'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffDirectoryAddressPeriod.EndDate IS 'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StaffDirectoryElectronicMail] --
COMMENT ON TABLE edfi.StaffDirectoryElectronicMail IS 'The numbers, letters, and symbols used to identify an electronic email (e-mail) user within the network to which the individual or organization belongs.';
COMMENT ON COLUMN edfi.StaffDirectoryElectronicMail.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffDirectoryElectronicMail.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffDirectoryElectronicMail.ElectronicMailAddress IS 'The electronic mail (e-mail) address listed for an individual or organization.';
COMMENT ON COLUMN edfi.StaffDirectoryElectronicMail.ElectronicMailTypeDescriptorId IS 'The type of email listed for an individual or organization. For example: Home/Personal, Work, etc.)';
COMMENT ON COLUMN edfi.StaffDirectoryElectronicMail.DoNotPublishIndicator IS 'An indication that the electronic email address should not be published.';
COMMENT ON COLUMN edfi.StaffDirectoryElectronicMail.PrimaryEmailAddressIndicator IS 'An indication that the electronic mail address should be used as the principal electronic mail address for an individual or organization.';

-- Extended Properties [edfi].[StaffDirectoryInternationalAddress] --
COMMENT ON TABLE edfi.StaffDirectoryInternationalAddress IS 'The set of elements that describes an international address.';
COMMENT ON COLUMN edfi.StaffDirectoryInternationalAddress.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffDirectoryInternationalAddress.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffDirectoryInternationalAddress.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.StaffDirectoryInternationalAddress.AddressLine1 IS 'The first line of the address.';
COMMENT ON COLUMN edfi.StaffDirectoryInternationalAddress.AddressLine2 IS 'The second line of the address.';
COMMENT ON COLUMN edfi.StaffDirectoryInternationalAddress.AddressLine3 IS 'The third line of the address.';
COMMENT ON COLUMN edfi.StaffDirectoryInternationalAddress.AddressLine4 IS 'The fourth line of the address.';
COMMENT ON COLUMN edfi.StaffDirectoryInternationalAddress.BeginDate IS 'The first date the address is valid. For physical addresses, the date the individual moved to that address.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffDirectoryInternationalAddress.CountryDescriptorId IS 'The name of the country. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.StaffDirectoryInternationalAddress.EndDate IS 'The last date the address is valid. For physical addresses, the date the individual moved from that address.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffDirectoryInternationalAddress.Latitude IS 'The geographic latitude of the physical address.';
COMMENT ON COLUMN edfi.StaffDirectoryInternationalAddress.Longitude IS 'The geographic longitude of the physical address.';

-- Extended Properties [edfi].[StaffDirectoryTelephone] --
COMMENT ON TABLE edfi.StaffDirectoryTelephone IS 'The 10-digit telephone number, including the area code, for the person.';
COMMENT ON COLUMN edfi.StaffDirectoryTelephone.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffDirectoryTelephone.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffDirectoryTelephone.TelephoneNumber IS 'The telephone number including the area code, and extension, if applicable.';
COMMENT ON COLUMN edfi.StaffDirectoryTelephone.TelephoneNumberTypeDescriptorId IS 'The type of communication number listed for an individual or organization.';
COMMENT ON COLUMN edfi.StaffDirectoryTelephone.DoNotPublishIndicator IS 'An indication that the telephone number should not be published.';
COMMENT ON COLUMN edfi.StaffDirectoryTelephone.OrderOfPriority IS 'The order of priority assigned to telephone numbers to define which number to attempt first, second, etc.';
COMMENT ON COLUMN edfi.StaffDirectoryTelephone.TextMessageCapabilityIndicator IS 'An indication that the telephone number is technically capable of sending and receiving Short Message Service (SMS) text messages.';

-- Extended Properties [edfi].[StaffDisciplineIncidentAssociation] --
COMMENT ON TABLE edfi.StaffDisciplineIncidentAssociation IS 'This association indicates those staff who were victims, perpetrators, witnesses, and reporters for a discipline incident.';
COMMENT ON COLUMN edfi.StaffDisciplineIncidentAssociation.IncidentIdentifier IS 'A locally assigned unique identifier (within the school or school district) to identify each specific DisciplineIncident or occurrence. The same identifier should be used to document the entire discipline incident even if it included multiple offenses and multiple offenders.';
COMMENT ON COLUMN edfi.StaffDisciplineIncidentAssociation.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StaffDisciplineIncidentAssociation.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';

-- Extended Properties [edfi].[StaffDisciplineIncidentAssociationDisciplineIncidentPart_7fa4be] --
COMMENT ON TABLE edfi.StaffDisciplineIncidentAssociationDisciplineIncidentPart_7fa4be IS 'The role or type of participation of a student in a discipline incident.';
COMMENT ON COLUMN edfi.StaffDisciplineIncidentAssociationDisciplineIncidentPart_7fa4be.IncidentIdentifier IS 'A locally assigned unique identifier (within the school or school district) to identify each specific DisciplineIncident or occurrence. The same identifier should be used to document the entire discipline incident even if it included multiple offenses and multiple offenders.';
COMMENT ON COLUMN edfi.StaffDisciplineIncidentAssociationDisciplineIncidentPart_7fa4be.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StaffDisciplineIncidentAssociationDisciplineIncidentPart_7fa4be.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffDisciplineIncidentAssociationDisciplineIncidentPart_7fa4be.DisciplineIncidentParticipationCodeDescriptorId IS 'The role or type of participation of a student in a discipline incident.';

-- Extended Properties [edfi].[StaffEducationOrganizationAssignmentAssociation] --
COMMENT ON TABLE edfi.StaffEducationOrganizationAssignmentAssociation IS 'This association indicates the education organization to which a staff member provides services.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationAssignmentAssociation.BeginDate IS 'Month, day, and year of the start or effective date of a staff member''s employment, contract, or relationship with the education organization.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationAssignmentAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationAssignmentAssociation.StaffClassificationDescriptorId IS 'The titles of employment, official status, or rank of education staff.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationAssignmentAssociation.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationAssignmentAssociation.CredentialIdentifier IS 'Identifier or serial number assigned to the credential.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationAssignmentAssociation.EmploymentEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationAssignmentAssociation.EmploymentStatusDescriptorId IS 'Reflects the type of employment or contract.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationAssignmentAssociation.EmploymentHireDate IS 'The month, day, and year on which an individual was hired for a position.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationAssignmentAssociation.EndDate IS 'Month, day, and year of the end or termination date of a staff member''s employment, contract, or relationship with the education organization.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationAssignmentAssociation.FullTimeEquivalency IS 'The ratio between the hours of work expected in a position and the hours of work normally expected in a full-time position in the same setting.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationAssignmentAssociation.OrderOfAssignment IS 'Describes whether the assignment is this the staff member''s primary assignment, secondary assignment, etc.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationAssignmentAssociation.PositionTitle IS 'The descriptive name of an individual''s position.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationAssignmentAssociation.StateOfIssueStateAbbreviationDescriptorId IS 'The abbreviation for the name of the state (within the United States) or extra-state jurisdiction in which a license/credential was issued.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationAssignmentAssociation.YearsOfExperienceAtCurrentEducationOrganization IS 'The total number of years that an individual has previously held a teaching position in one or more education institutions.';

-- Extended Properties [edfi].[StaffEducationOrganizationEmploymentAssociation] --
COMMENT ON TABLE edfi.StaffEducationOrganizationEmploymentAssociation IS 'This association indicates the education organization an employee, contractor, volunteer, or other service provider is formally associated with typically indicated by which organization the staff member has a services contract with or receives compensation from.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.EmploymentStatusDescriptorId IS 'Reflects the type of employment or contract.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.HireDate IS 'The month, day, and year on which an individual was hired for a position.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.AnnualWage IS 'Annual wage associated with the employment position being reported.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.CredentialIdentifier IS 'Identifier or serial number assigned to the credential.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.Department IS 'The department or suborganization the employee/contractor is associated with in the education organization.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.EndDate IS 'The month, day, and year on which a contract between an individual and a governing authority ends or is terminated under the provisions of the contract (or the date on which the agreement is made invalid).  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.FullTimeEquivalency IS 'The ratio between the hours of work expected in a position and the hours of work normally expected in a full-time position in the same setting.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.HourlyWage IS 'Hourly wage associated with the employment position being reported.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.LengthOfContractDescriptorId IS 'The length of contract.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.OfferDate IS 'Date at which the staff member was made an official offer for this employment.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.ProbationCompleteDate IS 'The date the probation period ended or is scheduled to end.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.SeparationDescriptorId IS 'Type of employment separation.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.SeparationReasonDescriptorId IS 'Reason for terminating the employment.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.StateOfIssueStateAbbreviationDescriptorId IS 'The abbreviation for the name of the state (within the United States) or extra-state jurisdiction in which a license/credential was issued.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.Tenured IS 'Indicator of whether the staff member is tenured.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociation.TenureTrack IS 'An indication that the staff is on track for tenure.';

-- Extended Properties [edfi].[StaffEducationOrganizationEmploymentAssociationBackgroundCheck] --
COMMENT ON TABLE edfi.StaffEducationOrganizationEmploymentAssociationBackgroundCheck IS 'Staff background check history and disposition.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationBackgroundCheck.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationBackgroundCheck.EmploymentStatusDescriptorId IS 'Reflects the type of employment or contract.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationBackgroundCheck.HireDate IS 'The month, day, and year on which an individual was hired for a position.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationBackgroundCheck.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationBackgroundCheck.BackgroundCheckTypeDescriptorId IS 'The type of background check.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationBackgroundCheck.BackgroundCheckCompletedDate IS 'The date the background check was completed.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationBackgroundCheck.BackgroundCheckRequestedDate IS 'The date the background check was requested.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationBackgroundCheck.BackgroundCheckStatusDescriptorId IS 'The status of the background check.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationBackgroundCheck.Fingerprint IS 'Indicates that a person has or has not completed a fingerprint.';

-- Extended Properties [edfi].[StaffEducationOrganizationEmploymentAssociationSalary] --
COMMENT ON TABLE edfi.StaffEducationOrganizationEmploymentAssociationSalary IS 'Information regarding the salary of a staff member.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationSalary.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationSalary.EmploymentStatusDescriptorId IS 'Reflects the type of employment or contract.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationSalary.HireDate IS 'The month, day, and year on which an individual was hired for a position.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationSalary.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationSalary.SalaryAmount IS 'The salary of a staff member.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationSalary.SalaryMaxRange IS 'The maximum salary range for a staff.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationSalary.SalaryMinRange IS 'The minimum salary range for a staff.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationSalary.SalaryTypeDescriptorId IS 'The type of salary that a staff member is receiving.';

-- Extended Properties [edfi].[StaffEducationOrganizationEmploymentAssociationSeniority] --
COMMENT ON TABLE edfi.StaffEducationOrganizationEmploymentAssociationSeniority IS 'Entries of job experience contributing to the computations of seniority.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationSeniority.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationSeniority.EmploymentStatusDescriptorId IS 'Reflects the type of employment or contract.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationSeniority.HireDate IS 'The month, day, and year on which an individual was hired for a position.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationSeniority.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationSeniority.CredentialFieldDescriptorId IS 'The field of the credential being applied.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationSeniority.NameOfInstitution IS 'The name of the education organization where a person has worked.';
COMMENT ON COLUMN edfi.StaffEducationOrganizationEmploymentAssociationSeniority.YearsExperience IS 'The number of years of experience.';

-- Extended Properties [edfi].[StaffEducatorPreparationProgram] --
COMMENT ON TABLE edfi.StaffEducatorPreparationProgram IS 'The educator preparation program(s) completed by the teacher.';
COMMENT ON COLUMN edfi.StaffEducatorPreparationProgram.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffEducatorPreparationProgram.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffEducatorPreparationProgram.ProgramName IS 'The name of the educator preparation program.';
COMMENT ON COLUMN edfi.StaffEducatorPreparationProgram.ProgramTypeDescriptorId IS 'The type of program.';

-- Extended Properties [edfi].[StaffEducatorPreparationProgramAssociation] --
COMMENT ON TABLE edfi.StaffEducatorPreparationProgramAssociation IS 'This association indicates the educator preparation program associated with a staff.';
COMMENT ON COLUMN edfi.StaffEducatorPreparationProgramAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffEducatorPreparationProgramAssociation.ProgramName IS 'The name of the educator preparation program.';
COMMENT ON COLUMN edfi.StaffEducatorPreparationProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StaffEducatorPreparationProgramAssociation.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffEducatorPreparationProgramAssociation.BeginDate IS 'The start date for the association of staff to this program. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffEducatorPreparationProgramAssociation.Completer IS 'Indicator of whether the staff completed the educator preparation program.';
COMMENT ON COLUMN edfi.StaffEducatorPreparationProgramAssociation.EndDate IS 'The end date for the association of staff to this program. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StaffEducatorResearch] --
COMMENT ON TABLE edfi.StaffEducatorResearch IS 'The educator preparation provider faculty that instruct teacher candidates in content area or pedagogy.';
COMMENT ON COLUMN edfi.StaffEducatorResearch.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffEducatorResearch.ResearchExperienceDate IS 'The month, day, and year of the start or effective date of a staff member''s teacher educator position for an education organization.';
COMMENT ON COLUMN edfi.StaffEducatorResearch.ResearchExperienceDescription IS 'The description of the research experience.';
COMMENT ON COLUMN edfi.StaffEducatorResearch.ResearchExperienceTitle IS 'The title of the research experience.';

-- Extended Properties [edfi].[StaffHighlyQualifiedAcademicSubject] --
COMMENT ON TABLE edfi.StaffHighlyQualifiedAcademicSubject IS 'The academic subject(s) in which the staff is deemed to be "highly qualified".';
COMMENT ON COLUMN edfi.StaffHighlyQualifiedAcademicSubject.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffHighlyQualifiedAcademicSubject.AcademicSubjectDescriptorId IS 'The academic subject(s) in which the staff is deemed to be "highly qualified".';

-- Extended Properties [edfi].[StaffIdentificationCode] --
COMMENT ON TABLE edfi.StaffIdentificationCode IS 'This entity holds different identity codes for staff member.';
COMMENT ON COLUMN edfi.StaffIdentificationCode.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffIdentificationCode.StaffIdentificationSystemDescriptorId IS 'A coding scheme that is used for identification and record-keeping purposes by schools, LEAs, SEAs, or other agencies refer to a staff member.';
COMMENT ON COLUMN edfi.StaffIdentificationCode.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffIdentificationCode.AssigningOrganizationIdentificationCode IS 'The organization code or name assigning the IdentificationCode.';
COMMENT ON COLUMN edfi.StaffIdentificationCode.IdentificationCode IS 'A unique number or alphanumeric code assigned to an individual by a school, LEA, SEA, or other agency.';

-- Extended Properties [edfi].[StaffIdentificationSystemDescriptor] --
COMMENT ON TABLE edfi.StaffIdentificationSystemDescriptor IS 'This descriptor defines the originating record system and code that is used for record-keeping purposes of the staff.';
COMMENT ON COLUMN edfi.StaffIdentificationSystemDescriptor.StaffIdentificationSystemDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[StaffLeave] --
COMMENT ON TABLE edfi.StaffLeave IS 'This entity represents the recording of the dates of staff leave (e.g., sick leave, personal time, vacation).';
COMMENT ON COLUMN edfi.StaffLeave.BeginDate IS 'The begin date of the staff leave.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffLeave.StaffLeaveEventCategoryDescriptorId IS 'The code describing the type of leave taken.';
COMMENT ON COLUMN edfi.StaffLeave.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffLeave.EndDate IS 'The end date of the staff leave.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffLeave.Reason IS 'Expanded reason for the staff leave.';
COMMENT ON COLUMN edfi.StaffLeave.SubstituteAssigned IS 'Indicator of whether a substitute was assigned during the period of staff leave.';

-- Extended Properties [edfi].[StaffLeaveEventCategoryDescriptor] --
COMMENT ON TABLE edfi.StaffLeaveEventCategoryDescriptor IS 'A code describing the type of the leave event.';
COMMENT ON COLUMN edfi.StaffLeaveEventCategoryDescriptor.StaffLeaveEventCategoryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[StaffOtherName] --
COMMENT ON TABLE edfi.StaffOtherName IS 'Other names associated with a person.';
COMMENT ON COLUMN edfi.StaffOtherName.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffOtherName.OtherNameTypeDescriptorId IS 'The types of alternate names for an individual.';
COMMENT ON COLUMN edfi.StaffOtherName.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.StaffOtherName.GenerationCodeSuffix IS 'An appendage, if any, used to denote an individual''s generation in his family (e.g., Jr., Sr., III).';
COMMENT ON COLUMN edfi.StaffOtherName.LastSurname IS 'The name borne in common by members of a family.';
COMMENT ON COLUMN edfi.StaffOtherName.MiddleName IS 'A secondary name given to an individual at birth, baptism, or during another naming ceremony.';
COMMENT ON COLUMN edfi.StaffOtherName.PersonalTitlePrefix IS 'A prefix used to denote the title, degree, position, or seniority of the individual.';

-- Extended Properties [edfi].[StaffPersonalIdentificationDocument] --
COMMENT ON TABLE edfi.StaffPersonalIdentificationDocument IS 'The documents presented as evident to verify one''s personal identity; for example: drivers license, passport, birth certificate, etc.';
COMMENT ON COLUMN edfi.StaffPersonalIdentificationDocument.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffPersonalIdentificationDocument.IdentificationDocumentUseDescriptorId IS 'The primary function of the document used for establishing identity.';
COMMENT ON COLUMN edfi.StaffPersonalIdentificationDocument.PersonalInformationVerificationDescriptorId IS 'The category of the document relative to its purpose.';
COMMENT ON COLUMN edfi.StaffPersonalIdentificationDocument.DocumentExpirationDate IS 'The day when the document  expires, if null then never expires.';
COMMENT ON COLUMN edfi.StaffPersonalIdentificationDocument.DocumentTitle IS 'The title of the document given by the issuer.';
COMMENT ON COLUMN edfi.StaffPersonalIdentificationDocument.IssuerCountryDescriptorId IS 'Country of origin of the document. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.StaffPersonalIdentificationDocument.IssuerDocumentIdentificationCode IS 'The unique identifier on the issuer''s identification system.';
COMMENT ON COLUMN edfi.StaffPersonalIdentificationDocument.IssuerName IS 'Name of the entity or institution that issued the document.';

-- Extended Properties [edfi].[StaffProgramAssociation] --
COMMENT ON TABLE edfi.StaffProgramAssociation IS 'This association indicates the staff associated with a program.';
COMMENT ON COLUMN edfi.StaffProgramAssociation.BeginDate IS 'Start date for the association of staff to this program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffProgramAssociation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StaffProgramAssociation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StaffProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StaffProgramAssociation.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffProgramAssociation.EndDate IS 'End date for the association of staff to this program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffProgramAssociation.StudentRecordAccess IS 'Indicator of whether the staff has access to the student records of the program per district interpretation of FERPA and other privacy laws, regulations, and policies.';

-- Extended Properties [edfi].[StaffRecognition] --
COMMENT ON TABLE edfi.StaffRecognition IS 'Recognitions given to the staff for accomplishments in a co-curricular or extracurricular activity.';
COMMENT ON COLUMN edfi.StaffRecognition.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffRecognition.RecognitionTypeDescriptorId IS 'The nature of recognition given to the individual for accomplishments in a co-curricular, or extra-curricular activity.';
COMMENT ON COLUMN edfi.StaffRecognition.AchievementCategoryDescriptorId IS 'The category of achievement attributed to the individual.';
COMMENT ON COLUMN edfi.StaffRecognition.AchievementCategorySystem IS 'The system that defines the categories by which an achievement is attributed to the individual.';
COMMENT ON COLUMN edfi.StaffRecognition.AchievementTitle IS 'The title assigned to the achievement.';
COMMENT ON COLUMN edfi.StaffRecognition.Criteria IS 'The criteria for competency-based completion of the achievement/award.';
COMMENT ON COLUMN edfi.StaffRecognition.CriteriaURL IS 'The Uniform Resource Locator (URL) for the unique address of a web page describing the competency-based completion criteria for the achievement/award.';
COMMENT ON COLUMN edfi.StaffRecognition.EvidenceStatement IS 'A statement or reference describing the evidence that the individual met the criteria for attainment of the achievement/award.';
COMMENT ON COLUMN edfi.StaffRecognition.ImageURL IS 'The Uniform Resource Locator (URL) for the unique address of an image representing an award or badge associated with the achievement/award.';
COMMENT ON COLUMN edfi.StaffRecognition.IssuerName IS 'The name of the agent, entity, or institution issuing the element.';
COMMENT ON COLUMN edfi.StaffRecognition.IssuerOriginURL IS 'The Uniform Resource Locator (URL) from which the award was issued.';
COMMENT ON COLUMN edfi.StaffRecognition.RecognitionAwardDate IS 'The date the recognition was awarded or earned.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffRecognition.RecognitionAwardExpiresDate IS 'Date on which the recognition expires.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffRecognition.RecognitionDescription IS 'A description of the type of recognition earned by or awarded to the individual.';

-- Extended Properties [edfi].[StaffSchoolAssociation] --
COMMENT ON TABLE edfi.StaffSchoolAssociation IS 'This association indicates the school(s) to which a staff member provides instructional services.';
COMMENT ON COLUMN edfi.StaffSchoolAssociation.ProgramAssignmentDescriptorId IS 'The name of the program for which the individual is assigned.';
COMMENT ON COLUMN edfi.StaffSchoolAssociation.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StaffSchoolAssociation.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffSchoolAssociation.CalendarCode IS 'The identifier for the calendar.';
COMMENT ON COLUMN edfi.StaffSchoolAssociation.SchoolYear IS 'Identifier for a school year.';

-- Extended Properties [edfi].[StaffSchoolAssociationAcademicSubject] --
COMMENT ON TABLE edfi.StaffSchoolAssociationAcademicSubject IS 'The academic subjects the individual is eligible to teach.';
COMMENT ON COLUMN edfi.StaffSchoolAssociationAcademicSubject.ProgramAssignmentDescriptorId IS 'The name of the program for which the individual is assigned.';
COMMENT ON COLUMN edfi.StaffSchoolAssociationAcademicSubject.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StaffSchoolAssociationAcademicSubject.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffSchoolAssociationAcademicSubject.AcademicSubjectDescriptorId IS 'The academic subjects the individual is eligible to teach.';

-- Extended Properties [edfi].[StaffSchoolAssociationGradeLevel] --
COMMENT ON TABLE edfi.StaffSchoolAssociationGradeLevel IS 'The grade levels the individual is eligible to teach.';
COMMENT ON COLUMN edfi.StaffSchoolAssociationGradeLevel.ProgramAssignmentDescriptorId IS 'The name of the program for which the individual is assigned.';
COMMENT ON COLUMN edfi.StaffSchoolAssociationGradeLevel.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StaffSchoolAssociationGradeLevel.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffSchoolAssociationGradeLevel.GradeLevelDescriptorId IS 'The grade levels the individual is eligible to teach.';

-- Extended Properties [edfi].[StaffSectionAssociation] --
COMMENT ON TABLE edfi.StaffSectionAssociation IS 'This association indicates the class sections to which a staff member is assigned.';
COMMENT ON COLUMN edfi.StaffSectionAssociation.BeginDate IS 'Month, day, and year of a teacher''s assignment to the section.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffSectionAssociation.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.StaffSectionAssociation.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StaffSectionAssociation.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.StaffSectionAssociation.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.StaffSectionAssociation.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.StaffSectionAssociation.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StaffSectionAssociation.ClassroomPositionDescriptorId IS 'The type of position the staff member holds in the specific class/section.';
COMMENT ON COLUMN edfi.StaffSectionAssociation.EndDate IS 'Month, day, and year of the last day of a staff member''s assignment to the section.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StaffSectionAssociation.HighlyQualifiedTeacher IS 'An indication of whether a teacher is classified as highly qualified for his/her assignment according to state definition. This attribute indicates the teacher is highly qualified for this section being taught.';
COMMENT ON COLUMN edfi.StaffSectionAssociation.PercentageContribution IS 'Indicates the percentage of the total scheduled course time, academic standards, and/or learning activities delivered in this section by this staff member. A teacher of record designation may be based solely or partially on this contribution percentage.';
COMMENT ON COLUMN edfi.StaffSectionAssociation.TeacherStudentDataLinkExclusion IS 'Indicates that the entire section is excluded from calculation of value-added or growth attribution calculations used for a particular teacher evaluation.';

-- Extended Properties [edfi].[StaffToCandidateRelationshipDescriptor] --
COMMENT ON TABLE edfi.StaffToCandidateRelationshipDescriptor IS 'Defines the staff relationship to the educator candidate.';
COMMENT ON COLUMN edfi.StaffToCandidateRelationshipDescriptor.StaffToCandidateRelationshipDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[StateAbbreviationDescriptor] --
COMMENT ON TABLE edfi.StateAbbreviationDescriptor IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.StateAbbreviationDescriptor.StateAbbreviationDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[StateEducationAgency] --
COMMENT ON TABLE edfi.StateEducationAgency IS 'This entity represents the agency of the state charged with the primary responsibility for coordinating and supervising public instruction, including the setting of standards for elementary and secondary instructional programs.';
COMMENT ON COLUMN edfi.StateEducationAgency.StateEducationAgencyId IS 'The identifier assigned to a state education agency. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StateEducationAgency.FederalLocaleCodeDescriptorId IS 'The federal locale code associated with an education organization.';

-- Extended Properties [edfi].[StateEducationAgencyAccountability] --
COMMENT ON TABLE edfi.StateEducationAgencyAccountability IS 'This entity maintains information about federal reporting and accountability for state education agencies.';
COMMENT ON COLUMN edfi.StateEducationAgencyAccountability.StateEducationAgencyId IS 'The identifier assigned to a state education agency. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StateEducationAgencyAccountability.SchoolYear IS 'The school year for which the accountability is reported.';
COMMENT ON COLUMN edfi.StateEducationAgencyAccountability.CTEGraduationRateInclusion IS 'An indication of whether CTE concentrators are included in the state''s computation of its graduation rate.';

-- Extended Properties [edfi].[StateEducationAgencyFederalFunds] --
COMMENT ON TABLE edfi.StateEducationAgencyFederalFunds IS 'Contains the information about the reception and use of federal funds for reporting purposes.';
COMMENT ON COLUMN edfi.StateEducationAgencyFederalFunds.StateEducationAgencyId IS 'The identifier assigned to a state education agency. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StateEducationAgencyFederalFunds.FiscalYear IS 'The fiscal year for which the federal funds are received.';
COMMENT ON COLUMN edfi.StateEducationAgencyFederalFunds.FederalProgramsFundingAllocation IS 'The amount of federal dollars distributed to Local Education Agencies (LEAs), retained by the State Education Agency (SEA) for program administration or other approved state-level activities (including unallocated, transferred to another state agency, or distributed to entities other than LEAs).';

-- Extended Properties [edfi].[Student] --
COMMENT ON TABLE edfi.Student IS 'This entity represents an individual for whom instruction, services, and/or care are provided in an early childhood, elementary, or secondary educational program under the jurisdiction of a school, education agency or other institution or program. A student is a person who has been enrolled in a school or other educational institution.';
COMMENT ON COLUMN edfi.Student.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.Student.BirthCity IS 'The city the student was born in.';
COMMENT ON COLUMN edfi.Student.BirthCountryDescriptorId IS 'The country in which an individual is born. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.Student.BirthDate IS 'The month, day, and year on which an individual was born.';
COMMENT ON COLUMN edfi.Student.BirthInternationalProvince IS 'For students born outside of the U.S., the Province or jurisdiction in which an individual is born.';
COMMENT ON COLUMN edfi.Student.BirthSexDescriptorId IS 'A person''s sex at birth.';
COMMENT ON COLUMN edfi.Student.BirthStateAbbreviationDescriptorId IS 'The abbreviation for the name of the state (within the United States) or extra-state jurisdiction in which an individual was born.';
COMMENT ON COLUMN edfi.Student.DateEnteredUS IS 'For students born outside of the U.S., the date the student entered the U.S.';
COMMENT ON COLUMN edfi.Student.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.Student.GenerationCodeSuffix IS 'An appendage, if any, used to denote an individual''s generation in his family (e.g., Jr., Sr., III).';
COMMENT ON COLUMN edfi.Student.LastSurname IS 'The name borne in common by members of a family.';
COMMENT ON COLUMN edfi.Student.MaidenName IS 'The individual''s maiden name.';
COMMENT ON COLUMN edfi.Student.MiddleName IS 'A secondary name given to an individual at birth, baptism, or during another naming ceremony.';
COMMENT ON COLUMN edfi.Student.MultipleBirthStatus IS 'Indicator of whether the student was born with other siblings (i.e., twins, triplets, etc.)';
COMMENT ON COLUMN edfi.Student.PersonalTitlePrefix IS 'A prefix used to denote the title, degree, position, or seniority of the individual.';
COMMENT ON COLUMN edfi.Student.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.Student.PreferredFirstName IS 'The first name the individual prefers, if different from their legal first name';
COMMENT ON COLUMN edfi.Student.PreferredLastSurname IS 'The last name the individual prefers, if different from their legal last name';
COMMENT ON COLUMN edfi.Student.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.Student.StudentUniqueId IS 'A unique alphanumeric code assigned to a student.';

-- Extended Properties [edfi].[StudentAcademicRecord] --
COMMENT ON TABLE edfi.StudentAcademicRecord IS 'This educational entity represents the cumulative record of academic achievement for a student.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.CumulativeAttemptedCreditConversion IS 'Conversion factor that when multiplied by the number of credits is equivalent to Carnegie units.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.CumulativeAttemptedCredits IS 'The value of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.CumulativeAttemptedCreditTypeDescriptorId IS 'The type of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.CumulativeEarnedCreditConversion IS 'Conversion factor that when multiplied by the number of credits is equivalent to Carnegie units.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.CumulativeEarnedCredits IS 'The value of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.CumulativeEarnedCreditTypeDescriptorId IS 'The type of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.ProjectedGraduationDate IS 'The month and year the student is projected to graduate.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.SessionAttemptedCreditConversion IS 'Conversion factor that when multiplied by the number of credits is equivalent to Carnegie units.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.SessionAttemptedCredits IS 'The value of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.SessionAttemptedCreditTypeDescriptorId IS 'The type of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.SessionEarnedCreditConversion IS 'Conversion factor that when multiplied by the number of credits is equivalent to Carnegie units.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.SessionEarnedCredits IS 'The value of credits or units of value awarded for the completion of a course.';
COMMENT ON COLUMN edfi.StudentAcademicRecord.SessionEarnedCreditTypeDescriptorId IS 'The type of credits or units of value awarded for the completion of a course.';

-- Extended Properties [edfi].[StudentAcademicRecordAcademicHonor] --
COMMENT ON TABLE edfi.StudentAcademicRecordAcademicHonor IS 'Academic distinctions earned by or awarded to the student.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.AcademicHonorCategoryDescriptorId IS 'A designation of the type of academic distinctions earned by or awarded to the individual.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.HonorDescription IS 'A description of the type of academic distinctions earned by or awarded to the individual.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.AchievementCategoryDescriptorId IS 'The category of achievement attributed to the individual.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.AchievementCategorySystem IS 'The system that defines the categories by which an achievement is attributed to the individual.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.AchievementTitle IS 'The title assigned to the achievement.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.Criteria IS 'The criteria for competency-based completion of the achievement/award.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.CriteriaURL IS 'The Uniform Resource Locator (URL) for the unique address of a web page describing the competency-based completion criteria for the achievement/award.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.EvidenceStatement IS 'A statement or reference describing the evidence that the individual met the criteria for attainment of the achievement/award.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.HonorAwardDate IS 'The date the honor was awarded.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.HonorAwardExpiresDate IS 'Date on which the honor expires.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.ImageURL IS 'The Uniform Resource Locator (URL) for the unique address of an image representing an award or badge associated with the achievement/award.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.IssuerName IS 'The name of the agent, entity, or institution issuing the element.';
COMMENT ON COLUMN edfi.StudentAcademicRecordAcademicHonor.IssuerOriginURL IS 'The Uniform Resource Locator (URL) from which the award was issued.';

-- Extended Properties [edfi].[StudentAcademicRecordClassRanking] --
COMMENT ON TABLE edfi.StudentAcademicRecordClassRanking IS 'The academic rank information of a student in relation to his or her graduating class.';
COMMENT ON COLUMN edfi.StudentAcademicRecordClassRanking.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAcademicRecordClassRanking.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.StudentAcademicRecordClassRanking.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAcademicRecordClassRanking.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.StudentAcademicRecordClassRanking.ClassRank IS 'The academic rank of a student in relation to his or her graduating class (e.g., 1st, 2nd, 3rd).';
COMMENT ON COLUMN edfi.StudentAcademicRecordClassRanking.ClassRankingDate IS 'Date class ranking was determined.';
COMMENT ON COLUMN edfi.StudentAcademicRecordClassRanking.PercentageRanking IS 'The academic percentage rank of a student in relation to his or her graduating class (e.g., 95%, 80%, 50%).';
COMMENT ON COLUMN edfi.StudentAcademicRecordClassRanking.TotalNumberInClass IS 'The total number of students in the student''s graduating class.';

-- Extended Properties [edfi].[StudentAcademicRecordDiploma] --
COMMENT ON TABLE edfi.StudentAcademicRecordDiploma IS 'Diploma(s) earned by the student.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.DiplomaAwardDate IS 'The month, day, and year on which the student met  graduation requirements and was awarded a diploma.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.DiplomaTypeDescriptorId IS 'The type of diploma/credential that is awarded to a student in recognition of his/her completion of the curricular requirements.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.AchievementCategoryDescriptorId IS 'The category of achievement attributed to the individual.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.AchievementCategorySystem IS 'The system that defines the categories by which an achievement is attributed to the individual.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.AchievementTitle IS 'The title assigned to the achievement.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.Criteria IS 'The criteria for competency-based completion of the achievement/award.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.CriteriaURL IS 'The Uniform Resource Locator (URL) for the unique address of a web page describing the competency-based completion criteria for the achievement/award.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.CTECompleter IS 'Indicated a student who reached a state-defined threshold of vocational education and who attained a high school diploma or its recognized state equivalent or GED.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.DiplomaAwardExpiresDate IS 'Date on which the diploma expires.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.DiplomaDescription IS 'The description of the diploma given to the student for accomplishments.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.DiplomaLevelDescriptorId IS 'The level of diploma/credential that is awarded to a student in recognition of completion of the curricular requirements.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.EvidenceStatement IS 'A statement or reference describing the evidence that the individual met the criteria for attainment of the achievement/award.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.ImageURL IS 'The Uniform Resource Locator (URL) for the unique address of an image representing an award or badge associated with the achievement/award.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.IssuerName IS 'The name of the agent, entity, or institution issuing the element.';
COMMENT ON COLUMN edfi.StudentAcademicRecordDiploma.IssuerOriginURL IS 'The Uniform Resource Locator (URL) from which the award was issued.';

-- Extended Properties [edfi].[StudentAcademicRecordGradePointAverage] --
COMMENT ON TABLE edfi.StudentAcademicRecordGradePointAverage IS 'The grade point average for an individual computed as the grade points earned divided by the number of credits attempted.';
COMMENT ON COLUMN edfi.StudentAcademicRecordGradePointAverage.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAcademicRecordGradePointAverage.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.StudentAcademicRecordGradePointAverage.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAcademicRecordGradePointAverage.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.StudentAcademicRecordGradePointAverage.GradePointAverageTypeDescriptorId IS 'The system used for calculating the grade point average for an individual.';
COMMENT ON COLUMN edfi.StudentAcademicRecordGradePointAverage.GradePointAverageValue IS 'The value of the grade points earned divided by the number of credits attempted.';
COMMENT ON COLUMN edfi.StudentAcademicRecordGradePointAverage.IsCumulative IS 'Indicator of whether or not the Grade Point Average value is cumulative.';
COMMENT ON COLUMN edfi.StudentAcademicRecordGradePointAverage.MaxGradePointAverageValue IS 'The maximum value for the grade point average.';

-- Extended Properties [edfi].[StudentAcademicRecordRecognition] --
COMMENT ON TABLE edfi.StudentAcademicRecordRecognition IS 'Recognitions given to the student for accomplishments in a co-curricular or extracurricular activity.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.RecognitionTypeDescriptorId IS 'The nature of recognition given to the individual for accomplishments in a co-curricular, or extra-curricular activity.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.AchievementCategoryDescriptorId IS 'The category of achievement attributed to the individual.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.AchievementCategorySystem IS 'The system that defines the categories by which an achievement is attributed to the individual.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.AchievementTitle IS 'The title assigned to the achievement.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.Criteria IS 'The criteria for competency-based completion of the achievement/award.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.CriteriaURL IS 'The Uniform Resource Locator (URL) for the unique address of a web page describing the competency-based completion criteria for the achievement/award.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.EvidenceStatement IS 'A statement or reference describing the evidence that the individual met the criteria for attainment of the achievement/award.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.ImageURL IS 'The Uniform Resource Locator (URL) for the unique address of an image representing an award or badge associated with the achievement/award.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.IssuerName IS 'The name of the agent, entity, or institution issuing the element.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.IssuerOriginURL IS 'The Uniform Resource Locator (URL) from which the award was issued.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.RecognitionAwardDate IS 'The date the recognition was awarded or earned.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.RecognitionAwardExpiresDate IS 'Date on which the recognition expires.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentAcademicRecordRecognition.RecognitionDescription IS 'A description of the type of recognition earned by or awarded to the individual.';

-- Extended Properties [edfi].[StudentAcademicRecordReportCard] --
COMMENT ON TABLE edfi.StudentAcademicRecordReportCard IS 'Report cards for the student.';
COMMENT ON COLUMN edfi.StudentAcademicRecordReportCard.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAcademicRecordReportCard.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.StudentAcademicRecordReportCard.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAcademicRecordReportCard.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.StudentAcademicRecordReportCard.GradingPeriodDescriptorId IS 'The state''s name of the period for which grades are reported.';
COMMENT ON COLUMN edfi.StudentAcademicRecordReportCard.GradingPeriodName IS 'The school''s descriptive name of the grading period.';
COMMENT ON COLUMN edfi.StudentAcademicRecordReportCard.GradingPeriodSchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentAcademicRecordReportCard.GradingPeriodSchoolYear IS 'The identifier for the grading period school year.';

-- Extended Properties [edfi].[StudentAssessment] --
COMMENT ON TABLE edfi.StudentAssessment IS 'This entity represents the analysis or scoring of a student''s response on an assessment. The analysis results in a value that represents a student''s performance on a set of items on a test.';
COMMENT ON COLUMN edfi.StudentAssessment.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessment.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessment.StudentAssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment administered to a student.';
COMMENT ON COLUMN edfi.StudentAssessment.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessment.AdministrationDate IS 'The date and time an assessment was completed by the student. The use of ISO-8601 formats with a timezone designator (UTC or time offset) is recommended in order to prevent ambiguity due to time zones.';
COMMENT ON COLUMN edfi.StudentAssessment.AdministrationEndDate IS 'The date and time an assessment administration ended.';
COMMENT ON COLUMN edfi.StudentAssessment.AdministrationEnvironmentDescriptorId IS 'The environment in which the test was administered.';
COMMENT ON COLUMN edfi.StudentAssessment.AdministrationLanguageDescriptorId IS 'The language in which an assessment is written and/or administered.';
COMMENT ON COLUMN edfi.StudentAssessment.AssessedGradeLevelDescriptorId IS 'The grade level for which the assessment form was evaluated for the student on this administration.';
COMMENT ON COLUMN edfi.StudentAssessment.AssessedMinutes IS 'Reported time student was assessed in minutes.';
COMMENT ON COLUMN edfi.StudentAssessment.EventCircumstanceDescriptorId IS 'An unusual event occurred during the administration of the assessment. This could include fire alarm, student became ill, etc.';
COMMENT ON COLUMN edfi.StudentAssessment.EventDescription IS 'Describes special events that occur before during or after the assessment session that may impact use of results.';
COMMENT ON COLUMN edfi.StudentAssessment.PlatformTypeDescriptorId IS 'The platform with which the assessment was delivered to the student during the assessment session.';
COMMENT ON COLUMN edfi.StudentAssessment.ReasonNotTestedDescriptorId IS 'The primary reason student is not tested.';
COMMENT ON COLUMN edfi.StudentAssessment.ReportedSchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentAssessment.ReportedSchoolIdentifier IS 'A reported school identifier for the school the enrollment at the time of the assessment used when the assigned SchoolId is not known by the assessment vendor.';
COMMENT ON COLUMN edfi.StudentAssessment.RetestIndicatorDescriptorId IS 'Indicator if the test was a retake.';
COMMENT ON COLUMN edfi.StudentAssessment.SchoolYear IS 'The school year for which the assessment was administered to a student. Among other uses, handles cases in which a student takes a prior-year exam in a subsequent school year during an exam re-test.';
COMMENT ON COLUMN edfi.StudentAssessment.SerialNumber IS 'The unique number for the assessment form or answer document.';
COMMENT ON COLUMN edfi.StudentAssessment.WhenAssessedGradeLevelDescriptorId IS 'The grade level of a student when assessed.';

-- Extended Properties [edfi].[StudentAssessmentAccommodation] --
COMMENT ON TABLE edfi.StudentAssessmentAccommodation IS 'The specific type of special variation used in how an examination is presented, how it is administered, or how the test taker is allowed to respond. This generally refers to changes that do not substantially alter what the examination measures. The proper use of accommodations does not substantially change academic level or performance criteria.';
COMMENT ON COLUMN edfi.StudentAssessmentAccommodation.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentAccommodation.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentAccommodation.StudentAssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment administered to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentAccommodation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentAccommodation.AccommodationDescriptorId IS 'The specific type of special variation used in how an examination is presented, how it is administered, or how the test taker is allowed to respond. This generally refers to changes that do not substantially alter what the examination measures. The proper use of accommodations does not substantially change academic level or performance criteria.';

-- Extended Properties [edfi].[StudentAssessmentEducationOrganizationAssociation] --
COMMENT ON TABLE edfi.StudentAssessmentEducationOrganizationAssociation IS 'The association of individual StudentAssessments with EducationOrganizations indicating administration, enrollment, or attribution.';
COMMENT ON COLUMN edfi.StudentAssessmentEducationOrganizationAssociation.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentEducationOrganizationAssociation.EducationOrganizationAssociationTypeDescriptorId IS 'The type of association being represented.';
COMMENT ON COLUMN edfi.StudentAssessmentEducationOrganizationAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAssessmentEducationOrganizationAssociation.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentEducationOrganizationAssociation.StudentAssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment administered to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentEducationOrganizationAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentEducationOrganizationAssociation.SchoolYear IS 'The school year associated with the association..';

-- Extended Properties [edfi].[StudentAssessmentIndicator] --
COMMENT ON TABLE edfi.StudentAssessmentIndicator IS 'An indicator or metric for non-score attributes being sent for the current Assessment, for example for at-risk name.';
COMMENT ON COLUMN edfi.StudentAssessmentIndicator.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentIndicator.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentIndicator.StudentAssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment administered to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentIndicator.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentIndicator.Indicator IS 'The value of the indicator or metric.';
COMMENT ON COLUMN edfi.StudentAssessmentIndicator.IndicatorName IS 'The name of the indicator or metric.';
COMMENT ON COLUMN edfi.StudentAssessmentIndicator.IndicatorGroup IS 'The name for a group of indicators.';

-- Extended Properties [edfi].[StudentAssessmentItem] --
COMMENT ON TABLE edfi.StudentAssessmentItem IS 'The student''s response to an assessment item and the item-level scores such as correct, incorrect, or met standard.';
COMMENT ON COLUMN edfi.StudentAssessmentItem.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentItem.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentItem.StudentAssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment administered to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentItem.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentItem.IdentificationCode IS 'A unique number or alphanumeric code assigned to a space, room, site, building, individual, organization, program, or institution by a school, school system, state, or other agency or entity.';
COMMENT ON COLUMN edfi.StudentAssessmentItem.AssessmentItemResultDescriptorId IS 'The analyzed result of a student''s response to an assessment item.';
COMMENT ON COLUMN edfi.StudentAssessmentItem.AssessmentResponse IS 'A student''s response to a stimulus on a test.';
COMMENT ON COLUMN edfi.StudentAssessmentItem.DescriptiveFeedback IS 'The formative descriptive feedback that was given to a student in response to the results from a scored/evaluated assessment item.';
COMMENT ON COLUMN edfi.StudentAssessmentItem.ItemNumber IS 'The test question number for this student''s test item.';
COMMENT ON COLUMN edfi.StudentAssessmentItem.RawScoreResult IS 'A meaningful raw score of the performance of a student on an assessment item.';
COMMENT ON COLUMN edfi.StudentAssessmentItem.ResponseIndicatorDescriptorId IS 'Indicator of the response.';
COMMENT ON COLUMN edfi.StudentAssessmentItem.TimeAssessed IS 'The overall time that a student actually spent on the assessment item expressed in minutes.';

-- Extended Properties [edfi].[StudentAssessmentPerformanceLevel] --
COMMENT ON TABLE edfi.StudentAssessmentPerformanceLevel IS 'The performance level(s) achieved for the student assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentPerformanceLevel.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentPerformanceLevel.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentPerformanceLevel.StudentAssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment administered to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentPerformanceLevel.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentPerformanceLevel.AssessmentReportingMethodDescriptorId IS 'The method that the instructor of the class uses to report the performance and achievement. It may be a qualitative method such as individualized teacher comments or a quantitative method such as a letter or numerical grade. In some cases, more than one type of reporting method may be used.';
COMMENT ON COLUMN edfi.StudentAssessmentPerformanceLevel.PerformanceLevelDescriptorId IS 'A specification of which performance level value describes the student proficiency.';
COMMENT ON COLUMN edfi.StudentAssessmentPerformanceLevel.PerformanceLevelIndicatorName IS 'The name of the indicator being measured for a collection of performance level values.';

-- Extended Properties [edfi].[StudentAssessmentPeriod] --
COMMENT ON TABLE edfi.StudentAssessmentPeriod IS 'The period or window in which an assessment is supposed to be administered.';
COMMENT ON COLUMN edfi.StudentAssessmentPeriod.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentPeriod.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentPeriod.StudentAssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment administered to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentPeriod.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentPeriod.AssessmentPeriodDescriptorId IS 'The period of time in which an assessment is supposed to be administered (e.g., Beginning of Year, Middle of Year, End of Year).';
COMMENT ON COLUMN edfi.StudentAssessmentPeriod.BeginDate IS 'The first date the assessment is to be administered.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentAssessmentPeriod.EndDate IS 'The last date the assessment is to be administered.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentAssessmentRegistration] --
COMMENT ON TABLE edfi.StudentAssessmentRegistration IS 'Identifies an assessment registration that a student is expected to participate in including the testing organization, reporting organization and assessment delivery details.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistration.AdministrationIdentifier IS 'The title or name of the assessment in the context of its administration.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistration.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistration.AssigningEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistration.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistration.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistration.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistration.AssessmentGradeLevelDescriptorId IS 'The grade level or primary instructional level at which the student is to be assessed.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistration.EntryDate IS 'The month, day, and year on which an individual enters and begins to receive instructional services in a school for each school year. The EntryDate value should be the date the student enrolled, or when the student''s enrollment materially changed, such as with a grade promotion.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistration.PlatformTypeDescriptorId IS 'The environment or format in which the assessment is expected to be administered.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistration.ReportingEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistration.ScheduledEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistration.ScheduledStudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistration.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistration.TestingEducationOrganizationId IS 'The identifier assigned to an education organization.';

-- Extended Properties [edfi].[StudentAssessmentRegistrationAssessmentAccommodation] --
COMMENT ON TABLE edfi.StudentAssessmentRegistrationAssessmentAccommodation IS 'The special variation(s) to be used in how assessments (in general) are presented, how it is administered, or how the test taker is allowed to respond. This generally refers to changes that do not substantially alter what the examination measures. The proper use of accommodations does not substantially change academic level or performance criteria.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationAssessmentAccommodation.AdministrationIdentifier IS 'The title or name of the assessment in the context of its administration.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationAssessmentAccommodation.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationAssessmentAccommodation.AssigningEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationAssessmentAccommodation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationAssessmentAccommodation.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationAssessmentAccommodation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationAssessmentAccommodation.AccommodationDescriptorId IS 'The special variation(s) to be used in how assessments (in general) are presented, how it is administered, or how the test taker is allowed to respond. This generally refers to changes that do not substantially alter what the examination measures. The proper use of accommodations does not substantially change academic level or performance criteria.';

-- Extended Properties [edfi].[StudentAssessmentRegistrationAssessmentCustomization] --
COMMENT ON TABLE edfi.StudentAssessmentRegistrationAssessmentCustomization IS 'Key/value pairs which may be used to facilitate customization of an assessment or to support vendor reporting/analysis.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationAssessmentCustomization.AdministrationIdentifier IS 'The title or name of the assessment in the context of its administration.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationAssessmentCustomization.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationAssessmentCustomization.AssigningEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationAssessmentCustomization.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationAssessmentCustomization.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationAssessmentCustomization.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationAssessmentCustomization.CustomizationKey IS 'An agreed upon identifier for the custom information.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationAssessmentCustomization.CustomizationValue IS 'Custom value for the indicated CustomizationKey.';

-- Extended Properties [edfi].[StudentAssessmentRegistrationBatteryPartAssociation] --
COMMENT ON TABLE edfi.StudentAssessmentRegistrationBatteryPartAssociation IS 'The association to the part(s) of the assessment battery that the student is to be tested for this administration of the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationBatteryPartAssociation.AdministrationIdentifier IS 'The title or name of the assessment in the context of its administration.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationBatteryPartAssociation.AssessmentBatteryPartName IS 'The name of the part of an assessment battery.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationBatteryPartAssociation.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationBatteryPartAssociation.AssigningEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationBatteryPartAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationBatteryPartAssociation.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationBatteryPartAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';

-- Extended Properties [edfi].[StudentAssessmentRegistrationBatteryPartAssociationAccom_c87694] --
COMMENT ON TABLE edfi.StudentAssessmentRegistrationBatteryPartAssociationAccom_c87694 IS 'The special variation(s) to be used for the specific part of the assessment battery on how is presented, how it is administered, or how the test taker is allowed to respond.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationBatteryPartAssociationAccom_c87694.AdministrationIdentifier IS 'The title or name of the assessment in the context of its administration.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationBatteryPartAssociationAccom_c87694.AssessmentBatteryPartName IS 'The name of the part of an assessment battery.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationBatteryPartAssociationAccom_c87694.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationBatteryPartAssociationAccom_c87694.AssigningEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationBatteryPartAssociationAccom_c87694.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationBatteryPartAssociationAccom_c87694.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationBatteryPartAssociationAccom_c87694.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentRegistrationBatteryPartAssociationAccom_c87694.AccommodationDescriptorId IS 'The special variation(s) to be used for the specific part of the assessment battery on how is presented, how it is administered, or how the test taker is allowed to respond.';

-- Extended Properties [edfi].[StudentAssessmentScoreResult] --
COMMENT ON TABLE edfi.StudentAssessmentScoreResult IS 'A meaningful score or statistical expression of the performance of an individual. The results can be expressed as a number, percentile, range, level, etc.';
COMMENT ON COLUMN edfi.StudentAssessmentScoreResult.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentScoreResult.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentScoreResult.StudentAssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment administered to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentScoreResult.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentScoreResult.AssessmentReportingMethodDescriptorId IS 'The method that the administrator of the assessment uses to report the performance and achievement of all students. It may be a qualitative method such as performance level descriptors or a quantitative method such as a numerical grade or cut score. More than one type of reporting method may be used.';
COMMENT ON COLUMN edfi.StudentAssessmentScoreResult.Result IS 'The value of a meaningful raw score or statistical expression of the performance of an individual. The results can be expressed as a number, percentile, range, level, etc.';
COMMENT ON COLUMN edfi.StudentAssessmentScoreResult.ResultDatatypeTypeDescriptorId IS 'The datatype of the result. The results can be expressed as a number, percentile, range, level, etc.';

-- Extended Properties [edfi].[StudentAssessmentStudentObjectiveAssessment] --
COMMENT ON TABLE edfi.StudentAssessmentStudentObjectiveAssessment IS 'The student''s score and/or performance levels earned for an objective assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessment.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessment.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessment.StudentAssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment administered to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessment.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessment.IdentificationCode IS 'A unique number or alphanumeric code assigned to an objective assessment by a school, school system, a state, or other agency or entity.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessment.AdministrationDate IS 'The date and time an assessment was completed by the student. The use of ISO-8601 formats with a timezone designator (UTC or time offset) is recommended in order to prevent ambiguity due to time zones.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessment.AdministrationEndDate IS 'The date and time an assessment administration ended.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessment.AssessedMinutes IS 'Reported time student was assessed in minutes.';

-- Extended Properties [edfi].[StudentAssessmentStudentObjectiveAssessmentPerformanceLevel] --
COMMENT ON TABLE edfi.StudentAssessmentStudentObjectiveAssessmentPerformanceLevel IS 'The performance level(s) achieved for the objective assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentPerformanceLevel.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentPerformanceLevel.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentPerformanceLevel.StudentAssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment administered to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentPerformanceLevel.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentPerformanceLevel.IdentificationCode IS 'A unique number or alphanumeric code assigned to an objective assessment by a school, school system, a state, or other agency or entity.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentPerformanceLevel.AssessmentReportingMethodDescriptorId IS 'The method that the instructor of the class uses to report the performance and achievement. It may be a qualitative method such as individualized teacher comments or a quantitative method such as a letter or numerical grade. In some cases, more than one type of reporting method may be used.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentPerformanceLevel.PerformanceLevelDescriptorId IS 'A specification of which performance level value describes the student proficiency.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentPerformanceLevel.PerformanceLevelIndicatorName IS 'The name of the indicator being measured for a collection of performance level values.';

-- Extended Properties [edfi].[StudentAssessmentStudentObjectiveAssessmentScoreResult] --
COMMENT ON TABLE edfi.StudentAssessmentStudentObjectiveAssessmentScoreResult IS 'A meaningful score or statistical expression of the performance of an individual. The results can be expressed as a number, percentile, range, level, etc.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentScoreResult.AssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentScoreResult.Namespace IS 'Namespace for the assessment.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentScoreResult.StudentAssessmentIdentifier IS 'A unique number or alphanumeric code assigned to an assessment administered to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentScoreResult.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentScoreResult.IdentificationCode IS 'A unique number or alphanumeric code assigned to an objective assessment by a school, school system, a state, or other agency or entity.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentScoreResult.AssessmentReportingMethodDescriptorId IS 'The method that the administrator of the assessment uses to report the performance and achievement of all students. It may be a qualitative method such as performance level descriptors or a quantitative method such as a numerical grade or cut score. More than one type of reporting method may be used.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentScoreResult.Result IS 'The value of a meaningful raw score or statistical expression of the performance of an individual. The results can be expressed as a number, percentile, range, level, etc.';
COMMENT ON COLUMN edfi.StudentAssessmentStudentObjectiveAssessmentScoreResult.ResultDatatypeTypeDescriptorId IS 'The datatype of the result. The results can be expressed as a number, percentile, range, level, etc.';

-- Extended Properties [edfi].[StudentCharacteristicDescriptor] --
COMMENT ON TABLE edfi.StudentCharacteristicDescriptor IS 'This descriptor captures important characteristics of the student''s environment or situation. Generally used for non-program-based student characteristics.';
COMMENT ON COLUMN edfi.StudentCharacteristicDescriptor.StudentCharacteristicDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[StudentCohortAssociation] --
COMMENT ON TABLE edfi.StudentCohortAssociation IS 'This association represents the cohort(s) for which a student is designated.';
COMMENT ON COLUMN edfi.StudentCohortAssociation.BeginDate IS 'The month, day, and year on which the student was first identified as part of the cohort.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentCohortAssociation.CohortIdentifier IS 'The name or ID for the cohort.';
COMMENT ON COLUMN edfi.StudentCohortAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentCohortAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentCohortAssociation.EndDate IS 'The month, day, and year on which the student was removed as part of the cohort.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentCohortAssociationSection] --
COMMENT ON TABLE edfi.StudentCohortAssociationSection IS 'The cohort representing the subdivision of students within one or more sections. For example, a group of students may be given additional instruction and tracked as a cohort.';
COMMENT ON COLUMN edfi.StudentCohortAssociationSection.BeginDate IS 'The month, day, and year on which the student was first identified as part of the cohort.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentCohortAssociationSection.CohortIdentifier IS 'The name or ID for the cohort.';
COMMENT ON COLUMN edfi.StudentCohortAssociationSection.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentCohortAssociationSection.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentCohortAssociationSection.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.StudentCohortAssociationSection.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentCohortAssociationSection.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.StudentCohortAssociationSection.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.StudentCohortAssociationSection.SessionName IS 'The identifier for the calendar for the academic session.';

-- Extended Properties [edfi].[StudentCompetencyObjective] --
COMMENT ON TABLE edfi.StudentCompetencyObjective IS 'This entity represents the competency assessed or evaluated for the student against a specific competency objective.';
COMMENT ON COLUMN edfi.StudentCompetencyObjective.GradingPeriodDescriptorId IS 'The state''s name of the period for which grades are reported.';
COMMENT ON COLUMN edfi.StudentCompetencyObjective.GradingPeriodName IS 'The school''s descriptive name of the grading period.';
COMMENT ON COLUMN edfi.StudentCompetencyObjective.GradingPeriodSchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentCompetencyObjective.GradingPeriodSchoolYear IS 'The identifier for the grading period school year.';
COMMENT ON COLUMN edfi.StudentCompetencyObjective.ObjectiveEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentCompetencyObjective.Objective IS 'The designated title of the competency objective.';
COMMENT ON COLUMN edfi.StudentCompetencyObjective.ObjectiveGradeLevelDescriptorId IS 'The grade level for which the competency objective is targeted.';
COMMENT ON COLUMN edfi.StudentCompetencyObjective.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentCompetencyObjective.CompetencyLevelDescriptorId IS 'The competency level assessed for the student for the referenced competency objective.';
COMMENT ON COLUMN edfi.StudentCompetencyObjective.DiagnosticStatement IS 'A statement provided by the teacher that provides information in addition to the grade or assessment score.';

-- Extended Properties [edfi].[StudentCompetencyObjectiveGeneralStudentProgramAssociation] --
COMMENT ON TABLE edfi.StudentCompetencyObjectiveGeneralStudentProgramAssociation IS 'Relates the student and program associated with the competency objective.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveGeneralStudentProgramAssociation.GradingPeriodDescriptorId IS 'The state''s name of the period for which grades are reported.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveGeneralStudentProgramAssociation.GradingPeriodName IS 'The school''s descriptive name of the grading period.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveGeneralStudentProgramAssociation.GradingPeriodSchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveGeneralStudentProgramAssociation.GradingPeriodSchoolYear IS 'The identifier for the grading period school year.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveGeneralStudentProgramAssociation.ObjectiveEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveGeneralStudentProgramAssociation.Objective IS 'The designated title of the competency objective.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveGeneralStudentProgramAssociation.ObjectiveGradeLevelDescriptorId IS 'The grade level for which the competency objective is targeted.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveGeneralStudentProgramAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveGeneralStudentProgramAssociation.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveGeneralStudentProgramAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveGeneralStudentProgramAssociation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveGeneralStudentProgramAssociation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveGeneralStudentProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';

-- Extended Properties [edfi].[StudentCompetencyObjectiveStudentSectionAssociation] --
COMMENT ON TABLE edfi.StudentCompetencyObjectiveStudentSectionAssociation IS 'Relates the student and section associated with the competency objective.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveStudentSectionAssociation.GradingPeriodDescriptorId IS 'The state''s name of the period for which grades are reported.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveStudentSectionAssociation.GradingPeriodName IS 'The school''s descriptive name of the grading period.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveStudentSectionAssociation.GradingPeriodSchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveStudentSectionAssociation.GradingPeriodSchoolYear IS 'The identifier for the grading period school year.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveStudentSectionAssociation.ObjectiveEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveStudentSectionAssociation.Objective IS 'The designated title of the competency objective.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveStudentSectionAssociation.ObjectiveGradeLevelDescriptorId IS 'The grade level for which the competency objective is targeted.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveStudentSectionAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveStudentSectionAssociation.BeginDate IS 'Month, day, and year of the student''s entry or assignment to the section.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveStudentSectionAssociation.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveStudentSectionAssociation.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveStudentSectionAssociation.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveStudentSectionAssociation.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.StudentCompetencyObjectiveStudentSectionAssociation.SessionName IS 'The identifier for the calendar for the academic session.';

-- Extended Properties [edfi].[StudentContactAssociation] --
COMMENT ON TABLE edfi.StudentContactAssociation IS 'This association relates students to their parents, guardians, or caretakers.';
COMMENT ON COLUMN edfi.StudentContactAssociation.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.StudentContactAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentContactAssociation.ContactPriority IS 'The numeric order of the preferred sequence or priority of contact.';
COMMENT ON COLUMN edfi.StudentContactAssociation.ContactRestrictions IS 'Restrictions for student and/or teacher contact with the individual (e.g., the student may not be picked up by the individual).';
COMMENT ON COLUMN edfi.StudentContactAssociation.EmergencyContactStatus IS 'Indicator of whether the person is a designated emergency contact for the student.';
COMMENT ON COLUMN edfi.StudentContactAssociation.LegalGuardian IS 'Indicator of whether the person is a legal guardian for the student.';
COMMENT ON COLUMN edfi.StudentContactAssociation.LivesWith IS 'Indicator of whether the student lives with the associated contact.';
COMMENT ON COLUMN edfi.StudentContactAssociation.PrimaryContactStatus IS 'Indicator of whether the person is a primary contact for the student.';
COMMENT ON COLUMN edfi.StudentContactAssociation.RelationDescriptorId IS 'The nature of an individual''s relationship to a student, primarily used to capture family relationships.';

-- Extended Properties [edfi].[StudentContactAssociationContactResponsibility] --
COMMENT ON TABLE edfi.StudentContactAssociationContactResponsibility IS 'Defines the type of responsibility a contact has for a specific student.';
COMMENT ON COLUMN edfi.StudentContactAssociationContactResponsibility.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.StudentContactAssociationContactResponsibility.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentContactAssociationContactResponsibility.ContactResponsibilityDescriptorId IS 'Defines the type of responsibility a contact has for a specific student.';

-- Extended Properties [edfi].[StudentCTEProgramAssociation] --
COMMENT ON TABLE edfi.StudentCTEProgramAssociation IS 'This association represents the career and technical education (CTE) program that a student participates in. The association is a subclass of the GeneralStudentProgramAssociation specifically designed for CTE programs.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociation.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociation.NonTraditionalGenderStatus IS 'Indicator that student is from a gender group that comprises less than 25% of the individuals employed in an occupation or field of work.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociation.PrivateCTEProgram IS 'Indicator that student participated in career and technical education at private agencies or institutions that are reported by the state for purposes of the Elementary and Secondary Education Act (ESEA). Students in private institutions which do not receive Perkins funding are reported only in the state file.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociation.TechnicalSkillsAssessmentDescriptorId IS 'Results of technical skills assessment aligned with industry recognized standards.';

-- Extended Properties [edfi].[StudentCTEProgramAssociationCTEProgramService] --
COMMENT ON TABLE edfi.StudentCTEProgramAssociationCTEProgramService IS 'Indicates the service(s) being provided to the student by the CTE program.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociationCTEProgramService.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociationCTEProgramService.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociationCTEProgramService.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociationCTEProgramService.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociationCTEProgramService.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociationCTEProgramService.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociationCTEProgramService.CTEProgramServiceDescriptorId IS 'Indicates the service being provided to the student by the CTE program.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociationCTEProgramService.CIPCode IS 'Number and description of the CIP code associated with the student''s CTE program.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociationCTEProgramService.PrimaryIndicator IS 'True if service is a primary service.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociationCTEProgramService.ServiceBeginDate IS 'First date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentCTEProgramAssociationCTEProgramService.ServiceEndDate IS 'Last date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentDemographic] --
COMMENT ON TABLE edfi.StudentDemographic IS 'The demographic information associated to a student.';
COMMENT ON COLUMN edfi.StudentDemographic.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDemographic.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDemographic.CitizenshipStatusDescriptorId IS 'An indicator of whether or not the person is a U.S. citizen.';
COMMENT ON COLUMN edfi.StudentDemographic.EconomicDisadvantageDescriptorId IS 'The indication of an inadequate financial condition of an individual''s family, as determined by family income, number of family members/dependents, participation in public assistance programs, and/or other characteristics considered relevant by federal, state, and local policy.';
COMMENT ON COLUMN edfi.StudentDemographic.GenderIdentity IS 'The student''s gender as last reported to the education organization.';
COMMENT ON COLUMN edfi.StudentDemographic.HispanicLatinoEthnicity IS 'An indication that the individual traces his or her origin or descent to Mexico, Puerto Rico, Cuba, Central, and South America, and other Spanish cultures, regardless of race, as last reported to the education organization. The term "Spanish origin", can be used in addition to "Hispanic or Latino".';
COMMENT ON COLUMN edfi.StudentDemographic.LimitedEnglishProficiencyDescriptorId IS 'An indication that the student has been identified as limited English proficient by the Language Proficiency Assessment Committee (LPAC), or English proficient.';
COMMENT ON COLUMN edfi.StudentDemographic.SexDescriptorId IS 'The student''s birth sex as reported to the education organization.';
COMMENT ON COLUMN edfi.StudentDemographic.SupporterMilitaryConnectionDescriptorId IS 'Military connection of the person/people whom the student is a dependent of.';

-- Extended Properties [edfi].[StudentDemographicAncestryEthnicOrigin] --
COMMENT ON TABLE edfi.StudentDemographicAncestryEthnicOrigin IS 'The original peoples or cultures with which the individual identifies.';
COMMENT ON COLUMN edfi.StudentDemographicAncestryEthnicOrigin.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDemographicAncestryEthnicOrigin.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDemographicAncestryEthnicOrigin.AncestryEthnicOriginDescriptorId IS 'The original peoples or cultures with which the individual identifies.';

-- Extended Properties [edfi].[StudentDemographicDisability] --
COMMENT ON TABLE edfi.StudentDemographicDisability IS 'The disability condition(s) that best describes an individual''s impairment, as determined by evaluation(s) conducted by the education organization.';
COMMENT ON COLUMN edfi.StudentDemographicDisability.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDemographicDisability.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDemographicDisability.DisabilityDescriptorId IS 'A disability category that describes a individual''s impairment.';
COMMENT ON COLUMN edfi.StudentDemographicDisability.DisabilityDeterminationSourceTypeDescriptorId IS 'The source that provided the disability determination.';
COMMENT ON COLUMN edfi.StudentDemographicDisability.DisabilityDiagnosis IS 'A description of the disability diagnosis.';
COMMENT ON COLUMN edfi.StudentDemographicDisability.OrderOfDisability IS 'The order by severity of individual''s disabilities: 1- Primary, 2 -  Secondary, 3 - Tertiary, etc.';

-- Extended Properties [edfi].[StudentDemographicDisabilityDesignation] --
COMMENT ON TABLE edfi.StudentDemographicDisabilityDesignation IS 'Whether the disability is IDEA, Section 504, or other disability designation.';
COMMENT ON COLUMN edfi.StudentDemographicDisabilityDesignation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDemographicDisabilityDesignation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDemographicDisabilityDesignation.DisabilityDescriptorId IS 'A disability category that describes a individual''s impairment.';
COMMENT ON COLUMN edfi.StudentDemographicDisabilityDesignation.DisabilityDesignationDescriptorId IS 'Whether the disability is IDEA, Section 504, or other disability designation.';

-- Extended Properties [edfi].[StudentDemographicIdentificationDocument] --
COMMENT ON TABLE edfi.StudentDemographicIdentificationDocument IS 'Describe the documentation of citizenship.';
COMMENT ON COLUMN edfi.StudentDemographicIdentificationDocument.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDemographicIdentificationDocument.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDemographicIdentificationDocument.IdentificationDocumentUseDescriptorId IS 'The primary function of the document used for establishing identity.';
COMMENT ON COLUMN edfi.StudentDemographicIdentificationDocument.PersonalInformationVerificationDescriptorId IS 'The category of the document relative to its purpose.';
COMMENT ON COLUMN edfi.StudentDemographicIdentificationDocument.DocumentExpirationDate IS 'The day when the document  expires, if null then never expires.';
COMMENT ON COLUMN edfi.StudentDemographicIdentificationDocument.DocumentTitle IS 'The title of the document given by the issuer.';
COMMENT ON COLUMN edfi.StudentDemographicIdentificationDocument.IssuerCountryDescriptorId IS 'Country of origin of the document. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.StudentDemographicIdentificationDocument.IssuerDocumentIdentificationCode IS 'The unique identifier on the issuer''s identification system.';
COMMENT ON COLUMN edfi.StudentDemographicIdentificationDocument.IssuerName IS 'Name of the entity or institution that issued the document.';

-- Extended Properties [edfi].[StudentDemographicLanguage] --
COMMENT ON TABLE edfi.StudentDemographicLanguage IS 'The language(s) the individual uses to communicate. It is strongly recommended that entries use only ISO 639-3 languages codes.';
COMMENT ON COLUMN edfi.StudentDemographicLanguage.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDemographicLanguage.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDemographicLanguage.LanguageDescriptorId IS 'A specification of which written or spoken communication is being used.';

-- Extended Properties [edfi].[StudentDemographicLanguageUse] --
COMMENT ON TABLE edfi.StudentDemographicLanguageUse IS 'A description of how the language is used (e.g. Home Language, Native Language, Spoken Language).';
COMMENT ON COLUMN edfi.StudentDemographicLanguageUse.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDemographicLanguageUse.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDemographicLanguageUse.LanguageDescriptorId IS 'A specification of which written or spoken communication is being used.';
COMMENT ON COLUMN edfi.StudentDemographicLanguageUse.LanguageUseDescriptorId IS 'A description of how the language is used (e.g. Home Language, Native Language, Spoken Language).';

-- Extended Properties [edfi].[StudentDemographicRace] --
COMMENT ON TABLE edfi.StudentDemographicRace IS 'The general racial category which most clearly reflects the individual''s recognition of his or her community or with the which the individual most identifies as last reported to the education organization. The data model allows for multiple entries so that each individual can specify all appropriate races.';
COMMENT ON COLUMN edfi.StudentDemographicRace.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDemographicRace.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDemographicRace.RaceDescriptorId IS 'The general racial category which most clearly reflects the individual''s recognition of his or her community or with the which the individual most identifies as last reported to the education organization. The data model allows for multiple entries so that each individual can specify all appropriate races.';

-- Extended Properties [edfi].[StudentDemographicStudentCharacteristic] --
COMMENT ON TABLE edfi.StudentDemographicStudentCharacteristic IS 'Reflects important characteristics of a student. If a student has a characteristic present, that characteristic is considered true or active for that student. If a characteristic is not present, no assumption is made as to the applicability of the characteristic, but local policy may dictate otherwise.';
COMMENT ON COLUMN edfi.StudentDemographicStudentCharacteristic.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDemographicStudentCharacteristic.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDemographicStudentCharacteristic.StudentCharacteristicDescriptorId IS 'The characteristic designated for the student.';
COMMENT ON COLUMN edfi.StudentDemographicStudentCharacteristic.DesignatedBy IS 'The person, organization, or department that designated the characteristic.';

-- Extended Properties [edfi].[StudentDemographicStudentCharacteristicPeriod] --
COMMENT ON TABLE edfi.StudentDemographicStudentCharacteristicPeriod IS 'The time periods for which characteristic was effective.';
COMMENT ON COLUMN edfi.StudentDemographicStudentCharacteristicPeriod.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDemographicStudentCharacteristicPeriod.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDemographicStudentCharacteristicPeriod.StudentCharacteristicDescriptorId IS 'The characteristic designated for the student.';
COMMENT ON COLUMN edfi.StudentDemographicStudentCharacteristicPeriod.BeginDate IS 'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentDemographicStudentCharacteristicPeriod.EndDate IS 'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentDemographicTribalAffiliation] --
COMMENT ON TABLE edfi.StudentDemographicTribalAffiliation IS 'An American Indian tribe with which the student is affiliated as last reported to the education organization.';
COMMENT ON COLUMN edfi.StudentDemographicTribalAffiliation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDemographicTribalAffiliation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDemographicTribalAffiliation.TribalAffiliationDescriptorId IS 'An American Indian tribe with which the student is affiliated as last reported to the education organization.';

-- Extended Properties [edfi].[StudentDemographicVisa] --
COMMENT ON TABLE edfi.StudentDemographicVisa IS 'An indicator of a non-US citizen''s Visa type.';
COMMENT ON COLUMN edfi.StudentDemographicVisa.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDemographicVisa.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDemographicVisa.VisaDescriptorId IS 'An indicator of a non-US citizen''s Visa type.';

-- Extended Properties [edfi].[StudentDirectory] --
COMMENT ON TABLE edfi.StudentDirectory IS 'The contact information associated to a student.';
COMMENT ON COLUMN edfi.StudentDirectory.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDirectory.StudentUSI IS 'A unique alphanumeric code assigned to a student.';

-- Extended Properties [edfi].[StudentDirectoryAddress] --
COMMENT ON TABLE edfi.StudentDirectoryAddress IS 'The set of elements that describes an address, including the street address, city, state, and ZIP code.';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.ApartmentRoomSuiteNumber IS 'The apartment, room, or suite number of an address.';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.BuildingSiteNumber IS 'The number of the building on the site, if more than one building shares the same address.';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.CongressionalDistrict IS 'The congressional district in which an address is located.';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.CountyFIPSCode IS 'The Federal Information Processing Standards (FIPS) numeric code for the county issued by the National Institute of Standards and Technology (NIST). Counties are considered to be the "first-order subdivisions" of each State and statistically equivalent entity, regardless of their local designations (county, parish, borough, etc.) Counties in different States will have the same code. A unique county number is created when combined with the 2-digit FIPS State Code.';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.DoNotPublishIndicator IS 'An indication that the address should not be published.';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.Latitude IS 'The geographic latitude of the physical address.';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.LocaleDescriptorId IS 'A general geographic indicator that categorizes U.S. territory (e.g., City, Suburban).';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.Longitude IS 'The geographic longitude of the physical address.';
COMMENT ON COLUMN edfi.StudentDirectoryAddress.NameOfCounty IS 'The name of the county, parish, borough, or comparable unit (within a state) in which an address is located.';

-- Extended Properties [edfi].[StudentDirectoryAddressCharacteristic] --
COMMENT ON TABLE edfi.StudentDirectoryAddressCharacteristic IS 'The address characteristic mainly to reflect if Primary and type of communication to be received, e.g.: Primary, Validated, Gets Copy of Report, Discipline Correspondence.';
COMMENT ON COLUMN edfi.StudentDirectoryAddressCharacteristic.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDirectoryAddressCharacteristic.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDirectoryAddressCharacteristic.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.StudentDirectoryAddressCharacteristic.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.StudentDirectoryAddressCharacteristic.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.StudentDirectoryAddressCharacteristic.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.StudentDirectoryAddressCharacteristic.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.StudentDirectoryAddressCharacteristic.AddressCharacteristicDescriptorId IS 'The address characteristic mainly to reflect if Primary and type of communication to be received, e.g.: Primary, Validated, Gets Copy of Report, Discipline Correspondence.';

-- Extended Properties [edfi].[StudentDirectoryAddressPeriod] --
COMMENT ON TABLE edfi.StudentDirectoryAddressPeriod IS 'The time periods for which the address is valid. For physical addresses, the periods in which the person lived at that address.';
COMMENT ON COLUMN edfi.StudentDirectoryAddressPeriod.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDirectoryAddressPeriod.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDirectoryAddressPeriod.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.StudentDirectoryAddressPeriod.City IS 'The name of the city in which an address is located.';
COMMENT ON COLUMN edfi.StudentDirectoryAddressPeriod.PostalCode IS 'The five or nine digit zip code or overseas postal code portion of an address.';
COMMENT ON COLUMN edfi.StudentDirectoryAddressPeriod.StateAbbreviationDescriptorId IS 'The abbreviation for the state (within the United States) or outlying area in which an address is located.';
COMMENT ON COLUMN edfi.StudentDirectoryAddressPeriod.StreetNumberName IS 'The street number and street name or post office box number of an address.';
COMMENT ON COLUMN edfi.StudentDirectoryAddressPeriod.BeginDate IS 'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentDirectoryAddressPeriod.EndDate IS 'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentDirectoryElectronicMail] --
COMMENT ON TABLE edfi.StudentDirectoryElectronicMail IS 'The numbers, letters, and symbols used to identify an electronic mail (e-mail) user within the network to which the individual or organization belongs.';
COMMENT ON COLUMN edfi.StudentDirectoryElectronicMail.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDirectoryElectronicMail.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDirectoryElectronicMail.ElectronicMailAddress IS 'The electronic mail (e-mail) address listed for an individual or organization.';
COMMENT ON COLUMN edfi.StudentDirectoryElectronicMail.ElectronicMailTypeDescriptorId IS 'The type of email listed for an individual or organization. For example: Home/Personal, Work, etc.)';
COMMENT ON COLUMN edfi.StudentDirectoryElectronicMail.DoNotPublishIndicator IS 'An indication that the electronic email address should not be published.';
COMMENT ON COLUMN edfi.StudentDirectoryElectronicMail.PrimaryEmailAddressIndicator IS 'An indication that the electronic mail address should be used as the principal electronic mail address for an individual or organization.';

-- Extended Properties [edfi].[StudentDirectoryInternationalAddress] --
COMMENT ON TABLE edfi.StudentDirectoryInternationalAddress IS 'The set of elements that describes an international address.';
COMMENT ON COLUMN edfi.StudentDirectoryInternationalAddress.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDirectoryInternationalAddress.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDirectoryInternationalAddress.AddressTypeDescriptorId IS 'The type of address listed for an individual or organization. (For example:  Physical Address, Mailing Address, Home Address, etc.)';
COMMENT ON COLUMN edfi.StudentDirectoryInternationalAddress.AddressLine1 IS 'The first line of the address.';
COMMENT ON COLUMN edfi.StudentDirectoryInternationalAddress.AddressLine2 IS 'The second line of the address.';
COMMENT ON COLUMN edfi.StudentDirectoryInternationalAddress.AddressLine3 IS 'The third line of the address.';
COMMENT ON COLUMN edfi.StudentDirectoryInternationalAddress.AddressLine4 IS 'The fourth line of the address.';
COMMENT ON COLUMN edfi.StudentDirectoryInternationalAddress.BeginDate IS 'The first date the address is valid. For physical addresses, the date the individual moved to that address.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentDirectoryInternationalAddress.CountryDescriptorId IS 'The name of the country. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.StudentDirectoryInternationalAddress.EndDate IS 'The last date the address is valid. For physical addresses, the date the individual moved from that address.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentDirectoryInternationalAddress.Latitude IS 'The geographic latitude of the physical address.';
COMMENT ON COLUMN edfi.StudentDirectoryInternationalAddress.Longitude IS 'The geographic longitude of the physical address.';

-- Extended Properties [edfi].[StudentDirectoryTelephone] --
COMMENT ON TABLE edfi.StudentDirectoryTelephone IS 'The 10-digit telephone number, including the area code, for the person.';
COMMENT ON COLUMN edfi.StudentDirectoryTelephone.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentDirectoryTelephone.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDirectoryTelephone.TelephoneNumber IS 'The telephone number including the area code, and extension, if applicable.';
COMMENT ON COLUMN edfi.StudentDirectoryTelephone.TelephoneNumberTypeDescriptorId IS 'The type of communication number listed for an individual or organization.';
COMMENT ON COLUMN edfi.StudentDirectoryTelephone.DoNotPublishIndicator IS 'An indication that the telephone number should not be published.';
COMMENT ON COLUMN edfi.StudentDirectoryTelephone.OrderOfPriority IS 'The order of priority assigned to telephone numbers to define which number to attempt first, second, etc.';
COMMENT ON COLUMN edfi.StudentDirectoryTelephone.TextMessageCapabilityIndicator IS 'An indication that the telephone number is technically capable of sending and receiving Short Message Service (SMS) text messages.';

-- Extended Properties [edfi].[StudentDisciplineIncidentBehaviorAssociation] --
COMMENT ON TABLE edfi.StudentDisciplineIncidentBehaviorAssociation IS 'This association describes the behavior of students involved in a discipline incident.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentBehaviorAssociation.BehaviorDescriptorId IS 'Describes behavior by category.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentBehaviorAssociation.IncidentIdentifier IS 'A locally assigned unique identifier (within the school or school district) to identify each specific DisciplineIncident or occurrence. The same identifier should be used to document the entire discipline incident even if it included multiple offenses and multiple offenders.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentBehaviorAssociation.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentBehaviorAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentBehaviorAssociation.BehaviorDetailedDescription IS 'Specifies a more granular level of detail of a behavior involved in the incident.';

-- Extended Properties [edfi].[StudentDisciplineIncidentBehaviorAssociationDisciplineIn_ae6a21] --
COMMENT ON TABLE edfi.StudentDisciplineIncidentBehaviorAssociationDisciplineIn_ae6a21 IS 'The role or type of participation of a student in a discipline incident.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentBehaviorAssociationDisciplineIn_ae6a21.BehaviorDescriptorId IS 'Describes behavior by category.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentBehaviorAssociationDisciplineIn_ae6a21.IncidentIdentifier IS 'A locally assigned unique identifier (within the school or school district) to identify each specific DisciplineIncident or occurrence. The same identifier should be used to document the entire discipline incident even if it included multiple offenses and multiple offenders.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentBehaviorAssociationDisciplineIn_ae6a21.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentBehaviorAssociationDisciplineIn_ae6a21.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentBehaviorAssociationDisciplineIn_ae6a21.DisciplineIncidentParticipationCodeDescriptorId IS 'The role or type of participation of a student in a discipline incident.';

-- Extended Properties [edfi].[StudentDisciplineIncidentBehaviorAssociationWeapon] --
COMMENT ON TABLE edfi.StudentDisciplineIncidentBehaviorAssociationWeapon IS 'Identifies the type(s) of weapon used by the student during a discipline incident. The Federal Gun-Free Schools Act requires states to report the number of students expelled for bringing firearms to school by type of firearm.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentBehaviorAssociationWeapon.BehaviorDescriptorId IS 'Describes behavior by category.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentBehaviorAssociationWeapon.IncidentIdentifier IS 'A locally assigned unique identifier (within the school or school district) to identify each specific DisciplineIncident or occurrence. The same identifier should be used to document the entire discipline incident even if it included multiple offenses and multiple offenders.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentBehaviorAssociationWeapon.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentBehaviorAssociationWeapon.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentBehaviorAssociationWeapon.WeaponDescriptorId IS 'Identifies the type(s) of weapon used by the student during a discipline incident. The Federal Gun-Free Schools Act requires states to report the number of students expelled for bringing firearms to school by type of firearm.';

-- Extended Properties [edfi].[StudentDisciplineIncidentNonOffenderAssociation] --
COMMENT ON TABLE edfi.StudentDisciplineIncidentNonOffenderAssociation IS 'This association indicates those students who were involved and not perpetrators for a discipline incident.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentNonOffenderAssociation.IncidentIdentifier IS 'A locally assigned unique identifier (within the school or school district) to identify each specific DisciplineIncident or occurrence. The same identifier should be used to document the entire discipline incident even if it included multiple offenses and multiple offenders.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentNonOffenderAssociation.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentNonOffenderAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';

-- Extended Properties [edfi].[StudentDisciplineIncidentNonOffenderAssociationDisciplin_4c979a] --
COMMENT ON TABLE edfi.StudentDisciplineIncidentNonOffenderAssociationDisciplin_4c979a IS 'The role or type of participation of a student in a discipline incident.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentNonOffenderAssociationDisciplin_4c979a.IncidentIdentifier IS 'A locally assigned unique identifier (within the school or school district) to identify each specific DisciplineIncident or occurrence. The same identifier should be used to document the entire discipline incident even if it included multiple offenses and multiple offenders.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentNonOffenderAssociationDisciplin_4c979a.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentNonOffenderAssociationDisciplin_4c979a.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentDisciplineIncidentNonOffenderAssociationDisciplin_4c979a.DisciplineIncidentParticipationCodeDescriptorId IS 'The role or type of participation of a student in a discipline incident.';

-- Extended Properties [edfi].[StudentEducationOrganizationAssessmentAccommodation] --
COMMENT ON TABLE edfi.StudentEducationOrganizationAssessmentAccommodation IS 'The accommodation(s) required or expected for administering assessments as determined by the education organization.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssessmentAccommodation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssessmentAccommodation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';

-- Extended Properties [edfi].[StudentEducationOrganizationAssessmentAccommodationGener_d1d10a] --
COMMENT ON TABLE edfi.StudentEducationOrganizationAssessmentAccommodationGener_d1d10a IS 'The special variation(s) to be used in how assessments (in general) are presented, how it is administered, or how the test taker is allowed to respond. This generally refers to changes that do not substantially alter what the examination measures. The proper use of accommodations does not substantially change academic level or performance criteria.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssessmentAccommodationGener_d1d10a.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssessmentAccommodationGener_d1d10a.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssessmentAccommodationGener_d1d10a.AccommodationDescriptorId IS 'The special variation(s) to be used in how assessments (in general) are presented, how it is administered, or how the test taker is allowed to respond. This generally refers to changes that do not substantially alter what the examination measures. The proper use of accommodations does not substantially change academic level or performance criteria.';

-- Extended Properties [edfi].[StudentEducationOrganizationAssociation] --
COMMENT ON TABLE edfi.StudentEducationOrganizationAssociation IS 'This association represents student information as reported in the context of the student''s relationship to the education organization. Enrollment relationship semantics are covered by StudentSchoolAssociation.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociation.BarrierToInternetAccessInResidenceDescriptorId IS 'An indication of the barrier to having internet access in the student’s primary place of residence.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociation.InternetAccessInResidence IS 'An indication of whether the student is able to access the internet in their primary place of residence.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociation.InternetAccessTypeInResidenceDescriptorId IS 'The primary type of internet service used in the student’s primary place of residence.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociation.InternetPerformanceInResidenceDescriptorId IS 'An indication of whether the student can complete the full range of learning activities, including video streaming and assignment upload, without interruptions caused by poor internet performance in their primary place of residence.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociation.LoginId IS 'The login ID for the user; used for security access control interface.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociation.PrimaryLearningDeviceAccessDescriptorId IS 'An indication of whether the primary learning device is shared or not shared with another individual.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociation.PrimaryLearningDeviceAwayFromSchoolDescriptorId IS 'The type of device the student uses most often to complete learning activities away from school.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociation.PrimaryLearningDeviceProviderDescriptorId IS 'The provider of the primary learning device.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociation.ProfileThumbnail IS 'Locator reference for the student photo. The specification for that reference is left to local definition.';

-- Extended Properties [edfi].[StudentEducationOrganizationAssociationCohortYear] --
COMMENT ON TABLE edfi.StudentEducationOrganizationAssociationCohortYear IS 'The type and year of a cohort (e.g., 9th grade) the student belongs to as determined by the year that student entered a specific grade.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationCohortYear.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationCohortYear.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationCohortYear.CohortYearTypeDescriptorId IS 'The type of cohort year (9th grade, graduation).';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationCohortYear.SchoolYear IS 'The school year associated with the cohort; for example, the intended school year of graduation.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationCohortYear.TermDescriptorId IS 'The term associated with the cohort year; for example, the intended term of graduation.';

-- Extended Properties [edfi].[StudentEducationOrganizationAssociationDisplacedStudent] --
COMMENT ON TABLE edfi.StudentEducationOrganizationAssociationDisplacedStudent IS 'Information about student who was enrolled, or eligible for enrollment, but has temporarily or permanently enrolled in another school or district because of a crisis-related disruption in educational services.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationDisplacedStudent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationDisplacedStudent.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationDisplacedStudent.CrisisEventName IS 'The name of the crisis event that occurred. If there is no generally accepted name for this crisis event, the suggested format: Location + Crisis type + Year.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationDisplacedStudent.CrisisHomelessnessIndicator IS 'Any student considered homeless (defined by the McKinney-Vento Homeless Education Assistance Act as lacking a fixed, regular, and adequate nighttime residence) as a result of the crisis event.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationDisplacedStudent.DisplacedStudentEndDate IS 'The date marking the end of the period during which a student is considered displaced due to a crisis event.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationDisplacedStudent.DisplacedStudentStartDate IS 'The date on which a student is officially identified as displaced due to a crisis event.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationDisplacedStudent.DisplacedStudentStatusDescriptorId IS 'Indicates whether a student has been displaced as a result of a crisis event.';

-- Extended Properties [edfi].[StudentEducationOrganizationAssociationStudentIndicator] --
COMMENT ON TABLE edfi.StudentEducationOrganizationAssociationStudentIndicator IS 'An indicator or metric computed for the student (e.g., at risk).';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationStudentIndicator.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationStudentIndicator.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationStudentIndicator.IndicatorName IS 'The name of the indicator or metric.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationStudentIndicator.DesignatedBy IS 'The person, organization, or department that designated the program association.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationStudentIndicator.Indicator IS 'The value of the indicator or metric.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationStudentIndicator.IndicatorGroup IS 'The name for a group of indicators.';

-- Extended Properties [edfi].[StudentEducationOrganizationAssociationStudentIndicatorPeriod] --
COMMENT ON TABLE edfi.StudentEducationOrganizationAssociationStudentIndicatorPeriod IS 'The time periods for which the indicator was effective.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationStudentIndicatorPeriod.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationStudentIndicatorPeriod.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationStudentIndicatorPeriod.IndicatorName IS 'The name of the indicator or metric.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationStudentIndicatorPeriod.BeginDate IS 'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationAssociationStudentIndicatorPeriod.EndDate IS 'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentEducationOrganizationResponsibilityAssociation] --
COMMENT ON TABLE edfi.StudentEducationOrganizationResponsibilityAssociation IS 'This association indicates a relationship between a student and an education organization other than an enrollment relationship, and generally indicating some kind of responsibility of the education organization for the student. Enrollment relationship semantics are covered by StudentSchoolAssociation.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationResponsibilityAssociation.BeginDate IS 'Month, day, and year of the start date of an education organization''s responsibility for a student.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationResponsibilityAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationResponsibilityAssociation.ResponsibilityDescriptorId IS 'The type of responsibility that the responsible education organization has for the student (for example, accountability, residency, funding).';
COMMENT ON COLUMN edfi.StudentEducationOrganizationResponsibilityAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationResponsibilityAssociation.EndDate IS 'Month, day, and year of the end date of an education organization''s responsibility for a student.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentEducationOrganizationResponsibilityAssociation.ResponsibleEducationOrganizationId IS 'The identifier assigned to an education organization.';

-- Extended Properties [edfi].[StudentGradebookEntry] --
COMMENT ON TABLE edfi.StudentGradebookEntry IS 'This entity holds a student''s grade or competency level for a gradebook entry.';
COMMENT ON COLUMN edfi.StudentGradebookEntry.GradebookEntryIdentifier IS 'A unique number or alphanumeric code assigned to a gradebook entry by the source system.';
COMMENT ON COLUMN edfi.StudentGradebookEntry.Namespace IS 'Namespace URI for the source of the gradebook entry.';
COMMENT ON COLUMN edfi.StudentGradebookEntry.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentGradebookEntry.AssignmentLateStatusDescriptorId IS 'Status of whether the assignment was submitted after the due date and/or marked as.';
COMMENT ON COLUMN edfi.StudentGradebookEntry.AssignmentPassed IS 'Indication of whether the assignment was passed or not.';
COMMENT ON COLUMN edfi.StudentGradebookEntry.CompetencyLevelDescriptorId IS 'The competency level assessed for the student for the referenced learning objective.';
COMMENT ON COLUMN edfi.StudentGradebookEntry.DateCompleted IS 'The date that the assignment was completed.';
COMMENT ON COLUMN edfi.StudentGradebookEntry.DateFulfilled IS 'The date an assignment was turned in or the date of an assessment.';
COMMENT ON COLUMN edfi.StudentGradebookEntry.DiagnosticStatement IS 'A statement provided by the teacher that provides information in addition to the grade or assessment score.';
COMMENT ON COLUMN edfi.StudentGradebookEntry.LetterGradeEarned IS 'A final or interim (grading period) indicator of student performance in a class as submitted by the instructor.';
COMMENT ON COLUMN edfi.StudentGradebookEntry.NumericGradeEarned IS 'A final or interim (grading period) indicator of student performance in a class as submitted by the instructor.';
COMMENT ON COLUMN edfi.StudentGradebookEntry.PointsEarned IS 'The points earned for the submission. With extra credit, the points earned may exceed the max points.';
COMMENT ON COLUMN edfi.StudentGradebookEntry.SubmissionStatusDescriptorId IS 'The status of the student''s submission.';
COMMENT ON COLUMN edfi.StudentGradebookEntry.TimeFulfilled IS 'The time an assignment was turned in on the date fulfilled.';

-- Extended Properties [edfi].[StudentGraduationPlan] --
COMMENT ON TABLE edfi.StudentGraduationPlan IS 'This entity links a student to a GraduationPlan and records the student’s plan for a school year, including its designation, effective dates, finalization, narrative, meetings, choices, and goals.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.PlanBeginDate IS 'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.SchoolYear IS 'The school year in which the plan is active.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.FinalizedDate IS 'Date the plan was finalized. A plan without a FinalizedDate is not yet final.Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.PlanDesignationDescriptorId IS 'Whether this is the student''s Primary or an Alternative plan.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.PlanEndDate IS 'Last date on which the plan is active (inclusive). When a plan is amended, the prior record is ended by setting its PlanEndDate to the day before the new record''s PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.PlanName IS 'Human-readable name of the plan.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.PlanNarrative IS 'Free-text narrative for the plan.';

-- Extended Properties [edfi].[StudentGraduationPlanChoice] --
COMMENT ON TABLE edfi.StudentGraduationPlanChoice IS 'Structured selections in the plan; at least one is required.';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.PlanBeginDate IS 'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.SchoolYear IS 'The school year in which the plan is active.';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.PlanChoiceName IS 'The selected or recommended value (e.g., Health Science, Sports Medicine, Four-Year College).';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.PlanChoiceTypeDescriptorId IS 'Kind of choice (Career Cluster, Major, Post-secondary Plan, Academy, …).';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.ChoiceStatusDescriptorId IS 'The status of the choice (e.g., selected, recommended, completed).';

-- Extended Properties [edfi].[StudentGraduationPlanGoal] --
COMMENT ON TABLE edfi.StudentGraduationPlanGoal IS 'Student goal statements.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.PlanBeginDate IS 'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.SchoolYear IS 'The school year in which the plan is active.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.GoalIdentifier IS 'Identifier for the goal within the plan. Allows more than one goal of the same type.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.GoalDetails IS 'The goal statement (e.g., Veterinarian).';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.PlanGoalTypeDescriptorId IS 'Career, academic, or post-secondary goal.';

-- Extended Properties [edfi].[StudentGraduationPlanGoalAchievementPeriodPeriod] --
COMMENT ON TABLE edfi.StudentGraduationPlanGoalAchievementPeriodPeriod IS 'The time period for which the goal is applicable or effective, with BeginDate (required) and EndDate (optional).';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriodPeriod.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriodPeriod.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriodPeriod.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriodPeriod.PlanBeginDate IS 'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriodPeriod.SchoolYear IS 'The school year in which the plan is active.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriodPeriod.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriodPeriod.GoalIdentifier IS 'Identifier for the goal within the plan. Allows more than one goal of the same type.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriodPeriod.BeginDate IS 'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriodPeriod.EndDate IS 'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentGraduationPlanMeeting] --
COMMENT ON TABLE edfi.StudentGraduationPlanMeeting IS 'Meetings about the plan.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.PlanBeginDate IS 'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.SchoolYear IS 'The school year in which the plan is active.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.MeetingDate IS 'Date the meeting occurred.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.MeetingTypeDescriptorId IS 'Type of meeting (initial planning, review, amendment, finalization).';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.MeetingNarrative IS 'Narrative notes about the meeting.';

-- Extended Properties [edfi].[StudentGraduationPlanMeetingParticipant] --
COMMENT ON TABLE edfi.StudentGraduationPlanMeetingParticipant IS 'Who took part in the meeting.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.PlanBeginDate IS 'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.SchoolYear IS 'The school year in which the plan is active.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.MeetingDate IS 'Date the meeting occurred.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.MeetingTypeDescriptorId IS 'Type of meeting (initial planning, review, amendment, finalization).';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.ParticipantTypeDescriptorId IS 'Role of the participant (e.g., Parent/Step-Parent/Guardian, Other Representative, Counselor, Student).';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.ParticipationMethodDescriptorId IS 'How the participant took part in the meeting (e.g., In Person, Phone, Video Conference).';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';

-- Extended Properties [edfi].[StudentHealth] --
COMMENT ON TABLE edfi.StudentHealth IS 'This entity stores the student health records.';
COMMENT ON COLUMN edfi.StudentHealth.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentHealth.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentHealth.AsOfDate IS 'Date of last update of the student''s health record.';
COMMENT ON COLUMN edfi.StudentHealth.NonMedicalImmunizationExemptionDate IS 'The year, month and day of the nonmedical exemption from vaccination claimed by the student''s parent or guardian.';
COMMENT ON COLUMN edfi.StudentHealth.NonMedicalImmunizationExemptionDescriptorId IS 'The type of nonmedical exemption from vaccination claimed by the student''s parent or guardian.';

-- Extended Properties [edfi].[StudentHealthAdditionalImmunization] --
COMMENT ON TABLE edfi.StudentHealthAdditionalImmunization IS 'A record of additional immunizations satisfactorily received and reported.';
COMMENT ON COLUMN edfi.StudentHealthAdditionalImmunization.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentHealthAdditionalImmunization.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentHealthAdditionalImmunization.ImmunizationName IS 'The name of the immunization that the student has received.';

-- Extended Properties [edfi].[StudentHealthAdditionalImmunizationDate] --
COMMENT ON TABLE edfi.StudentHealthAdditionalImmunizationDate IS 'The year, month and day of the related additional immunization.';
COMMENT ON COLUMN edfi.StudentHealthAdditionalImmunizationDate.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentHealthAdditionalImmunizationDate.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentHealthAdditionalImmunizationDate.ImmunizationName IS 'The name of the immunization that the student has received.';
COMMENT ON COLUMN edfi.StudentHealthAdditionalImmunizationDate.ImmunizationDate IS 'The year, month and day of the related additional immunization.';

-- Extended Properties [edfi].[StudentHealthRequiredImmunization] --
COMMENT ON TABLE edfi.StudentHealthRequiredImmunization IS 'A record of the immunizations satisfactorily  received for those recommended to protect the student against vaccine-preventable diseases.';
COMMENT ON COLUMN edfi.StudentHealthRequiredImmunization.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentHealthRequiredImmunization.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentHealthRequiredImmunization.ImmunizationTypeDescriptorId IS 'An indication of the type of immunization that the student has received.';
COMMENT ON COLUMN edfi.StudentHealthRequiredImmunization.MedicalExemption IS 'The medical condition identified by a physician that contraindicates the vaccine.';
COMMENT ON COLUMN edfi.StudentHealthRequiredImmunization.MedicalExemptionDate IS 'The year, month, and day of the medical exemption by a physician.';

-- Extended Properties [edfi].[StudentHealthRequiredImmunizationDate] --
COMMENT ON TABLE edfi.StudentHealthRequiredImmunizationDate IS 'The year, month and day of the related required immunization.';
COMMENT ON COLUMN edfi.StudentHealthRequiredImmunizationDate.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentHealthRequiredImmunizationDate.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentHealthRequiredImmunizationDate.ImmunizationTypeDescriptorId IS 'An indication of the type of immunization that the student has received.';
COMMENT ON COLUMN edfi.StudentHealthRequiredImmunizationDate.ImmunizationDate IS 'The year, month and day of the related required immunization.';

-- Extended Properties [edfi].[StudentHomelessProgramAssociation] --
COMMENT ON TABLE edfi.StudentHomelessProgramAssociation IS 'This association represents the McKinney-Vento Homeless Program program(s) that a student participates in or from which the student receives services. The association is a subclass of the GeneralStudentProgramAssociation specifically designed for homeless programs.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociation.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociation.AwaitingFosterCare IS 'State defined definition for awaiting foster care.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociation.HomelessPrimaryNighttimeResidenceDescriptorId IS 'The primary nighttime residence of the student at the time the student is identified as homeless.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociation.HomelessUnaccompaniedYouth IS 'A homeless unaccompanied youth is a youth who is not in the physical custody of a parent or guardian and who fits the McKinney-Vento definition of homeless. Students must be both unaccompanied and homeless to be included as an unaccompanied homeless youth.';

-- Extended Properties [edfi].[StudentHomelessProgramAssociationHomelessProgramService] --
COMMENT ON TABLE edfi.StudentHomelessProgramAssociationHomelessProgramService IS 'Indicates the service(s) being provided to the student by the homeless program.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociationHomelessProgramService.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociationHomelessProgramService.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociationHomelessProgramService.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociationHomelessProgramService.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociationHomelessProgramService.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociationHomelessProgramService.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociationHomelessProgramService.HomelessProgramServiceDescriptorId IS 'Indicates the service being provided to the student by the homeless program.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociationHomelessProgramService.PrimaryIndicator IS 'True if service is a primary service.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociationHomelessProgramService.ServiceBeginDate IS 'First date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentHomelessProgramAssociationHomelessProgramService.ServiceEndDate IS 'Last date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentIdentificationCode] --
COMMENT ON TABLE edfi.StudentIdentificationCode IS 'This entity holds different identity codes for a student';
COMMENT ON COLUMN edfi.StudentIdentificationCode.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIdentificationCode.StudentIdentificationSystemDescriptorId IS 'A coding scheme that is used for identification and record-keeping purposes by schools, LEAs, SEAs, or other agencies refer to a student.';
COMMENT ON COLUMN edfi.StudentIdentificationCode.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIdentificationCode.AssigningOrganizationIdentificationCode IS 'the organization code or name assigning the IdentificationCode.';
COMMENT ON COLUMN edfi.StudentIdentificationCode.IdentificationCode IS 'A unique number or alphanumeric code assigned to an individual by a school, LEA, SEA, or other agency.';

-- Extended Properties [edfi].[StudentIdentificationSystemDescriptor] --
COMMENT ON TABLE edfi.StudentIdentificationSystemDescriptor IS 'This descriptor defines the originating record system and code that is used for record-keeping purposes of the student.';
COMMENT ON COLUMN edfi.StudentIdentificationSystemDescriptor.StudentIdentificationSystemDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[StudentIEP] --
COMMENT ON TABLE edfi.StudentIEP IS 'EARLY ACCESS: This entity represents an Individualized Education Program (IEP) for a student receiving special education services. The IEP is a legally required document that outlines a student''s special education services.';
COMMENT ON COLUMN edfi.StudentIEP.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEP.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEP.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEP.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEP.IEPAmendedDate IS 'The date when the IEP was last amended, if any. When amended, a new StudentIEP should be created with the amended data recorded. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEP.IEPBeginDate IS 'The projected date for the beginning of special education and related services. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEP.IEPEndDate IS 'The effective end date of the IEP. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEP.IEPStatusDescriptorId IS 'The current status of the IEP.';
COMMENT ON COLUMN edfi.StudentIEP.MedicallyFragile IS 'Indicates whether the student receiving special education and related services is: 1) in the age range of birth to 22 years, and 2) has a serious, ongoing illness or a chronic condition that has lasted or is anticipated to last at least 12 or more months or has required at least one month of hospitalization, and that requires daily, ongoing medical treatments and monitoring by appropriately trained personnel which may include parents or other family members, and 3) requires the routine use of medical device or of assistive technology to compensate for the loss of usefulness of a body function needed to participate in activities of daily living, and 4) lives with ongoing threat to his or her continued well-being. Aligns with federal requirements.';
COMMENT ON COLUMN edfi.StudentIEP.MultiplyDisabled IS 'Indicates whether the student receiving special education and related services has been designated as multiply disabled by the admission, review, and dismissal committee as aligned with federal requirements.';
COMMENT ON COLUMN edfi.StudentIEP.ReasonExitedDescriptorId IS 'The reason why a person stops receiving special education services.';
COMMENT ON COLUMN edfi.StudentIEP.SchoolHoursPerWeek IS 'Indicate the total number of hours of instructional time per week for the school that the student attends.';
COMMENT ON COLUMN edfi.StudentIEP.SpecialEducationHoursPerWeek IS 'Indicates the total number of hours of time per week specific to special education related services.';
COMMENT ON COLUMN edfi.StudentIEP.SpecialEducationSettingDescriptorId IS 'The major instructional setting (more than 50 percent of a student''s special education program).';

-- Extended Properties [edfi].[StudentIEPAccommodation] --
COMMENT ON TABLE edfi.StudentIEPAccommodation IS 'The special variation(s) to be used in how various services (in general) are presented, how they are administered, or how the student is allowed to respond. This generally refers to changes that do not substantially alter the content that the service renders. The proper use of accommodations does not substantially change academic level or performance criteria.';
COMMENT ON COLUMN edfi.StudentIEPAccommodation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEPAccommodation.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPAccommodation.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPAccommodation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEPAccommodation.AccommodationDescriptorId IS 'The special variation(s) to be used in how various services (in general) are presented, how they are administered, or how the student is allowed to respond. This generally refers to changes that do not substantially alter the content that the service renders. The proper use of accommodations does not substantially change academic level or performance criteria.';

-- Extended Properties [edfi].[StudentIEPDisability] --
COMMENT ON TABLE edfi.StudentIEPDisability IS 'The disability condition(s) that best describes an individual''s impairment, as determined by evaluation(s) conducted by the education organization.';
COMMENT ON COLUMN edfi.StudentIEPDisability.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEPDisability.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPDisability.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPDisability.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEPDisability.DisabilityDescriptorId IS 'A disability category that describes a individual''s impairment.';
COMMENT ON COLUMN edfi.StudentIEPDisability.DisabilityDeterminationSourceTypeDescriptorId IS 'The source that provided the disability determination.';
COMMENT ON COLUMN edfi.StudentIEPDisability.DisabilityDiagnosis IS 'A description of the disability diagnosis.';
COMMENT ON COLUMN edfi.StudentIEPDisability.OrderOfDisability IS 'The order by severity of individual''s disabilities: 1- Primary, 2 -  Secondary, 3 - Tertiary, etc.';

-- Extended Properties [edfi].[StudentIEPDisabilityDesignation] --
COMMENT ON TABLE edfi.StudentIEPDisabilityDesignation IS 'Whether the disability is IDEA, Section 504, or other disability designation.';
COMMENT ON COLUMN edfi.StudentIEPDisabilityDesignation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEPDisabilityDesignation.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPDisabilityDesignation.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPDisabilityDesignation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEPDisabilityDesignation.DisabilityDescriptorId IS 'A disability category that describes a individual''s impairment.';
COMMENT ON COLUMN edfi.StudentIEPDisabilityDesignation.DisabilityDesignationDescriptorId IS 'Whether the disability is IDEA, Section 504, or other disability designation.';

-- Extended Properties [edfi].[StudentIEPGoal] --
COMMENT ON TABLE edfi.StudentIEPGoal IS 'EARLY ACCESS: A goal prescribed to a student as part of their Individual Education Program (IEP).';
COMMENT ON COLUMN edfi.StudentIEPGoal.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEPGoal.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPGoal.IEPGoalIdentifier IS 'A unique identifier assigned by the provider of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPGoal.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPGoal.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEPGoal.IEPGoalDetails IS 'Instructions or other details specific to the student and/or provider for achieving the stated goal.';
COMMENT ON COLUMN edfi.StudentIEPGoal.IEPGoalTypeDescriptorId IS 'A focused goal prescribed as part of the IEP. Examples include Academic Goal, Behavioral Goal, Attendance Goal.';

-- Extended Properties [edfi].[StudentIEPGoalAchievementPeriod] --
COMMENT ON TABLE edfi.StudentIEPGoalAchievementPeriod IS 'The time period for which the goal is applicable or effective.';
COMMENT ON COLUMN edfi.StudentIEPGoalAchievementPeriod.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEPGoalAchievementPeriod.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPGoalAchievementPeriod.IEPGoalIdentifier IS 'A unique identifier assigned by the provider of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPGoalAchievementPeriod.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPGoalAchievementPeriod.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEPGoalAchievementPeriod.BeginDate IS 'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPGoalAchievementPeriod.EndDate IS 'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentIEPGoalIDEAEvent] --
COMMENT ON TABLE edfi.StudentIEPGoalIDEAEvent IS 'A reference to one or more IDEA events associated with a student.';
COMMENT ON COLUMN edfi.StudentIEPGoalIDEAEvent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEPGoalIDEAEvent.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPGoalIDEAEvent.IEPGoalIdentifier IS 'A unique identifier assigned by the provider of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPGoalIDEAEvent.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPGoalIDEAEvent.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEPGoalIDEAEvent.IDEAEventIdentifier IS '	A unique identifier for the event record as assigned by the provider of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPGoalIDEAEvent.IDEAEventTypeDescriptorId IS 'The specific legal step, procedure, or standard event milestone captured as part of IDEA compliance requirements.';

-- Extended Properties [edfi].[StudentIEPIDEAEvent] --
COMMENT ON TABLE edfi.StudentIEPIDEAEvent IS 'A reference to the IDEA events associated with the student''s IEP.';
COMMENT ON COLUMN edfi.StudentIEPIDEAEvent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEPIDEAEvent.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPIDEAEvent.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPIDEAEvent.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEPIDEAEvent.IDEAEventIdentifier IS '	A unique identifier for the event record as assigned by the provider of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPIDEAEvent.IDEAEventTypeDescriptorId IS 'The specific legal step, procedure, or standard event milestone captured as part of IDEA compliance requirements.';

-- Extended Properties [edfi].[StudentIEPResponsibleContactAssociation] --
COMMENT ON TABLE edfi.StudentIEPResponsibleContactAssociation IS 'EARLY ACCESS: This association relates a contact to a student''s Individualized Education Program (IEP) and identifies the responsibility the contact has for the student, effective beginning on a specific date.';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.ContactResponsibilityBeginDate IS 'The date on which the specific contact responsibility for the student IEP becomes effective. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.ContactResponsibilityDescriptorId IS 'Defines the type of responsibility a contact has for a specific student IEP. Examples include: IDEA Parent';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.ContactResponsibilityEndDate IS 'The date on which the specific contact responsibility for the student IEP ends. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentIEPServiceDelivery] --
COMMENT ON TABLE edfi.StudentIEPServiceDelivery IS 'EARLY ACCESS: Services delivered to a student as prescribed by their Individual Education Program (IEP).';
COMMENT ON COLUMN edfi.StudentIEPServiceDelivery.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEPServiceDelivery.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPServiceDelivery.IEPServiceDeliveryIdentifier IS 'A unique identifier assigned by the provider of IEP services for the delivery record.';
COMMENT ON COLUMN edfi.StudentIEPServiceDelivery.ServiceDeliveryDate IS 'The date when prescribed services were delivered for a student.';
COMMENT ON COLUMN edfi.StudentIEPServiceDelivery.ServiceDeliveryDescriptorId IS 'The type of services delivered to the student.';
COMMENT ON COLUMN edfi.StudentIEPServiceDelivery.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPServiceDelivery.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEPServiceDelivery.ServicePrescriptionDate IS 'The date the service was prescribed.';
COMMENT ON COLUMN edfi.StudentIEPServiceDelivery.ServicePrescriptionDescriptorId IS 'The type of service prescribed. Examples include: Auditory Specialist, Vocational Therapy.';

-- Extended Properties [edfi].[StudentIEPServiceDeliveryIDEAEvent] --
COMMENT ON TABLE edfi.StudentIEPServiceDeliveryIDEAEvent IS 'A reference to one or more student IDEA events.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryIDEAEvent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryIDEAEvent.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryIDEAEvent.IEPServiceDeliveryIdentifier IS 'A unique identifier assigned by the provider of IEP services for the delivery record.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryIDEAEvent.ServiceDeliveryDate IS 'The date when prescribed services were delivered for a student.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryIDEAEvent.ServiceDeliveryDescriptorId IS 'The type of services delivered to the student.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryIDEAEvent.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryIDEAEvent.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryIDEAEvent.IDEAEventIdentifier IS '	A unique identifier for the event record as assigned by the provider of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryIDEAEvent.IDEAEventTypeDescriptorId IS 'The specific legal step, procedure, or standard event milestone captured as part of IDEA compliance requirements.';

-- Extended Properties [edfi].[StudentIEPServiceDeliveryProvider] --
COMMENT ON TABLE edfi.StudentIEPServiceDeliveryProvider IS 'The service provider that delivered the prescribed service to the student.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryProvider.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryProvider.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryProvider.IEPServiceDeliveryIdentifier IS 'A unique identifier assigned by the provider of IEP services for the delivery record.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryProvider.ServiceDeliveryDate IS 'The date when prescribed services were delivered for a student.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryProvider.ServiceDeliveryDescriptorId IS 'The type of services delivered to the student.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryProvider.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryProvider.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryProvider.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryProvider.LastSurname IS 'The name borne in common by members of a family.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryProvider.MiddleName IS 'A secondary name given to an individual at birth, baptism, or during another naming ceremony.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryProvider.PrimaryProvider IS 'Indicates that this provider was the Primary Service Provider.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryProvider.ProviderCode IS 'A code assigned to the service provider.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryProvider.ServiceProviderTypeDescriptorId IS 'Indicates service provider type, including specialist, internal staff, external staff, etc.';
COMMENT ON COLUMN edfi.StudentIEPServiceDeliveryProvider.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';

-- Extended Properties [edfi].[StudentIEPServicePrescription] --
COMMENT ON TABLE edfi.StudentIEPServicePrescription IS 'EARLY ACCESS: The service prescribed to a student as part of their Individual Education Program (IEP).';
COMMENT ON COLUMN edfi.StudentIEPServicePrescription.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescription.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescription.ServicePrescriptionDate IS 'The date the service was prescribed.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescription.ServicePrescriptionDescriptorId IS 'The type of service prescribed. Examples include: Auditory Specialist, Vocational Therapy.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescription.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescription.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescription.BeginDate IS 'The effective date when service is to begin. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescription.Duration IS 'The length of time for the prescribed service in minutes.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescription.DurationIntervalDescriptorId IS 'How often the prescribed service is to be provided within the specified duration period. Examples include: Per Session, Per Week, Per Month.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescription.EndDate IS 'The effective date when the prescribed service ended. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescription.Frequency IS 'The number of times the prescribed service is to be provided within the specified duration period.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescription.FrequencyIntervalDescriptorId IS 'How often the frequency should repeat for the prescribed service. Examples include: Per Session, Weekly, Monthly.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescription.ServiceLocationTypeDescriptorId IS 'The type of location where the prescribed service is to be provided. Examples include: Home, Hospital, School';

-- Extended Properties [edfi].[StudentIEPServicePrescriptionIDEAEvent] --
COMMENT ON TABLE edfi.StudentIEPServicePrescriptionIDEAEvent IS 'A reference to one or more IDEA events associated with a student.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescriptionIDEAEvent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescriptionIDEAEvent.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescriptionIDEAEvent.ServicePrescriptionDate IS 'The date the service was prescribed.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescriptionIDEAEvent.ServicePrescriptionDescriptorId IS 'The type of service prescribed. Examples include: Auditory Specialist, Vocational Therapy.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescriptionIDEAEvent.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescriptionIDEAEvent.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescriptionIDEAEvent.IDEAEventIdentifier IS '	A unique identifier for the event record as assigned by the provider of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescriptionIDEAEvent.IDEAEventTypeDescriptorId IS 'The specific legal step, procedure, or standard event milestone captured as part of IDEA compliance requirements.';

-- Extended Properties [edfi].[StudentIEPServicePrescriptionStaff] --
COMMENT ON TABLE edfi.StudentIEPServicePrescriptionStaff IS 'A reference to the staff member(s) assigned to provide the prescribed service.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescriptionStaff.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescriptionStaff.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescriptionStaff.ServicePrescriptionDate IS 'The date the service was prescribed.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescriptionStaff.ServicePrescriptionDescriptorId IS 'The type of service prescribed. Examples include: Auditory Specialist, Vocational Therapy.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescriptionStaff.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescriptionStaff.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEPServicePrescriptionStaff.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';

-- Extended Properties [edfi].[StudentInterventionAssociation] --
COMMENT ON TABLE edfi.StudentInterventionAssociation IS 'This association indicates the students participating in an intervention.';
COMMENT ON COLUMN edfi.StudentInterventionAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentInterventionAssociation.InterventionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention.';
COMMENT ON COLUMN edfi.StudentInterventionAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentInterventionAssociation.CohortIdentifier IS 'The name or ID for the cohort.';
COMMENT ON COLUMN edfi.StudentInterventionAssociation.CohortEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentInterventionAssociation.DiagnosticStatement IS 'A statement provided by the assigner that provides information regarding why the student was assigned to this intervention.';
COMMENT ON COLUMN edfi.StudentInterventionAssociation.Dosage IS 'The duration of time in minutes for which the student was assigned to participate in the intervention.';

-- Extended Properties [edfi].[StudentInterventionAssociationInterventionEffectiveness] --
COMMENT ON TABLE edfi.StudentInterventionAssociationInterventionEffectiveness IS 'A measure of the effects of an intervention in each outcome domain. The rating of effectiveness takes into account four factors: the quality of the research on the intervention, the statistical significance of the research findings, the size of the differences between participants in the intervention and comparison groups and the consistency in results.';
COMMENT ON COLUMN edfi.StudentInterventionAssociationInterventionEffectiveness.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentInterventionAssociationInterventionEffectiveness.InterventionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention.';
COMMENT ON COLUMN edfi.StudentInterventionAssociationInterventionEffectiveness.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentInterventionAssociationInterventionEffectiveness.DiagnosisDescriptorId IS 'Targeted purpose of the intervention (e.g., attendance issue, dropout risk) for which the effectiveness is measured.';
COMMENT ON COLUMN edfi.StudentInterventionAssociationInterventionEffectiveness.GradeLevelDescriptorId IS 'Grade level for which effectiveness is measured.';
COMMENT ON COLUMN edfi.StudentInterventionAssociationInterventionEffectiveness.PopulationServedDescriptorId IS 'Population for which effectiveness is measured.';
COMMENT ON COLUMN edfi.StudentInterventionAssociationInterventionEffectiveness.ImprovementIndex IS 'Along a percentile distribution of students, the improvement index represents the change in an average student''s percentile rank that is considered to be due to the intervention.';
COMMENT ON COLUMN edfi.StudentInterventionAssociationInterventionEffectiveness.InterventionEffectivenessRatingDescriptorId IS 'An intervention demonstrates effectiveness if the research has shown that the program caused an improvement in outcomes. Values: positive effects, potentially positive effects, mixed effects, potentially negative effects, negative effects, and no discernible effects.';

-- Extended Properties [edfi].[StudentInterventionAttendanceEvent] --
COMMENT ON TABLE edfi.StudentInterventionAttendanceEvent IS 'This event entity represents the recording of whether a student is in attendance for an intervention service.';
COMMENT ON COLUMN edfi.StudentInterventionAttendanceEvent.AttendanceEventCategoryDescriptorId IS 'A code describing the attendance event, for example:
        Present
        Unexcused absence
        Excused absence
        Tardy.';
COMMENT ON COLUMN edfi.StudentInterventionAttendanceEvent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentInterventionAttendanceEvent.EventDate IS 'Date for this attendance event.';
COMMENT ON COLUMN edfi.StudentInterventionAttendanceEvent.InterventionIdentificationCode IS 'A unique number or alphanumeric code assigned to an intervention.';
COMMENT ON COLUMN edfi.StudentInterventionAttendanceEvent.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentInterventionAttendanceEvent.AttendanceEventReason IS 'The reported reason for a student''s absence.';
COMMENT ON COLUMN edfi.StudentInterventionAttendanceEvent.EducationalEnvironmentDescriptorId IS 'The setting in which a child receives education and related services. This attribute is only used if it differs from the EducationalEnvironment of the Section. This is only used in the AttendanceEvent if different from the associated Section.';
COMMENT ON COLUMN edfi.StudentInterventionAttendanceEvent.EventDuration IS 'The amount of time in days for the event as recognized by the school: 1 day = 1, 1/2 day = 0.5, 1/3 day = 0.33.';
COMMENT ON COLUMN edfi.StudentInterventionAttendanceEvent.InterventionDuration IS 'The duration in minutes of the intervention attendance event.';

-- Extended Properties [edfi].[StudentLanguageInstructionProgramAssociation] --
COMMENT ON TABLE edfi.StudentLanguageInstructionProgramAssociation IS 'This association represents the Title III Language Instruction for Limited English Proficient and Immigrant Students program(s) that a student participates in or from which the student receives services. The association is a subclass of the GeneralStudentProgramAssociation specifically designed for language instruction programs.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociation.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociation.Dosage IS 'The duration of time in minutes for which the student was assigned to participate in the program.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociation.EnglishLearnerParticipation IS 'An indication that an English learner student is served by an English language instruction educational program supported with Title III of ESEA funds.';

-- Extended Properties [edfi].[StudentLanguageInstructionProgramAssociationEnglishLangu_1ac620] --
COMMENT ON TABLE edfi.StudentLanguageInstructionProgramAssociationEnglishLangu_1ac620 IS 'Results of yearly English language assessment.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationEnglishLangu_1ac620.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationEnglishLangu_1ac620.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationEnglishLangu_1ac620.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationEnglishLangu_1ac620.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationEnglishLangu_1ac620.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationEnglishLangu_1ac620.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationEnglishLangu_1ac620.SchoolYear IS 'The school year for which the assessment was administered.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationEnglishLangu_1ac620.MonitoredDescriptorId IS 'Student is monitored on content achievement who are no longer receiving services.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationEnglishLangu_1ac620.ParticipationDescriptorId IS 'Field indicating the participation in the yearly English language assessment.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationEnglishLangu_1ac620.ProficiencyDescriptorId IS 'The proficiency level for the yearly English language assessment.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationEnglishLangu_1ac620.ProgressDescriptorId IS 'The yearly progress or growth from last year''s assessment.';

-- Extended Properties [edfi].[StudentLanguageInstructionProgramAssociationLanguageInst_268e07] --
COMMENT ON TABLE edfi.StudentLanguageInstructionProgramAssociationLanguageInst_268e07 IS 'Indicates the service(s) being provided to the student by the language instruction program.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationLanguageInst_268e07.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationLanguageInst_268e07.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationLanguageInst_268e07.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationLanguageInst_268e07.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationLanguageInst_268e07.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationLanguageInst_268e07.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationLanguageInst_268e07.LanguageInstructionProgramServiceDescriptorId IS 'Indicates the service being provided to the student by the language instruction program.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationLanguageInst_268e07.PrimaryIndicator IS 'True if service is a primary service.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationLanguageInst_268e07.ServiceBeginDate IS 'First date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentLanguageInstructionProgramAssociationLanguageInst_268e07.ServiceEndDate IS 'Last date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentMigrantEducationProgramAssociation] --
COMMENT ON TABLE edfi.StudentMigrantEducationProgramAssociation IS 'This association represents the migrant education program(s) that a student participates in or receives services from. The association is a subclass of the GeneralStudentProgramAssociation specifically designed for migrant education programs.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociation.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociation.ContinuationOfServicesReasonDescriptorId IS 'The "continuation of services" provision found in Section 1304(e) of the statute provides that (1) a child who ceases to be a migratory child during a school term shall be eligible for services until the end of such term; (2) a child who is no longer a migratory child may continue to receive services for one additional school year, but only if comparable services are not available through other programs; and (3) secondary school students who were eligible for services in secondary school may continue to be served through credit accrual programs until graduation. Only students who received services at any time during their 36 month eligibility period may continue to receive services (not necessarily the same service).';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociation.EligibilityExpirationDate IS 'The eligibility expiration date is used to determine end of eligibility and to account for a child''s eligibility expiring earlier than 36 months from the child''s QAD. A child''s eligibility would end earlier than 36 months from the child''s QAD, if the child is no longer entitled to a free public education (e.g., graduated with a high school diploma, obtained a high school equivalency diploma (HSED), or for other reasons as determined by states'' requirements), or if the child passes away.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociation.LastQualifyingMove IS 'Date the last qualifying move occurred; used to compute MEP status.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociation.PriorityForServices IS 'Report migratory children who are classified as having "priority for services" because they are failing, or most at risk of failing to meet the state''s challenging state academic content standards and challenging state student academic achievement standards, and their education has been interrupted during the regular school year.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociation.QualifyingArrivalDate IS 'The qualifying arrival date (QAD) is the date the child joins the worker who has already moved, or the date when the worker joins the child who has already moved. The QAD is the date that the child''s eligibility for the MEP begins. The QAD is not affected by subsequent non-qualifying moves.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociation.StateResidencyDate IS 'The verified state residency for the student.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociation.USInitialEntry IS 'The month, day, and year on which the student first entered the U.S.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociation.USInitialSchoolEntry IS 'The month, day, and year on which the student first entered a U.S. school.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociation.USMostRecentEntry IS 'The month, day, and year of the student''s most recent entry into the U.S.';

-- Extended Properties [edfi].[StudentMigrantEducationProgramAssociationMigrantEducatio_d9dcd7] --
COMMENT ON TABLE edfi.StudentMigrantEducationProgramAssociationMigrantEducatio_d9dcd7 IS 'Indicates the service(s) being provided to the student by the migrant education program.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociationMigrantEducatio_d9dcd7.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociationMigrantEducatio_d9dcd7.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociationMigrantEducatio_d9dcd7.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociationMigrantEducatio_d9dcd7.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociationMigrantEducatio_d9dcd7.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociationMigrantEducatio_d9dcd7.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociationMigrantEducatio_d9dcd7.MigrantEducationProgramServiceDescriptorId IS 'Indicates the service being provided to the student by the migrant education program.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociationMigrantEducatio_d9dcd7.PrimaryIndicator IS 'True if service is a primary service.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociationMigrantEducatio_d9dcd7.ServiceBeginDate IS 'First date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentMigrantEducationProgramAssociationMigrantEducatio_d9dcd7.ServiceEndDate IS 'Last date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentNeglectedOrDelinquentProgramAssociation] --
COMMENT ON TABLE edfi.StudentNeglectedOrDelinquentProgramAssociation IS 'This association represents the Title I Part D Neglected or Delinquent program(s) that a student participates in or from which the student receives services. The association is a subclass of the GeneralStudentProgramAssociation specifically designed for Title I Part D Neglected or Delinquent programs.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociation.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociation.ELAProgressLevelDescriptorId IS 'The progress measured from pre- to post- test for ELA.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociation.MathematicsProgressLevelDescriptorId IS 'The progress measured from pre- to post-test for Mathematics.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociation.NeglectedOrDelinquentProgramDescriptorId IS 'The type of program under ESEA Title I, Part D, Subpart 1 (state programs) or Subpart 2 (LEA).';

-- Extended Properties [edfi].[StudentNeglectedOrDelinquentProgramAssociationNeglectedO_520251] --
COMMENT ON TABLE edfi.StudentNeglectedOrDelinquentProgramAssociationNeglectedO_520251 IS 'Indicates the service(s) being provided to the student by the neglected or delinquent program.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociationNeglectedO_520251.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociationNeglectedO_520251.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociationNeglectedO_520251.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociationNeglectedO_520251.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociationNeglectedO_520251.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociationNeglectedO_520251.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociationNeglectedO_520251.NeglectedOrDelinquentProgramServiceDescriptorId IS 'Indicates the service being provided to the student by the neglected or delinquent program.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociationNeglectedO_520251.PrimaryIndicator IS 'True if service is a primary service.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociationNeglectedO_520251.ServiceBeginDate IS 'First date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentNeglectedOrDelinquentProgramAssociationNeglectedO_520251.ServiceEndDate IS 'Last date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentOtherName] --
COMMENT ON TABLE edfi.StudentOtherName IS 'Other names (e.g., alias, nickname, previous legal name) associated with a person.';
COMMENT ON COLUMN edfi.StudentOtherName.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentOtherName.OtherNameTypeDescriptorId IS 'The types of alternate names for an individual.';
COMMENT ON COLUMN edfi.StudentOtherName.FirstName IS 'A name given to an individual at birth, baptism, or during another naming ceremony, or through legal change.';
COMMENT ON COLUMN edfi.StudentOtherName.GenerationCodeSuffix IS 'An appendage, if any, used to denote an individual''s generation in his family (e.g., Jr., Sr., III).';
COMMENT ON COLUMN edfi.StudentOtherName.LastSurname IS 'The name borne in common by members of a family.';
COMMENT ON COLUMN edfi.StudentOtherName.MiddleName IS 'A secondary name given to an individual at birth, baptism, or during another naming ceremony.';
COMMENT ON COLUMN edfi.StudentOtherName.PersonalTitlePrefix IS 'A prefix used to denote the title, degree, position, or seniority of the individual.';

-- Extended Properties [edfi].[StudentPath] --
COMMENT ON TABLE edfi.StudentPath IS 'The entity representing the association or assignment of the student to the path of study being pursued.';
COMMENT ON COLUMN edfi.StudentPath.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentPath.PathName IS 'The name of the path of study.';
COMMENT ON COLUMN edfi.StudentPath.StudentUSI IS 'A unique alphanumeric code assigned to a student.';

-- Extended Properties [edfi].[StudentPathMilestoneStatus] --
COMMENT ON TABLE edfi.StudentPathMilestoneStatus IS 'The status of the student''s achievement of the path milestone.';
COMMENT ON COLUMN edfi.StudentPathMilestoneStatus.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentPathMilestoneStatus.PathMilestoneName IS 'The descriptive name of the path milestone.';
COMMENT ON COLUMN edfi.StudentPathMilestoneStatus.PathMilestoneTypeDescriptorId IS 'The type of milestone defined for the student''s path of study.';
COMMENT ON COLUMN edfi.StudentPathMilestoneStatus.PathName IS 'The name of the path of study.';
COMMENT ON COLUMN edfi.StudentPathMilestoneStatus.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentPathMilestoneStatus.CompletionIndicator IS 'Indicator on whether the student has completed the path milestone.';
COMMENT ON COLUMN edfi.StudentPathMilestoneStatus.PathPhaseName IS 'The name of the phase associated with the path of study.';

-- Extended Properties [edfi].[StudentPathMilestoneStatusEvent] --
COMMENT ON TABLE edfi.StudentPathMilestoneStatusEvent IS 'The student''s path milestone status and the date of the status change.';
COMMENT ON COLUMN edfi.StudentPathMilestoneStatusEvent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentPathMilestoneStatusEvent.PathMilestoneName IS 'The descriptive name of the path milestone.';
COMMENT ON COLUMN edfi.StudentPathMilestoneStatusEvent.PathMilestoneTypeDescriptorId IS 'The type of milestone defined for the student''s path of study.';
COMMENT ON COLUMN edfi.StudentPathMilestoneStatusEvent.PathName IS 'The name of the path of study.';
COMMENT ON COLUMN edfi.StudentPathMilestoneStatusEvent.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentPathMilestoneStatusEvent.Description IS 'Additional information associated with the path milestone status achieved.';
COMMENT ON COLUMN edfi.StudentPathMilestoneStatusEvent.PathMilestoneStatusDate IS 'The month, day and year associated with the change in the path milestone status. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentPathMilestoneStatusEvent.PathMilestoneStatusDescriptorId IS 'The student''s status associated with the path milestone.';

-- Extended Properties [edfi].[StudentPathPeriod] --
COMMENT ON TABLE edfi.StudentPathPeriod IS 'The time periods for which the student was assigned and pursuing the path of study.';
COMMENT ON COLUMN edfi.StudentPathPeriod.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentPathPeriod.PathName IS 'The name of the path of study.';
COMMENT ON COLUMN edfi.StudentPathPeriod.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentPathPeriod.BeginDate IS 'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentPathPeriod.EndDate IS 'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentPathPhaseStatus] --
COMMENT ON TABLE edfi.StudentPathPhaseStatus IS 'The status of the student''s association with the path''s phase.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatus.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatus.PathName IS 'The name of the path of study.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatus.PathPhaseName IS 'The name of the phase associated with the path of study.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatus.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatus.CompletionIndicator IS 'Indicator on whether the student has completed the phase associated with the path of study.';

-- Extended Properties [edfi].[StudentPathPhaseStatusEvent] --
COMMENT ON TABLE edfi.StudentPathPhaseStatusEvent IS 'The student''s path phase status and the date of the status change.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatusEvent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatusEvent.PathName IS 'The name of the path of study.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatusEvent.PathPhaseName IS 'The name of the phase associated with the path of study.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatusEvent.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatusEvent.PathPhaseStatusDate IS 'The month, day and year on which the status was achieved for the path phase. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatusEvent.PathPhaseStatusDescriptorId IS 'The student''s status associated with entering or completing the path phase.';

-- Extended Properties [edfi].[StudentPathPhaseStatusPeriod] --
COMMENT ON TABLE edfi.StudentPathPhaseStatusPeriod IS 'The time periods associated with the path phase status.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatusPeriod.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatusPeriod.PathName IS 'The name of the path of study.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatusPeriod.PathPhaseName IS 'The name of the phase associated with the path of study.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatusPeriod.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatusPeriod.BeginDate IS 'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentPathPhaseStatusPeriod.EndDate IS 'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentPersonalIdentificationDocument] --
COMMENT ON TABLE edfi.StudentPersonalIdentificationDocument IS 'The documents presented as evident to verify one''s personal identity; for example: drivers license, passport, birth certificate, etc.';
COMMENT ON COLUMN edfi.StudentPersonalIdentificationDocument.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentPersonalIdentificationDocument.IdentificationDocumentUseDescriptorId IS 'The primary function of the document used for establishing identity.';
COMMENT ON COLUMN edfi.StudentPersonalIdentificationDocument.PersonalInformationVerificationDescriptorId IS 'The category of the document relative to its purpose.';
COMMENT ON COLUMN edfi.StudentPersonalIdentificationDocument.DocumentExpirationDate IS 'The day when the document  expires, if null then never expires.';
COMMENT ON COLUMN edfi.StudentPersonalIdentificationDocument.DocumentTitle IS 'The title of the document given by the issuer.';
COMMENT ON COLUMN edfi.StudentPersonalIdentificationDocument.IssuerCountryDescriptorId IS 'Country of origin of the document. It is strongly recommended that entries use only ISO 3166 2-letter country codes.';
COMMENT ON COLUMN edfi.StudentPersonalIdentificationDocument.IssuerDocumentIdentificationCode IS 'The unique identifier on the issuer''s identification system.';
COMMENT ON COLUMN edfi.StudentPersonalIdentificationDocument.IssuerName IS 'Name of the entity or institution that issued the document.';

-- Extended Properties [edfi].[StudentProgramAssociation] --
COMMENT ON TABLE edfi.StudentProgramAssociation IS 'This association represents the program(s) that a student participates in or is served by.';
COMMENT ON COLUMN edfi.StudentProgramAssociation.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentProgramAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentProgramAssociation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentProgramAssociation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentProgramAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';

-- Extended Properties [edfi].[StudentProgramAssociationService] --
COMMENT ON TABLE edfi.StudentProgramAssociationService IS 'Indicates the service(s) being provided to the student by the program.';
COMMENT ON COLUMN edfi.StudentProgramAssociationService.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentProgramAssociationService.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentProgramAssociationService.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentProgramAssociationService.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentProgramAssociationService.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentProgramAssociationService.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentProgramAssociationService.ServiceDescriptorId IS 'Indicates the service being provided to the student by the program.';
COMMENT ON COLUMN edfi.StudentProgramAssociationService.PrimaryIndicator IS 'True if service is a primary service.';
COMMENT ON COLUMN edfi.StudentProgramAssociationService.ServiceBeginDate IS 'First date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentProgramAssociationService.ServiceEndDate IS 'Last date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentProgramAttendanceEvent] --
COMMENT ON TABLE edfi.StudentProgramAttendanceEvent IS 'This event entity represents the recording of whether a student is in attendance to receive or participate in program services.';
COMMENT ON COLUMN edfi.StudentProgramAttendanceEvent.AttendanceEventCategoryDescriptorId IS 'A code describing the attendance event, for example:
        Present
        Unexcused absence
        Excused absence
        Tardy.';
COMMENT ON COLUMN edfi.StudentProgramAttendanceEvent.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentProgramAttendanceEvent.EventDate IS 'Date for this attendance event.';
COMMENT ON COLUMN edfi.StudentProgramAttendanceEvent.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentProgramAttendanceEvent.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentProgramAttendanceEvent.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentProgramAttendanceEvent.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentProgramAttendanceEvent.AttendanceEventReason IS 'The reported reason for a student''s absence.';
COMMENT ON COLUMN edfi.StudentProgramAttendanceEvent.EducationalEnvironmentDescriptorId IS 'The setting in which a child receives education and related services. This attribute is only used if it differs from the EducationalEnvironment of the Section. This is only used in the AttendanceEvent if different from the associated Section.';
COMMENT ON COLUMN edfi.StudentProgramAttendanceEvent.EventDuration IS 'The amount of time in days for the event as recognized by the school: 1 day = 1, 1/2 day = 0.5, 1/3 day = 0.33.';
COMMENT ON COLUMN edfi.StudentProgramAttendanceEvent.ProgramAttendanceDuration IS 'The duration in minutes of the program attendance event.';

-- Extended Properties [edfi].[StudentProgramEvaluation] --
COMMENT ON TABLE edfi.StudentProgramEvaluation IS 'The evaluation results for a student as evaluated in the context of a program.';
COMMENT ON COLUMN edfi.StudentProgramEvaluation.EvaluationDate IS 'The month, day, and year on which the evaluation was conducted.';
COMMENT ON COLUMN edfi.StudentProgramEvaluation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentProgramEvaluation.ProgramEvaluationPeriodDescriptorId IS 'The name of the period for the program evaluation.';
COMMENT ON COLUMN edfi.StudentProgramEvaluation.ProgramEvaluationTitle IS 'An assigned unique identifier for the student program evaluation.';
COMMENT ON COLUMN edfi.StudentProgramEvaluation.ProgramEvaluationTypeDescriptorId IS 'The type of program evaluation conducted.';
COMMENT ON COLUMN edfi.StudentProgramEvaluation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentProgramEvaluation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentProgramEvaluation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentProgramEvaluation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentProgramEvaluation.EvaluationDuration IS 'The actual number of minutes to conduct the evaluation.';
COMMENT ON COLUMN edfi.StudentProgramEvaluation.StaffEvaluatorStaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StudentProgramEvaluation.SummaryEvaluationComment IS 'Any comments about the summary evaluation to be captured.';
COMMENT ON COLUMN edfi.StudentProgramEvaluation.SummaryEvaluationNumericRating IS 'The numerical summary rating or score for the evaluation.';
COMMENT ON COLUMN edfi.StudentProgramEvaluation.SummaryEvaluationRatingLevelDescriptorId IS 'The summary rating level achieved based upon the rating or score.';

-- Extended Properties [edfi].[StudentProgramEvaluationExternalEvaluator] --
COMMENT ON TABLE edfi.StudentProgramEvaluationExternalEvaluator IS 'The external person(s) - not staff - that conducted the evaluation.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationExternalEvaluator.EvaluationDate IS 'The month, day, and year on which the evaluation was conducted.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationExternalEvaluator.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationExternalEvaluator.ProgramEvaluationPeriodDescriptorId IS 'The name of the period for the program evaluation.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationExternalEvaluator.ProgramEvaluationTitle IS 'An assigned unique identifier for the student program evaluation.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationExternalEvaluator.ProgramEvaluationTypeDescriptorId IS 'The type of program evaluation conducted.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationExternalEvaluator.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationExternalEvaluator.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationExternalEvaluator.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationExternalEvaluator.ExternalEvaluator IS 'The external person(s) - not staff - that conducted the evaluation.';

-- Extended Properties [edfi].[StudentProgramEvaluationStudentEvaluationElement] --
COMMENT ON TABLE edfi.StudentProgramEvaluationStudentEvaluationElement IS 'The student''s rating and/or rating levels earned for a program evaluation element.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationElement.EvaluationDate IS 'The month, day, and year on which the evaluation was conducted.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationElement.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationElement.ProgramEvaluationPeriodDescriptorId IS 'The name of the period for the program evaluation.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationElement.ProgramEvaluationTitle IS 'An assigned unique identifier for the student program evaluation.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationElement.ProgramEvaluationTypeDescriptorId IS 'The type of program evaluation conducted.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationElement.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationElement.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationElement.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationElement.ProgramEvaluationElementTitle IS 'The name or title of the program evaluation element.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationElement.EvaluationElementNumericRating IS 'The numerical rating or score for the evaluation element.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationElement.EvaluationElementRatingLevelDescriptorId IS 'The rating level achieved based upon the rating or score for the evaluation element.';

-- Extended Properties [edfi].[StudentProgramEvaluationStudentEvaluationObjective] --
COMMENT ON TABLE edfi.StudentProgramEvaluationStudentEvaluationObjective IS 'The student''s rating and/or rating levels earned for a program evaluation objective.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationObjective.EvaluationDate IS 'The month, day, and year on which the evaluation was conducted.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationObjective.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationObjective.ProgramEvaluationPeriodDescriptorId IS 'The name of the period for the program evaluation.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationObjective.ProgramEvaluationTitle IS 'An assigned unique identifier for the student program evaluation.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationObjective.ProgramEvaluationTypeDescriptorId IS 'The type of program evaluation conducted.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationObjective.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationObjective.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationObjective.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationObjective.ProgramEvaluationObjectiveTitle IS 'The name or title of the program evaluation objective.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationObjective.EvaluationObjectiveNumericRating IS 'The numerical rating or score for the evaluation objective.';
COMMENT ON COLUMN edfi.StudentProgramEvaluationStudentEvaluationObjective.EvaluationObjectiveRatingLevelDescriptorId IS 'The rating level achieved based upon the rating or score for the evaluation objective.';

-- Extended Properties [edfi].[StudentSchoolAssociation] --
COMMENT ON TABLE edfi.StudentSchoolAssociation IS 'This association represents the school in which a student is enrolled. The semantics of enrollment may differ slightly by state. Non-enrollment relationships between a student and an education organization may be described using the StudentEducationOrganizationAssociation, StudentDemographic and StudentDirectory.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.EntryDate IS 'The month, day, and year on which an individual enters and begins to receive instructional services in a school for each school year. The EntryDate value should be the date the student enrolled, or when the student''s enrollment materially changed, such as with a grade promotion.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.CalendarCode IS 'The identifier for the calendar.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.ClassOfSchoolYear IS 'Projected high school graduation year.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.EmployedWhileEnrolled IS 'An individual who is a paid employee or works in his or her own business, profession, or farm and at the same time is enrolled in secondary, postsecondary, or adult education.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.EnrollmentTypeDescriptorId IS 'The type of enrollment reflected by the StudentSchoolAssociation.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.EntryGradeLevelDescriptorId IS 'The grade level or primary instructional level at which a student enters and receives services in a school or an educational institution during a given academic session.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.EntryGradeLevelReasonDescriptorId IS 'The primary reason as to why a staff member determined that a student should be promoted or not (or be demoted) at the end of a given school term.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.EntryTypeDescriptorId IS 'The process by which a student enters a school during a given academic session.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.ExitWithdrawDate IS 'The recorded exit or withdraw date for the student.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.ExitWithdrawTypeDescriptorId IS 'The circumstances under which the student exited from membership in an educational institution.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.FullTimeEquivalency IS 'The full-time equivalent ratio for the student''s assignment to a school for services or instruction. For example, a full-time student would have an FTE value of 1 while a half-time student would have an FTE value of 0.5.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.NextYearGradeLevelDescriptorId IS 'The anticipated grade level for the student for the next school year.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.NextYearSchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.PrimarySchool IS 'Indicates if a given enrollment record should be considered the primary record for a student.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.RepeatGradeIndicator IS 'An indicator of whether the student is enrolling to repeat a grade level, either by failure or an agreement to hold the student back.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.ResidencyStatusDescriptorId IS 'An indication of the location of a persons legal residence relative to (within or outside of) the boundaries of the public school attended and its administrative unit.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.SchoolChoice IS 'An indication of whether the student enrolled in this school under the provisions for public school choice';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.SchoolChoiceBasisDescriptorId IS 'The legal basis for the school choice enrollment according to local, state or federal policy or regulation. (The descriptor provides the list of available bases specific to the state';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.SchoolChoiceTransfer IS 'An indication of whether students transferred in or out of the school did so during the school year under the provisions for public school choice in accordance with Title I, Part A, Section 1116.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.SchoolYear IS 'The school year associated with the student''s enrollment.';
COMMENT ON COLUMN edfi.StudentSchoolAssociation.TermCompletionIndicator IS 'Indicates whether or not a student completed the most recent school term.';

-- Extended Properties [edfi].[StudentSchoolAssociationAlternativeGraduationPlan] --
COMMENT ON TABLE edfi.StudentSchoolAssociationAlternativeGraduationPlan IS 'The secondary graduation plan or plans associated with the student enrolled in the school.';
COMMENT ON COLUMN edfi.StudentSchoolAssociationAlternativeGraduationPlan.EntryDate IS 'The month, day, and year on which an individual enters and begins to receive instructional services in a school for each school year. The EntryDate value should be the date the student enrolled, or when the student''s enrollment materially changed, such as with a grade promotion.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSchoolAssociationAlternativeGraduationPlan.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentSchoolAssociationAlternativeGraduationPlan.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSchoolAssociationAlternativeGraduationPlan.AlternativeEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSchoolAssociationAlternativeGraduationPlan.AlternativeGraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.StudentSchoolAssociationAlternativeGraduationPlan.AlternativeGraduationSchoolYear IS 'The school year the student is expected to graduate.';

-- Extended Properties [edfi].[StudentSchoolAssociationEducationPlan] --
COMMENT ON TABLE edfi.StudentSchoolAssociationEducationPlan IS 'The type of education plan(s) the student is following, if appropriate.';
COMMENT ON COLUMN edfi.StudentSchoolAssociationEducationPlan.EntryDate IS 'The month, day, and year on which an individual enters and begins to receive instructional services in a school for each school year. The EntryDate value should be the date the student enrolled, or when the student''s enrollment materially changed, such as with a grade promotion.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSchoolAssociationEducationPlan.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentSchoolAssociationEducationPlan.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSchoolAssociationEducationPlan.EducationPlanDescriptorId IS 'The type of education plan(s) the student is following, if appropriate.';

-- Extended Properties [edfi].[StudentSchoolAttendanceEvent] --
COMMENT ON TABLE edfi.StudentSchoolAttendanceEvent IS 'This event entity represents the recording of whether a student is in attendance for a school day.';
COMMENT ON COLUMN edfi.StudentSchoolAttendanceEvent.AttendanceEventCategoryDescriptorId IS 'A code describing the attendance event, for example:
        Present
        Unexcused absence
        Excused absence
        Tardy.';
COMMENT ON COLUMN edfi.StudentSchoolAttendanceEvent.EventDate IS 'Date for this attendance event.';
COMMENT ON COLUMN edfi.StudentSchoolAttendanceEvent.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentSchoolAttendanceEvent.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.StudentSchoolAttendanceEvent.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.StudentSchoolAttendanceEvent.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSchoolAttendanceEvent.ArrivalTime IS 'The time of day the student arrived for the attendance event in ISO 8601 format.';
COMMENT ON COLUMN edfi.StudentSchoolAttendanceEvent.AttendanceEventReason IS 'The reported reason for a student''s absence.';
COMMENT ON COLUMN edfi.StudentSchoolAttendanceEvent.DepartureTime IS 'The time of day the student departed for the attendance event in ISO 8601 format.';
COMMENT ON COLUMN edfi.StudentSchoolAttendanceEvent.EducationalEnvironmentDescriptorId IS 'The setting in which a child receives education and related services. This attribute is only used if it differs from the EducationalEnvironment of the Section. This is only used in the AttendanceEvent if different from the associated Section.';
COMMENT ON COLUMN edfi.StudentSchoolAttendanceEvent.EventDuration IS 'The amount of time in days for the event as recognized by the school: 1 day = 1, 1/2 day = 0.5, 1/3 day = 0.33.';
COMMENT ON COLUMN edfi.StudentSchoolAttendanceEvent.SchoolAttendanceDuration IS 'The duration in minutes of the school attendance event.';

-- Extended Properties [edfi].[StudentSchoolFoodServiceProgramAssociation] --
COMMENT ON TABLE edfi.StudentSchoolFoodServiceProgramAssociation IS 'This association represents the school food services program(s), such as the Free or Reduced Lunch program, that a student participates in or from which the student receives services. The association is a subclass of the GeneralStudentProgramAssociation specifically designed for school food service programs.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociation.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociation.DirectCertification IS 'Indicates that the student''s National School Lunch Program (NSLP) eligibility has been determined through direct certification.';

-- Extended Properties [edfi].[StudentSchoolFoodServiceProgramAssociationSchoolFoodServ_85a0eb] --
COMMENT ON TABLE edfi.StudentSchoolFoodServiceProgramAssociationSchoolFoodServ_85a0eb IS 'Indicates the service(s) being provided to the student by the school food service program.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociationSchoolFoodServ_85a0eb.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociationSchoolFoodServ_85a0eb.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociationSchoolFoodServ_85a0eb.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociationSchoolFoodServ_85a0eb.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociationSchoolFoodServ_85a0eb.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociationSchoolFoodServ_85a0eb.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociationSchoolFoodServ_85a0eb.SchoolFoodServiceProgramServiceDescriptorId IS 'Indicates the service being provided to the student by the school food service program.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociationSchoolFoodServ_85a0eb.PrimaryIndicator IS 'True if service is a primary service.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociationSchoolFoodServ_85a0eb.ServiceBeginDate IS 'First date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSchoolFoodServiceProgramAssociationSchoolFoodServ_85a0eb.ServiceEndDate IS 'Last date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentSection504ProgramAssociation] --
COMMENT ON TABLE edfi.StudentSection504ProgramAssociation IS 'This association identifies student that qualifies for the Section 504 of the Rehabilitation Act of 1973.';
COMMENT ON COLUMN edfi.StudentSection504ProgramAssociation.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSection504ProgramAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSection504ProgramAssociation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSection504ProgramAssociation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentSection504ProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentSection504ProgramAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSection504ProgramAssociation.AccommodationPlan IS 'Indicates whether student has a Section 504 accommodation plan.';
COMMENT ON COLUMN edfi.StudentSection504ProgramAssociation.Section504DisabilityDescriptorId IS 'Defines one or more disabilities student has that qualifies them for a Section 504 plan.';
COMMENT ON COLUMN edfi.StudentSection504ProgramAssociation.Section504Eligibility IS 'Indicates whether student has a disability, either temporary or permenant, that qualifies student for Section 504 consideration. Selection of FALSE for this boolean is equivalent to marking student as ''Did Not Qualify''.';
COMMENT ON COLUMN edfi.StudentSection504ProgramAssociation.Section504EligibilityDecisionDate IS 'The month, day, and year on which the Section 504 eligibility decision is made.';
COMMENT ON COLUMN edfi.StudentSection504ProgramAssociation.Section504MeetingDate IS 'The month, day, and year on which the meeting with student''s parent/guardian held to discuss the 504 eligibility of the student.';

-- Extended Properties [edfi].[StudentSectionAssociation] --
COMMENT ON TABLE edfi.StudentSectionAssociation IS 'This association indicates the course sections to which a student is assigned.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.BeginDate IS 'Month, day, and year of the student''s entry or assignment to the section.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.AttemptStatusDescriptorId IS 'An indication of the student''s completion status for the section.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.DualCreditEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.DualCreditIndicator IS 'Indicates whether the student assigned to the section is to receive dual credit upon successful completion.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.DualCreditInstitutionDescriptorId IS 'Descriptor for the postsecondary institution offering college credit. This descriptor may be used to select a postsecondary institution that is not defined as an education organization, and/or select a general type of postsecondary institution.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.DualCreditTypeDescriptorId IS 'For a student taking a dual credit course in a college or high school setting, indicates the type of dual credit program.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.DualHighSchoolCreditIndicator IS 'Indicates whether successful completion of the course will result in credits toward high school graduation.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.EndDate IS 'Month, day, and year of the withdrawal or exit of the student from the section.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.HomeroomIndicator IS 'Indicates the section is the student''s homeroom. Homeroom period may the convention for taking daily attendance.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.RepeatIdentifierDescriptorId IS 'An indication as to whether a student has previously taken a given course.';
COMMENT ON COLUMN edfi.StudentSectionAssociation.TeacherStudentDataLinkExclusion IS 'Indicates that the student-section combination is excluded from calculation of value-added or growth attribution calculations used for a particular teacher evaluation.';

-- Extended Properties [edfi].[StudentSectionAssociationProgram] --
COMMENT ON TABLE edfi.StudentSectionAssociationProgram IS 'The program(s) that the student is participating in the context of the course.';
COMMENT ON COLUMN edfi.StudentSectionAssociationProgram.BeginDate IS 'Month, day, and year of the student''s entry or assignment to the section.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSectionAssociationProgram.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.StudentSectionAssociationProgram.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentSectionAssociationProgram.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.StudentSectionAssociationProgram.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.StudentSectionAssociationProgram.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.StudentSectionAssociationProgram.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSectionAssociationProgram.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSectionAssociationProgram.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentSectionAssociationProgram.ProgramTypeDescriptorId IS 'The type of program.';

-- Extended Properties [edfi].[StudentSectionAttendanceEvent] --
COMMENT ON TABLE edfi.StudentSectionAttendanceEvent IS 'This event entity represents the recording of whether a student is in attendance for a section.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEvent.AttendanceEventCategoryDescriptorId IS 'A code describing the attendance event, for example:
        Present
        Unexcused absence
        Excused absence
        Tardy.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEvent.EventDate IS 'Date for this attendance event.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEvent.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEvent.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEvent.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEvent.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEvent.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEvent.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEvent.ArrivalTime IS 'The time of day the student arrived for the attendance event in ISO 8601 format.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEvent.AttendanceEventReason IS 'The reported reason for a student''s absence.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEvent.DepartureTime IS 'The time of day the student departed for the attendance event in ISO 8601 format.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEvent.EducationalEnvironmentDescriptorId IS 'The setting in which a child receives education and related services. This attribute is only used if it differs from the EducationalEnvironment of the Section. This is only used in the AttendanceEvent if different from the associated Section.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEvent.EventDuration IS 'The amount of time in days for the event as recognized by the school: 1 day = 1, 1/2 day = 0.5, 1/3 day = 0.33.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEvent.SectionAttendanceDuration IS 'The duration in minutes of the section attendance event.';

-- Extended Properties [edfi].[StudentSectionAttendanceEventClassPeriod] --
COMMENT ON TABLE edfi.StudentSectionAttendanceEventClassPeriod IS 'The class period(s) to which the section attendance event applies.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEventClassPeriod.AttendanceEventCategoryDescriptorId IS 'A code describing the attendance event, for example:
        Present
        Unexcused absence
        Excused absence
        Tardy.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEventClassPeriod.EventDate IS 'Date for this attendance event.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEventClassPeriod.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEventClassPeriod.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEventClassPeriod.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEventClassPeriod.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEventClassPeriod.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEventClassPeriod.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSectionAttendanceEventClassPeriod.ClassPeriodName IS 'An indication of the portion of a typical daily session in which students receive instruction in a specified subject (e.g., morning, sixth period, block period, or AB schedules).';

-- Extended Properties [edfi].[StudentSpecialEducationProgramAssociation] --
COMMENT ON TABLE edfi.StudentSpecialEducationProgramAssociation IS 'This association represents the special education program(s) that a student participates in or receives services from. The association is a subclass of the GeneralStudentProgramAssociation specifically designed for special education programs.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.IdeaEligibility IS 'Indicator of the eligibility of the student to receive special education services according to the Individuals with Disabilities Education Act (IDEA).';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.IEPBeginDate IS 'The effective date of the most recent IEP.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.IEPEndDate IS 'The end date of the most recent IEP.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.IEPEvaluationDueDate IS 'The due date for the next special education evaluation.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.IEPLastEvaluationDate IS 'The date of the last special education evaluation.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.IEPLastReviewDate IS 'The date of the last IEP review.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.IEPReviewDueDate IS 'The due date for the next IEP review.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.MedicallyFragile IS 'Indicates whether the student receiving special education and related services is: 1) in the age range of birth to 22 years, and 2) has a serious, ongoing illness or a chronic condition that has lasted or is anticipated to last at least 12 or more months or has required at least one month of hospitalization, and that requires daily, ongoing medical treatments and monitoring by appropriately trained personnel which may include parents or other family members, and 3) requires the routine use of medical device or of assistive technology to compensate for the loss of usefulness of a body function needed to participate in activities of daily living, and 4) lives with ongoing threat to his or her continued well-being. Aligns with federal requirements.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.MultiplyDisabled IS 'Indicates whether the student receiving special education and related services has been designated as multiply disabled by the admission, review, and dismissal committee as aligned with federal requirements.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.ReductionInHoursPerWeekComparedToPeers IS 'Records the number of hours reduced for the shortened school day for the IEP student as compared to peers in regular education.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.SchoolHoursPerWeek IS 'Indicate the total number of hours of instructional time per week for the school that the student attends.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.ShortenedSchoolDayIndicator IS 'Indicator that the student''s IEP requires a shortened school day.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.SpecialEducationExitDate IS 'The  month, day and year on which a person stops receiving special education services.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.SpecialEducationExitExplained IS 'Explanation on why a person stops receiving special education services.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.SpecialEducationExitReasonDescriptorId IS 'The reason why a person stops receiving special education services.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.SpecialEducationHoursPerWeek IS 'The number of hours per week for special education instruction and therapy.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociation.SpecialEducationSettingDescriptorId IS 'The major instructional setting (more than 50 percent of a student''s special education program).';

-- Extended Properties [edfi].[StudentSpecialEducationProgramAssociationDisability] --
COMMENT ON TABLE edfi.StudentSpecialEducationProgramAssociationDisability IS 'The disability condition(s) that best describes an individual''s impairment, as related to special education services received.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisability.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisability.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisability.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisability.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisability.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisability.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisability.DisabilityDescriptorId IS 'A disability category that describes a individual''s impairment.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisability.DisabilityDeterminationSourceTypeDescriptorId IS 'The source that provided the disability determination.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisability.DisabilityDiagnosis IS 'A description of the disability diagnosis.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisability.OrderOfDisability IS 'The order by severity of individual''s disabilities: 1- Primary, 2 -  Secondary, 3 - Tertiary, etc.';

-- Extended Properties [edfi].[StudentSpecialEducationProgramAssociationDisabilityDesignation] --
COMMENT ON TABLE edfi.StudentSpecialEducationProgramAssociationDisabilityDesignation IS 'Whether the disability is IDEA, Section 504, or other disability designation.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisabilityDesignation.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisabilityDesignation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisabilityDesignation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisabilityDesignation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisabilityDesignation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisabilityDesignation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisabilityDesignation.DisabilityDescriptorId IS 'A disability category that describes a individual''s impairment.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationDisabilityDesignation.DisabilityDesignationDescriptorId IS 'Whether the disability is IDEA, Section 504, or other disability designation.';

-- Extended Properties [edfi].[StudentSpecialEducationProgramAssociationResponsibleContact] --
COMMENT ON TABLE edfi.StudentSpecialEducationProgramAssociationResponsibleContact IS 'Identifies a contact’s responsibility to the student in the special education program, effective as of the begin date.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.ContactResponsibilityBeginDate IS 'The date on which the specific contact responsibility for the student becomes effective. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.ContactResponsibilityDescriptorId IS 'Defines the type of responsibility a contact has for a specific student.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.ContactResponsibilityEndDate IS 'The date on which the specific contact responsibility for the student ends. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentSpecialEducationProgramAssociationServiceProvider] --
COMMENT ON TABLE edfi.StudentSpecialEducationProgramAssociationServiceProvider IS 'The staff providing special education services to the student.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationServiceProvider.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationServiceProvider.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationServiceProvider.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationServiceProvider.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationServiceProvider.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationServiceProvider.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationServiceProvider.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationServiceProvider.PrimaryProvider IS 'Primary ServiceProvider.';

-- Extended Properties [edfi].[StudentSpecialEducationProgramAssociationSpecialEducatio_a51ff9] --
COMMENT ON TABLE edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_a51ff9 IS 'Indicates the service(s) being provided to the student by the special education program.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_a51ff9.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_a51ff9.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_a51ff9.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_a51ff9.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_a51ff9.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_a51ff9.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_a51ff9.SpecialEducationProgramServiceDescriptorId IS 'Indicates the service being provided to the student by the special education program.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_a51ff9.PrimaryIndicator IS 'True if service is a primary service.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_a51ff9.ServiceBeginDate IS 'First date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_a51ff9.ServiceEndDate IS 'Last date the student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentSpecialEducationProgramAssociationSpecialEducatio_bcba5c] --
COMMENT ON TABLE edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_bcba5c IS 'The staff providing the service to the student.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_bcba5c.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_bcba5c.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_bcba5c.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_bcba5c.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_bcba5c.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_bcba5c.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_bcba5c.SpecialEducationProgramServiceDescriptorId IS 'Indicates the service being provided to the student by the special education program.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_bcba5c.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationSpecialEducatio_bcba5c.PrimaryProvider IS 'Primary ServiceProvider.';

-- Extended Properties [edfi].[StudentSpecialEducationProgramEligibilityAssociation] --
COMMENT ON TABLE edfi.StudentSpecialEducationProgramEligibilityAssociation IS 'Captures details regarding the evaluation process for eligibility of students for special education services under IDEA Part C or Part B.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.ConsentToEvaluationReceivedDate IS 'Indicates the date on which the local education agency received written consent for the evaluation from the student''s parent or guardian. This is the first day of the evaluation timeframe.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.ConsentToEvaluationDate IS 'The date on which the student''s parent gave a consent (Parent Consent Date).';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.EligibilityConferenceDate IS 'The month, day, and year when the eligibility conference is held between the parent(s)/guardian(s) and the educational organization responsible staff member(s) to review and make decision on special education related services eligibility.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.EligibilityDelayReasonDescriptorId IS 'The reason why the eligibility determination was completed beyond the required timeframe.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.EligibilityDeterminationDate IS 'Indicates the month, day, and year the local education agency (LEA) held the admission, review, and dismissal committee meeting regarding the child''s eligibility determination for special education and related services. An individualized education plan (IEP) would be developed and implemented for a child admitted into special education on this same date.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.EligibilityEvaluationDate IS 'Indicates the month, day, and year when the written individual evaluation report was completed.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.EligibilityEvaluationTypeDescriptorId IS 'Indicates if this is an initial evaluation or a reevaluation.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.EvaluationCompleteIndicator IS 'Indicates the evaluation completed status.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.EvaluationDelayDays IS 'Indicates the number of student absences, if any, beginning the first instructional day following the date on which the local education agency (LEA) received written parental or guardian consent for the evaluation.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.EvaluationDelayReasonDescriptorId IS 'Refers to the justification as to why the evaluation report was completed beyond the state-established timeframe. This descriptor field will have allowed reasons as descriptor values.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.EvaluationLateReason IS 'Refers to additional information for delay in doing the evaluation.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.IDEAIndicator IS 'Indicates whether or not the student was determined eligible as a result of an evaluation.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.IDEAPartDescriptorId IS 'Indicates if the evaluation is done under Part B IDEA or Part C IDEA.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.OriginalECIServicesDate IS 'The month, date, and year when an infant or toddler, from birth through age 2, began participating in the early childhood intervention (ECI) program.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.TransitionConferenceDate IS 'Indicates the month, day, and year when the transition conference was held (for a child receiving early childhood intervention (ECI) services) among the lead agency, the family, and the local education agency (LEA) where the child resides to discuss the child''s potential eligibility for early childhood special education (ECSE) services.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramEligibilityAssociation.TransitionNotificationDate IS 'Indicates the month, day, and year the LEA Notification of Potentially Eligible for Special Education Services was sent by the early childhood intervention (ECI) contractor to the local education agency (LEA) to notify them that a child enrolled in ECI will shortly reach the age of eligibility for Part B services and the child is potentially eligible for services under Part B, early childhood special education (ECSE). The LEA Notification constitutes a referral to the LEA for an initial evaluation and eligibility determination of the child which the parent or guardian may opt out from the referral.';

-- Extended Properties [edfi].[StudentTitleIPartAProgramAssociation] --
COMMENT ON TABLE edfi.StudentTitleIPartAProgramAssociation IS 'This association represents the Title I Part A program(s) that a student participates in or from which the student receives services. The association is a subclass of the GeneralStudentProgramAssociation specifically designed for Title I Part A programs.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociation.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociation.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociation.TitleIPartAParticipantDescriptorId IS 'An indication of the type of Title I program, if any, in which the student is participating and by which the student is served.';

-- Extended Properties [edfi].[StudentTitleIPartAProgramAssociationTitleIPartAProgramService] --
COMMENT ON TABLE edfi.StudentTitleIPartAProgramAssociationTitleIPartAProgramService IS 'Indicates the service(s) being provided to the student by the Title I Part A program.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociationTitleIPartAProgramService.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociationTitleIPartAProgramService.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociationTitleIPartAProgramService.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociationTitleIPartAProgramService.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociationTitleIPartAProgramService.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociationTitleIPartAProgramService.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociationTitleIPartAProgramService.TitleIPartAProgramServiceDescriptorId IS 'Indicates the service being provided to the student by the Title I Part A Program.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociationTitleIPartAProgramService.PrimaryIndicator IS 'True if service is a primary service.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociationTitleIPartAProgramService.ServiceBeginDate IS 'First date the Student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentTitleIPartAProgramAssociationTitleIPartAProgramService.ServiceEndDate IS 'Last date the Student was in this option for the current school year.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';

-- Extended Properties [edfi].[StudentTransportation] --
COMMENT ON TABLE edfi.StudentTransportation IS 'This entity captures a student''s specific transportation arrangement.';
COMMENT ON COLUMN edfi.StudentTransportation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentTransportation.TransportationEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentTransportation.SpecialAccomodationRequirements IS 'Specific requirements needed to accommodate a student''s physical needs which may include special equipment installed in a vehicle or a special arrangement for transportation.';
COMMENT ON COLUMN edfi.StudentTransportation.TransportationPublicExpenseEligibilityTypeDescriptorId IS 'The primary type of eligibility for transporting a student at public expense.';
COMMENT ON COLUMN edfi.StudentTransportation.TransportationTypeDescriptorId IS 'The mode or type of transportation utilized by a student to commute to and from school';

-- Extended Properties [edfi].[StudentTransportationStudentBusDetails] --
COMMENT ON TABLE edfi.StudentTransportationStudentBusDetails IS 'Stores details associated with student-bus assignment within a transportation system.';
COMMENT ON COLUMN edfi.StudentTransportationStudentBusDetails.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentTransportationStudentBusDetails.TransportationEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentTransportationStudentBusDetails.BusNumber IS 'The unique identifier assigned to the bus used for transporting the student.';
COMMENT ON COLUMN edfi.StudentTransportationStudentBusDetails.BusRouteDescriptorId IS 'Identifies the specific route taken by a bus for student transportation.';
COMMENT ON COLUMN edfi.StudentTransportationStudentBusDetails.Mileage IS 'The distance, typically measured in miles, that a student was transported along the route of the bus during a single trip.';

-- Extended Properties [edfi].[StudentTransportationStudentBusDetailsTravelDayofWeek] --
COMMENT ON TABLE edfi.StudentTransportationStudentBusDetailsTravelDayofWeek IS 'Specifies the day(s) of the week on which student transportation occurs.';
COMMENT ON COLUMN edfi.StudentTransportationStudentBusDetailsTravelDayofWeek.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentTransportationStudentBusDetailsTravelDayofWeek.TransportationEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentTransportationStudentBusDetailsTravelDayofWeek.TravelDayofWeekDescriptorId IS 'Specifies the day(s) of the week on which student transportation occurs.';

-- Extended Properties [edfi].[StudentTransportationStudentBusDetailsTravelDirection] --
COMMENT ON TABLE edfi.StudentTransportationStudentBusDetailsTravelDirection IS 'Indicates the direction of travel for the student transportation route (e.g., to school, from school).';
COMMENT ON COLUMN edfi.StudentTransportationStudentBusDetailsTravelDirection.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentTransportationStudentBusDetailsTravelDirection.TransportationEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentTransportationStudentBusDetailsTravelDirection.TravelDirectionDescriptorId IS 'Indicates the direction of travel for the student transportation route (e.g., to school, from school).';

-- Extended Properties [edfi].[SubmissionStatusDescriptor] --
COMMENT ON TABLE edfi.SubmissionStatusDescriptor IS 'The status of the student''s submission.';
COMMENT ON COLUMN edfi.SubmissionStatusDescriptor.SubmissionStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SupporterMilitaryConnectionDescriptor] --
COMMENT ON TABLE edfi.SupporterMilitaryConnectionDescriptor IS 'Military connection of the person/people whom the student is a dependent of.';
COMMENT ON COLUMN edfi.SupporterMilitaryConnectionDescriptor.SupporterMilitaryConnectionDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[Survey] --
COMMENT ON TABLE edfi.Survey IS 'A survey to identified or anonymous respondents.';
COMMENT ON COLUMN edfi.Survey.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.Survey.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.Survey.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.Survey.NumberAdministered IS 'Number of persons to whom this survey was administered.';
COMMENT ON COLUMN edfi.Survey.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.Survey.SchoolYear IS 'The school year associated with the survey.';
COMMENT ON COLUMN edfi.Survey.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.Survey.SurveyCategoryDescriptorId IS 'The category or type of survey.';
COMMENT ON COLUMN edfi.Survey.SurveyTitle IS 'The title of the survey.';

-- Extended Properties [edfi].[SurveyCategoryDescriptor] --
COMMENT ON TABLE edfi.SurveyCategoryDescriptor IS 'The descriptor holds the category or type of survey.';
COMMENT ON COLUMN edfi.SurveyCategoryDescriptor.SurveyCategoryDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SurveyCourseAssociation] --
COMMENT ON TABLE edfi.SurveyCourseAssociation IS 'The course associated with the survey.';
COMMENT ON COLUMN edfi.SurveyCourseAssociation.CourseCode IS 'A unique alphanumeric code assigned to a course.';
COMMENT ON COLUMN edfi.SurveyCourseAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.SurveyCourseAssociation.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveyCourseAssociation.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';

-- Extended Properties [edfi].[SurveyLevelDescriptor] --
COMMENT ON TABLE edfi.SurveyLevelDescriptor IS 'Provides information about the respondents of a survey and how they can be grouped together.';
COMMENT ON COLUMN edfi.SurveyLevelDescriptor.SurveyLevelDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[SurveyProgramAssociation] --
COMMENT ON TABLE edfi.SurveyProgramAssociation IS 'The program associated with the survey.';
COMMENT ON COLUMN edfi.SurveyProgramAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.SurveyProgramAssociation.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveyProgramAssociation.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.SurveyProgramAssociation.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.SurveyProgramAssociation.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';

-- Extended Properties [edfi].[SurveyQuestion] --
COMMENT ON TABLE edfi.SurveyQuestion IS 'The questions for the survey.';
COMMENT ON COLUMN edfi.SurveyQuestion.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveyQuestion.QuestionCode IS 'The identifying code for the question, unique for the survey.';
COMMENT ON COLUMN edfi.SurveyQuestion.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveyQuestion.QuestionFormDescriptorId IS 'The form or type of question.';
COMMENT ON COLUMN edfi.SurveyQuestion.QuestionText IS 'The text of the question.';
COMMENT ON COLUMN edfi.SurveyQuestion.SurveySectionTitle IS 'The title or label for the survey section.';

-- Extended Properties [edfi].[SurveyQuestionMatrix] --
COMMENT ON TABLE edfi.SurveyQuestionMatrix IS 'Information about the matrix element in the survey.';
COMMENT ON COLUMN edfi.SurveyQuestionMatrix.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveyQuestionMatrix.QuestionCode IS 'The identifying code for the question, unique for the survey.';
COMMENT ON COLUMN edfi.SurveyQuestionMatrix.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveyQuestionMatrix.MatrixElement IS 'For matrix questions, the text identifying each row of the matrix.';
COMMENT ON COLUMN edfi.SurveyQuestionMatrix.MaxRawScore IS 'The maximum score possible on a survey.';
COMMENT ON COLUMN edfi.SurveyQuestionMatrix.MinRawScore IS 'The minimum score possible on a survey.';

-- Extended Properties [edfi].[SurveyQuestionResponse] --
COMMENT ON TABLE edfi.SurveyQuestionResponse IS 'The response to a survey question.';
COMMENT ON COLUMN edfi.SurveyQuestionResponse.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveyQuestionResponse.QuestionCode IS 'The identifying code for the question, unique for the survey.';
COMMENT ON COLUMN edfi.SurveyQuestionResponse.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveyQuestionResponse.SurveyResponseIdentifier IS 'The identifier of the survey typically from the survey application.';
COMMENT ON COLUMN edfi.SurveyQuestionResponse.Comment IS 'Additional information provided by the responder about the question in the survey.';
COMMENT ON COLUMN edfi.SurveyQuestionResponse.NoResponse IS 'Indicates there was no response to the question.';

-- Extended Properties [edfi].[SurveyQuestionResponseChoice] --
COMMENT ON TABLE edfi.SurveyQuestionResponseChoice IS 'The optional list of possible responses to a survey question.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseChoice.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseChoice.QuestionCode IS 'The identifying code for the question, unique for the survey.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseChoice.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseChoice.SortOrder IS 'Sort order of this ResponseChoice within the complete list of choices attached to a SurveyQuestion. If sort order doesn''t apply, the value of NumericValue or a unique, possibly sequential numeric value.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseChoice.NumericValue IS 'A valid numeric response. If paired with a TextValue, the numeric equivalent of the TextValue.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseChoice.TextValue IS 'A valid text response. If paired with a NumericValue, the text equivalent of the NumericValue.';

-- Extended Properties [edfi].[SurveyQuestionResponseSurveyQuestionMatrixElementResponse] --
COMMENT ON TABLE edfi.SurveyQuestionResponseSurveyQuestionMatrixElementResponse IS 'For matrix questions, the response for each row of the matrix.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseSurveyQuestionMatrixElementResponse.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseSurveyQuestionMatrixElementResponse.QuestionCode IS 'The identifying code for the question, unique for the survey.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseSurveyQuestionMatrixElementResponse.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseSurveyQuestionMatrixElementResponse.SurveyResponseIdentifier IS 'The identifier of the survey typically from the survey application.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseSurveyQuestionMatrixElementResponse.MatrixElement IS 'For matrix questions, the text identifying each row of the matrix.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseSurveyQuestionMatrixElementResponse.MaxNumericResponse IS 'The maximum score response to the question.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseSurveyQuestionMatrixElementResponse.MinNumericResponse IS 'The minimum score response to the question.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseSurveyQuestionMatrixElementResponse.NoResponse IS 'Indicates there was no response to the question.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseSurveyQuestionMatrixElementResponse.NumericResponse IS 'The numeric response to the question.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseSurveyQuestionMatrixElementResponse.TextResponse IS 'The text response(s) for the question.';

-- Extended Properties [edfi].[SurveyQuestionResponseValue] --
COMMENT ON TABLE edfi.SurveyQuestionResponseValue IS 'For free-form, single- or multiple-selection questions, one or more responses.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseValue.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseValue.QuestionCode IS 'The identifying code for the question, unique for the survey.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseValue.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseValue.SurveyResponseIdentifier IS 'The identifier of the survey typically from the survey application.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseValue.SurveyQuestionResponseValueIdentifier IS 'Primary key for the response value; a unique, usually sequential numeric value for a collection of responses, or potentially the value of NumericResponse for a single response.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseValue.DecimalResponse IS 'A decimal response to the question.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseValue.NumericResponse IS 'A numeric response to the question.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseValue.TextResponse IS 'A text response to the question.';

-- Extended Properties [edfi].[SurveyResponse] --
COMMENT ON TABLE edfi.SurveyResponse IS 'Responses to a Survey for named or anonymous persons.';
COMMENT ON COLUMN edfi.SurveyResponse.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveyResponse.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveyResponse.SurveyResponseIdentifier IS 'The identifier of the survey typically from the survey application.';
COMMENT ON COLUMN edfi.SurveyResponse.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.SurveyResponse.ElectronicMailAddress IS 'Email address of the respondent.';
COMMENT ON COLUMN edfi.SurveyResponse.FullName IS 'Full name of the respondent.';
COMMENT ON COLUMN edfi.SurveyResponse.Location IS 'Location of the respondent, often a city, district, or school.';
COMMENT ON COLUMN edfi.SurveyResponse.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.SurveyResponse.ResponseDate IS 'Date of the survey response.';
COMMENT ON COLUMN edfi.SurveyResponse.ResponseTime IS 'The amount of time in seconds it took for the respondent to complete the survey.';
COMMENT ON COLUMN edfi.SurveyResponse.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.SurveyResponse.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.SurveyResponse.StudentUSI IS 'A unique alphanumeric code assigned to a student.';

-- Extended Properties [edfi].[SurveyResponseEducationOrganizationTargetAssociation] --
COMMENT ON TABLE edfi.SurveyResponseEducationOrganizationTargetAssociation IS 'This association provides information about the survey being taken and the education organization the survey is about.';
COMMENT ON COLUMN edfi.SurveyResponseEducationOrganizationTargetAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.SurveyResponseEducationOrganizationTargetAssociation.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveyResponseEducationOrganizationTargetAssociation.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveyResponseEducationOrganizationTargetAssociation.SurveyResponseIdentifier IS 'The identifier of the survey typically from the survey application.';

-- Extended Properties [edfi].[SurveyResponsePersonTargetAssociation] --
COMMENT ON TABLE edfi.SurveyResponsePersonTargetAssociation IS 'The association provides information about the survey being taken and who the survey is about.';
COMMENT ON COLUMN edfi.SurveyResponsePersonTargetAssociation.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveyResponsePersonTargetAssociation.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.SurveyResponsePersonTargetAssociation.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.SurveyResponsePersonTargetAssociation.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveyResponsePersonTargetAssociation.SurveyResponseIdentifier IS 'The identifier of the survey typically from the survey application.';

-- Extended Properties [edfi].[SurveyResponseStaffTargetAssociation] --
COMMENT ON TABLE edfi.SurveyResponseStaffTargetAssociation IS 'The association provides information about the survey being taken and who the survey is about.';
COMMENT ON COLUMN edfi.SurveyResponseStaffTargetAssociation.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveyResponseStaffTargetAssociation.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.SurveyResponseStaffTargetAssociation.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveyResponseStaffTargetAssociation.SurveyResponseIdentifier IS 'The identifier of the survey typically from the survey application.';

-- Extended Properties [edfi].[SurveyResponseSurveyLevel] --
COMMENT ON TABLE edfi.SurveyResponseSurveyLevel IS 'Provides information about the respondents of a survey and how they can be grouped together.';
COMMENT ON COLUMN edfi.SurveyResponseSurveyLevel.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveyResponseSurveyLevel.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveyResponseSurveyLevel.SurveyResponseIdentifier IS 'The identifier of the survey typically from the survey application.';
COMMENT ON COLUMN edfi.SurveyResponseSurveyLevel.SurveyLevelDescriptorId IS 'Provides information about the respondents of a survey and how they can be grouped together.';

-- Extended Properties [edfi].[SurveySection] --
COMMENT ON TABLE edfi.SurveySection IS 'The section of questions for the survey.';
COMMENT ON COLUMN edfi.SurveySection.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveySection.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveySection.SurveySectionTitle IS 'The title or label for the survey section.';
COMMENT ON COLUMN edfi.SurveySection.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.SurveySection.EvaluationElementTitle IS 'The name or title of the evaluation element.';
COMMENT ON COLUMN edfi.SurveySection.EvaluationObjectiveTitle IS 'The name or title of the evaluation objective.';
COMMENT ON COLUMN edfi.SurveySection.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.SurveySection.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.SurveySection.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.SurveySection.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.SurveySection.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.SurveySection.TermDescriptorId IS 'The term for the session during the school year.';

-- Extended Properties [edfi].[SurveySectionAggregateResponse] --
COMMENT ON TABLE edfi.SurveySectionAggregateResponse IS 'The aggregate or average score across the surveying population for a survey section being used for performance evaluation.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.EvaluationDate IS 'The date for the person''s evaluation.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.EvaluationElementTitle IS 'The name or title of the evaluation element.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.EvaluationObjectiveTitle IS 'The name or title of the evaluation objective.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.EvaluationPeriodDescriptorId IS 'The period for the evaluation.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.EvaluationTitle IS 'The name or title of the evaluation.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.PerformanceEvaluationTitle IS 'An assigned unique identifier for the performance evaluation.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.PerformanceEvaluationTypeDescriptorId IS 'The type of performance evaluation conducted.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.SurveySectionTitle IS 'The title or label for the survey section.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.TermDescriptorId IS 'The term for the session during the school year.';
COMMENT ON COLUMN edfi.SurveySectionAggregateResponse.ScoreValue IS 'The score value for the aggregate survey section response.';

-- Extended Properties [edfi].[SurveySectionAssociation] --
COMMENT ON TABLE edfi.SurveySectionAssociation IS 'The section associated with the survey.';
COMMENT ON COLUMN edfi.SurveySectionAssociation.LocalCourseCode IS 'The local code assigned by the School that identifies the course offering provided for the instruction of students.';
COMMENT ON COLUMN edfi.SurveySectionAssociation.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveySectionAssociation.SchoolId IS 'The identifier assigned to a school. It must be distinct from any other identifier assigned to educational organizations, such as a LocalEducationAgencyId, to prevent duplication.';
COMMENT ON COLUMN edfi.SurveySectionAssociation.SchoolYear IS 'The identifier for the school year.';
COMMENT ON COLUMN edfi.SurveySectionAssociation.SectionIdentifier IS 'The local identifier assigned to a section.';
COMMENT ON COLUMN edfi.SurveySectionAssociation.SessionName IS 'The identifier for the calendar for the academic session.';
COMMENT ON COLUMN edfi.SurveySectionAssociation.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';

-- Extended Properties [edfi].[SurveySectionResponse] --
COMMENT ON TABLE edfi.SurveySectionResponse IS 'Optional information about the responses provided for a section of a survey.';
COMMENT ON COLUMN edfi.SurveySectionResponse.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveySectionResponse.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveySectionResponse.SurveyResponseIdentifier IS 'The identifier of the survey typically from the survey application.';
COMMENT ON COLUMN edfi.SurveySectionResponse.SurveySectionTitle IS 'The title or label for the survey section.';
COMMENT ON COLUMN edfi.SurveySectionResponse.SectionRating IS 'Numeric rating computed from the survey responses for the section.';

-- Extended Properties [edfi].[SurveySectionResponseEducationOrganizationTargetAssociation] --
COMMENT ON TABLE edfi.SurveySectionResponseEducationOrganizationTargetAssociation IS 'This association provides information about the survey section and the education organization the survey section is about.';
COMMENT ON COLUMN edfi.SurveySectionResponseEducationOrganizationTargetAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.SurveySectionResponseEducationOrganizationTargetAssociation.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveySectionResponseEducationOrganizationTargetAssociation.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveySectionResponseEducationOrganizationTargetAssociation.SurveyResponseIdentifier IS 'The identifier of the survey typically from the survey application.';
COMMENT ON COLUMN edfi.SurveySectionResponseEducationOrganizationTargetAssociation.SurveySectionTitle IS 'The title or label for the survey section.';

-- Extended Properties [edfi].[SurveySectionResponsePersonTargetAssociation] --
COMMENT ON TABLE edfi.SurveySectionResponsePersonTargetAssociation IS 'This association provides information about the survey section and the person the survey section is about.';
COMMENT ON COLUMN edfi.SurveySectionResponsePersonTargetAssociation.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveySectionResponsePersonTargetAssociation.PersonId IS 'A unique alphanumeric code assigned to a person.';
COMMENT ON COLUMN edfi.SurveySectionResponsePersonTargetAssociation.SourceSystemDescriptorId IS 'This descriptor defines the originating record source system for the person.';
COMMENT ON COLUMN edfi.SurveySectionResponsePersonTargetAssociation.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveySectionResponsePersonTargetAssociation.SurveyResponseIdentifier IS 'The identifier of the survey typically from the survey application.';
COMMENT ON COLUMN edfi.SurveySectionResponsePersonTargetAssociation.SurveySectionTitle IS 'The title or label for the survey section.';

-- Extended Properties [edfi].[SurveySectionResponseStaffTargetAssociation] --
COMMENT ON TABLE edfi.SurveySectionResponseStaffTargetAssociation IS 'This association provides information about the survey section and the staff the survey section is about.';
COMMENT ON COLUMN edfi.SurveySectionResponseStaffTargetAssociation.Namespace IS 'Namespace for the survey.';
COMMENT ON COLUMN edfi.SurveySectionResponseStaffTargetAssociation.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON COLUMN edfi.SurveySectionResponseStaffTargetAssociation.SurveyIdentifier IS 'The unique survey identifier from the survey tool.';
COMMENT ON COLUMN edfi.SurveySectionResponseStaffTargetAssociation.SurveyResponseIdentifier IS 'The identifier of the survey typically from the survey application.';
COMMENT ON COLUMN edfi.SurveySectionResponseStaffTargetAssociation.SurveySectionTitle IS 'The title or label for the survey section.';

-- Extended Properties [edfi].[TeachingCredentialBasisDescriptor] --
COMMENT ON TABLE edfi.TeachingCredentialBasisDescriptor IS 'An indication of the pre-determined criteria for granting the teaching credential that an individual holds.';
COMMENT ON COLUMN edfi.TeachingCredentialBasisDescriptor.TeachingCredentialBasisDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[TeachingCredentialDescriptor] --
COMMENT ON TABLE edfi.TeachingCredentialDescriptor IS 'This descriptor defines an indication of the category of a legal document giving authorization to perform teaching assignment services.';
COMMENT ON COLUMN edfi.TeachingCredentialDescriptor.TeachingCredentialDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[TechnicalSkillsAssessmentDescriptor] --
COMMENT ON TABLE edfi.TechnicalSkillsAssessmentDescriptor IS 'This descriptor defines the results of technical skills assessment aligned with industry recognized standards.';
COMMENT ON COLUMN edfi.TechnicalSkillsAssessmentDescriptor.TechnicalSkillsAssessmentDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[TelephoneNumberTypeDescriptor] --
COMMENT ON TABLE edfi.TelephoneNumberTypeDescriptor IS 'The type of communication number listed for an individual.';
COMMENT ON COLUMN edfi.TelephoneNumberTypeDescriptor.TelephoneNumberTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[TermDescriptor] --
COMMENT ON TABLE edfi.TermDescriptor IS 'A distinct period of time into which the academic year is divided. These could be “semesters”, “trimesters” or “quarters”, depending on the school or district’s academic calendar.';
COMMENT ON COLUMN edfi.TermDescriptor.TermDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[TitleIPartAParticipantDescriptor] --
COMMENT ON TABLE edfi.TitleIPartAParticipantDescriptor IS 'An indication of the type of Title I program, if any, in which the student is participating and served.';
COMMENT ON COLUMN edfi.TitleIPartAParticipantDescriptor.TitleIPartAParticipantDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[TitleIPartAProgramServiceDescriptor] --
COMMENT ON TABLE edfi.TitleIPartAProgramServiceDescriptor IS 'This descriptor defines the services provided by an education organization to populations of students associated with a Title I Part A program.';
COMMENT ON COLUMN edfi.TitleIPartAProgramServiceDescriptor.TitleIPartAProgramServiceDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[TitleIPartASchoolDesignationDescriptor] --
COMMENT ON TABLE edfi.TitleIPartASchoolDesignationDescriptor IS 'Denotes the Title I Part A designation for the school.';
COMMENT ON COLUMN edfi.TitleIPartASchoolDesignationDescriptor.TitleIPartASchoolDesignationDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[TransportationPublicExpenseEligibilityTypeDescriptor] --
COMMENT ON TABLE edfi.TransportationPublicExpenseEligibilityTypeDescriptor IS 'The primary type of eligibility for transporting a student at public expense.';
COMMENT ON COLUMN edfi.TransportationPublicExpenseEligibilityTypeDescriptor.TransportationPublicExpenseEligibilityTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[TransportationTypeDescriptor] --
COMMENT ON TABLE edfi.TransportationTypeDescriptor IS 'The mode or type of transportation utilized by a student to commute to and from school';
COMMENT ON COLUMN edfi.TransportationTypeDescriptor.TransportationTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[TravelDayofWeekDescriptor] --
COMMENT ON TABLE edfi.TravelDayofWeekDescriptor IS 'Specifies the day(s) of the week on which student transportation occurs.';
COMMENT ON COLUMN edfi.TravelDayofWeekDescriptor.TravelDayofWeekDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[TravelDirectionDescriptor] --
COMMENT ON TABLE edfi.TravelDirectionDescriptor IS 'Indicates the direction of travel for the student transportation route (e.g., to school, from school).';
COMMENT ON COLUMN edfi.TravelDirectionDescriptor.TravelDirectionDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[TribalAffiliationDescriptor] --
COMMENT ON TABLE edfi.TribalAffiliationDescriptor IS 'An American Indian tribe with which an individual is affiliated.';
COMMENT ON COLUMN edfi.TribalAffiliationDescriptor.TribalAffiliationDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[VisaDescriptor] --
COMMENT ON TABLE edfi.VisaDescriptor IS 'An indicator of a non-U.S. citizen''s Visa type.';
COMMENT ON COLUMN edfi.VisaDescriptor.VisaDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[WeaponDescriptor] --
COMMENT ON TABLE edfi.WeaponDescriptor IS 'This descriptor defines the types of weapon used during an incident.';
COMMENT ON COLUMN edfi.WeaponDescriptor.WeaponDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

-- Extended Properties [edfi].[WithdrawReasonDescriptor] --
COMMENT ON TABLE edfi.WithdrawReasonDescriptor IS 'The descriptor holds the reason why the applicant withdrew the application.';
COMMENT ON COLUMN edfi.WithdrawReasonDescriptor.WithdrawReasonDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';

