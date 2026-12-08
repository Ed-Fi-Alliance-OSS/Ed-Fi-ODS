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
DO $$
DECLARE
    claim_id INTEGER;
    claim_name VARCHAR(2048);
    resource_name VARCHAR(255);
    parent_claim_name VARCHAR(850);
    parent_resource_claim_id INTEGER;
    existing_parent_resource_claim_id INTEGER;
    system_descriptors_claim_name CONSTANT VARCHAR(850) := 'http://ed-fi.org/ods/identity/claims/domains/systemDescriptors';
    relationship_based_data_claim_name CONSTANT VARCHAR(850) := 'http://ed-fi.org/ods/identity/claims/domains/relationshipBasedData';
BEGIN
    FOREACH parent_claim_name IN ARRAY ARRAY[system_descriptors_claim_name, relationship_based_data_claim_name] LOOP
        IF NOT EXISTS (SELECT 1 FROM dbo.ResourceClaims WHERE ClaimName = parent_claim_name) THEN
            RAISE EXCEPTION 'Resource claim does not exist: ''%''. Run the earlier security metadata scripts first.', parent_claim_name;
        END IF;
    END LOOP;

    FOREACH resource_name IN ARRAY ARRAY[
        'choiceStatusDescriptor',
        'meetingTypeDescriptor',
        'participantTypeDescriptor',
        'participationMethodDescriptor',
        'planChoiceTypeDescriptor',
        'planDesignationDescriptor',
        'planGoalTypeDescriptor',
        'studentGraduationPlan'] LOOP

        parent_claim_name := CASE resource_name
            WHEN 'studentGraduationPlan' THEN relationship_based_data_claim_name
            ELSE system_descriptors_claim_name
        END;

        claim_name := 'http://ed-fi.org/ods/identity/claims/ed-fi/' || resource_name;
        claim_id := NULL;
        existing_parent_resource_claim_id := NULL;

        SELECT ResourceClaimId INTO parent_resource_claim_id
        FROM dbo.ResourceClaims
        WHERE ClaimName = parent_claim_name;

        SELECT ResourceClaimId, ParentResourceClaimId INTO claim_id, existing_parent_resource_claim_id
        FROM dbo.ResourceClaims
        WHERE ClaimName = claim_name;

        IF claim_id IS NULL THEN
            RAISE NOTICE 'Creating new claim: %', claim_name;

            INSERT INTO dbo.ResourceClaims(ResourceName, ClaimName, ParentResourceClaimId)
            VALUES (resource_name, claim_name, parent_resource_claim_id);

        ELSIF existing_parent_resource_claim_id IS NULL OR parent_resource_claim_id != existing_parent_resource_claim_id THEN
            RAISE NOTICE USING MESSAGE = 'Moving claim ''' || claim_name || ''' (ResourceClaimId=' || claim_id || ') to be a child of a different resource claim (from ResourceClaimId=' || COALESCE(existing_parent_resource_claim_id, 0) || ' to ResourceClaimId=' || parent_resource_claim_id || ')';

            UPDATE dbo.ResourceClaims
            SET ParentResourceClaimId = parent_resource_claim_id
            WHERE ResourceClaimId = claim_id;
        END IF;
    END LOOP;
END $$;
