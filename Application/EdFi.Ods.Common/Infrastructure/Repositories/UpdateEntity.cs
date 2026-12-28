// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.Threading;
using System.Threading.Tasks;
using EdFi.Ods.Common.Context;
using EdFi.Ods.Common.Models.Domain;
using EdFi.Ods.Common.Repositories;
using NHibernate;

namespace EdFi.Ods.Common.Infrastructure.Repositories
{
    public class UpdateEntity<TEntity> : NHibernateRepositoryOperationBase, IUpdateEntity<TEntity>
        where TEntity : DomainObjectBase, IHasIdentifier, IDateVersionedEntity
    {
        public UpdateEntity(ISessionFactory sessionFactory)
            : base(sessionFactory) { }

        public async Task UpdateAsync(TEntity persistentEntity, CancellationToken cancellationToken)
        {
            using (new SessionScope(SessionFactory))
            {
                // Save the current date/time to context for absolute date/time consistency within the aggregate
                CallContext.SetData("CurrentDateTime", DateTime.UtcNow);

                // Save the incoming entity
                using (ITransaction trans = Session.BeginTransaction())
                {
                    // If the entity supports key changes and a key change is being made...
                    if (persistentEntity is IHasCascadableKeyValues { OriginalKeyValues: not null } persistentEntityWithKeyValues)
                    {
                        // Restore the original key values to prevent NHibernate from handling the key change portion of the update
                        persistentEntityWithKeyValues.RestoreOriginalKeyValues();
                    }

                    await Session.UpdateAsync(persistentEntity, cancellationToken);
                    await trans.CommitAsync(cancellationToken);
                }

                // Clear the contextual current date/time explicitly
                CallContext.SetData("CurrentDateTime", null);
            }
        }
    }
}
