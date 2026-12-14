-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.

-- Adds the resource claims for the Individualized Graduation Plan content that is new in Data Standard 6.2: the seven
-- descriptors as children of the existing systemDescriptors claim, and studentGraduationPlan as a child of the
-- existing relationshipBasedData claim, next to graduationPlan and studentAcademicRecord. Neither parent claim is
-- modified, so their authorization metadata (RelationshipsWithEdOrgsAndPeople for relationshipBasedData) and claim
-- set assignments are kept as they are and apply to the new resources.
--
-- This script is intentionally hand-written instead of generated from the XML like the 2800 script: the generated
-- shape would re-apply the parent claim metadata. The XML next to it describes the same change.
BEGIN
    DECLARE
        @claimId AS INT,
        @claimName AS nvarchar(max),
        @resourceName AS nvarchar(255),
        @parentClaimName AS nvarchar(850),
        @parentResourceClaimId AS INT,
        @existingParentResourceClaimId AS INT,
        @msg AS nvarchar(max)

    DECLARE @newClaims TABLE (ResourceName nvarchar(255) NOT NULL, ParentClaimName nvarchar(850) NOT NULL)

    INSERT INTO @newClaims (ResourceName, ParentClaimName)
    VALUES
        ('choiceStatusDescriptor', 'http://ed-fi.org/ods/identity/claims/domains/systemDescriptors'),
        ('meetingTypeDescriptor', 'http://ed-fi.org/ods/identity/claims/domains/systemDescriptors'),
        ('participantTypeDescriptor', 'http://ed-fi.org/ods/identity/claims/domains/systemDescriptors'),
        ('participationMethodDescriptor', 'http://ed-fi.org/ods/identity/claims/domains/systemDescriptors'),
        ('planChoiceTypeDescriptor', 'http://ed-fi.org/ods/identity/claims/domains/systemDescriptors'),
        ('planDesignationDescriptor', 'http://ed-fi.org/ods/identity/claims/domains/systemDescriptors'),
        ('planGoalTypeDescriptor', 'http://ed-fi.org/ods/identity/claims/domains/systemDescriptors'),
        ('studentGraduationPlan', 'http://ed-fi.org/ods/identity/claims/domains/relationshipBasedData')

    SELECT TOP 1 @parentClaimName = n.ParentClaimName
    FROM @newClaims n
    WHERE NOT EXISTS (SELECT 1 FROM dbo.ResourceClaims rc WHERE rc.ClaimName = n.ParentClaimName)

    IF @parentClaimName IS NOT NULL
        BEGIN
            SET @msg = 'Resource claim does not exist: ''' + @parentClaimName + '''. Run the earlier security metadata scripts first.';
            THROW 50000, @msg, 1
        END

    BEGIN TRANSACTION

    WHILE EXISTS (SELECT 1 FROM @newClaims)
    BEGIN
        SELECT TOP 1 @resourceName = ResourceName, @parentClaimName = ParentClaimName
        FROM @newClaims
        ORDER BY ResourceName

        DELETE FROM @newClaims WHERE ResourceName = @resourceName

        SET @claimName = 'http://ed-fi.org/ods/identity/claims/ed-fi/' + @resourceName
        SET @claimId = NULL
        SET @existingParentResourceClaimId = NULL

        SELECT @parentResourceClaimId = ResourceClaimId
        FROM dbo.ResourceClaims
        WHERE ClaimName = @parentClaimName

        SELECT @claimId = ResourceClaimId, @existingParentResourceClaimId = ParentResourceClaimId
        FROM dbo.ResourceClaims
        WHERE ClaimName = @claimName

        IF @claimId IS NULL
            BEGIN
                PRINT 'Creating new claim: ' + @claimName

                INSERT INTO dbo.ResourceClaims(ResourceName, ClaimName, ParentResourceClaimId)
                VALUES (@resourceName, @claimName, @parentResourceClaimId)
            END

        ELSE
            BEGIN
                IF @parentResourceClaimId != @existingParentResourceClaimId OR @existingParentResourceClaimId IS NULL
                BEGIN
                    PRINT 'Moving claim ''' + @claimName + ''' (ResourceClaimId=' + CONVERT(nvarchar, @claimId) + ') to be a child of a different resource claim (from ResourceClaimId=' + CONVERT(nvarchar, COALESCE(@existingParentResourceClaimId, 0)) + ' to ResourceClaimId=' + CONVERT(nvarchar, @parentResourceClaimId) + ')'

                    UPDATE dbo.ResourceClaims
                    SET ParentResourceClaimId = @parentResourceClaimId
                    WHERE ResourceClaimId = @claimId
                END
            END
    END

    COMMIT TRANSACTION
END
