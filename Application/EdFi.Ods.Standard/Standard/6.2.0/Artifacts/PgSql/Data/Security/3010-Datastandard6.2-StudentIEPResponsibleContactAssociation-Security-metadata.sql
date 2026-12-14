-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.

-- Adds the resource claim for the association that is new in Data Standard 6.2 as a child of the existing
-- specialEducation claim, next to the other Special Education Data Model resources. The specialEducation claim
-- itself is not modified, so its authorization metadata (RelationshipsWithEdOrgsAndPeople) and claim set
-- assignments are kept as they are and apply to the new resource.
--
-- This script is intentionally hand-written instead of generated from the XML like the 2800 script: the generated
-- shape would re-apply the specialEducation metadata. The XML next to it describes the same change.
DO $$
DECLARE
    claim_id INTEGER;
    claim_name VARCHAR(2048);
    parent_resource_claim_id INTEGER;
    existing_parent_resource_claim_id INTEGER;
BEGIN
    SELECT ResourceClaimId INTO parent_resource_claim_id
    FROM dbo.ResourceClaims
    WHERE ClaimName = 'http://ed-fi.org/ods/identity/claims/ed-fi/specialEducation';

    IF parent_resource_claim_id IS NULL THEN
        RAISE EXCEPTION 'Resource claim does not exist: ''http://ed-fi.org/ods/identity/claims/ed-fi/specialEducation''. Run the earlier security metadata scripts first.';
    END IF;

    ----------------------------------------------------------------------------------------------------------------------------
    -- Resource Claim: 'http://ed-fi.org/ods/identity/claims/ed-fi/studentIEPResponsibleContactAssociation'
    ----------------------------------------------------------------------------------------------------------------------------
    claim_name := 'http://ed-fi.org/ods/identity/claims/ed-fi/studentIEPResponsibleContactAssociation';
    claim_id := NULL;

    SELECT ResourceClaimId, ParentResourceClaimId INTO claim_id, existing_parent_resource_claim_id
    FROM dbo.ResourceClaims
    WHERE ClaimName = claim_name;

    IF claim_id IS NULL THEN
        RAISE NOTICE 'Creating new claim: %', claim_name;

        INSERT INTO dbo.ResourceClaims(ResourceName, ClaimName, ParentResourceClaimId)
        VALUES ('studentIEPResponsibleContactAssociation', 'http://ed-fi.org/ods/identity/claims/ed-fi/studentIEPResponsibleContactAssociation', parent_resource_claim_id);

    ELSIF existing_parent_resource_claim_id IS NULL OR parent_resource_claim_id != existing_parent_resource_claim_id THEN
        RAISE NOTICE USING MESSAGE = 'Moving claim ''' || claim_name || ''' (ResourceClaimId=' || claim_id || ') to be a child of a different resource claim (from ResourceClaimId=' || COALESCE(existing_parent_resource_claim_id, 0) || ' to ResourceClaimId=' || parent_resource_claim_id || ')';

        UPDATE dbo.ResourceClaims
        SET ParentResourceClaimId = parent_resource_claim_id
        WHERE ResourceClaimId = claim_id;
    END IF;
END $$;