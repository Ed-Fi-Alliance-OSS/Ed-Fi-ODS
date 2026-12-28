// SPDX-License-Identifier: Apache-2.0
// Licensed to the Ed-Fi Alliance under one or more agreements.
// The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
// See the LICENSE and NOTICES files in the project root for more information.

using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using EdFi.Ods.Common;
using EdFi.Ods.Common.Context;
using EdFi.Ods.Common.Dependencies;
using EdFi.Ods.Common.Infrastructure.Repositories;
using EdFi.Ods.Common.Repositories;
using EdFi.Ods.Common.Security.Claims;
using EdFi.Ods.Common.Serialization;
using FakeItEasy;
using MessagePack;
using Microsoft.AspNetCore.Http;
using NHibernate;
using NHibernate.Context;
using NHibernate.Dialect;
using NHibernate.Driver;
using NHibernate.Engine;
using NHibernate.Mapping.ByCode;
using NUnit.Framework;
using Shouldly;
using Cascade = NHibernate.Mapping.ByCode.Cascade;
using ISession = NHibernate.ISession;
using NHibernateConfiguration = NHibernate.Cfg.Configuration;

namespace EdFi.Ods.Tests.EdFi.Ods.Common.Repositories;

/// <summary>
/// Uses an actual NHibernate session factory (no database connection is opened) because the behavior under test depends
/// on how NHibernate associates the deserialized entity with the current session.
/// </summary>
[TestFixture]
public class EntityDeserializerTests
{
    private static readonly MessagePackSerializerOptions _storageOptions =
        MessagePackSerializerOptions.Standard.WithCompression(MessagePackCompression.Lz4BlockArray);

    private ISessionFactory _sessionFactory;
    private ISession _session;
    private ISessionFactoryImplementor _originalSessionFactory;

    [OneTimeSetUp]
    public void OneTimeSetUp()
    {
        var mapper = new ModelMapper();

        mapper.Class<Widget>(
            c =>
            {
                c.Id(x => x.Id, m => m.Generator(Generators.Assigned));
                c.Property(x => x.Name);
                c.Set(x => x.Parts, MapChildren, r => r.OneToMany());
                c.Set(x => x.Labels, MapChildren, r => r.OneToMany());
            });

        mapper.Class<WidgetPart>(
            c =>
            {
                c.Id(x => x.Id, m => m.Generator(Generators.Assigned));
                c.Set(x => x.Screws, MapChildren, r => r.OneToMany());
            });

        mapper.Class<WidgetLabel>(c => c.Id(x => x.Id, m => m.Generator(Generators.Assigned)));
        mapper.Class<WidgetPartScrew>(c => c.Id(x => x.Id, m => m.Generator(Generators.Assigned)));

        var configuration = new NHibernateConfiguration()
            .SetProperty(NHibernate.Cfg.Environment.Dialect, typeof(MsSql2012Dialect).AssemblyQualifiedName)
            .SetProperty(NHibernate.Cfg.Environment.ConnectionDriver, typeof(MicrosoftDataSqlClientDriver).AssemblyQualifiedName)
            .SetProperty(NHibernate.Cfg.Environment.ConnectionString, "Server=not-used")
            .SetProperty(NHibernate.Cfg.Environment.Hbm2ddlKeyWords, "none")
            .SetProperty(NHibernate.Cfg.Environment.CurrentSessionContextClass, "async_local");

        configuration.AddMapping(mapper.CompileMappingForAllExplicitlyAddedEntities());

        _sessionFactory = configuration.BuildSessionFactory();

        _originalSessionFactory = GeneratedArtifactStaticDependencies.SessionFactory;
        GeneratedArtifactStaticDependencies.Resolvers.Set(() => (ISessionFactoryImplementor) _sessionFactory);

        void MapChildren<TParent, TChild>(ISetPropertiesMapper<TParent, TChild> children)
        {
            children.Key(k => k.Column("ParentId"));
            children.Inverse(true);
            children.Cascade(Cascade.All | Cascade.DeleteOrphans);
        }
    }

    [OneTimeTearDown]
    public void OneTimeTearDown()
    {
        GeneratedArtifactStaticDependencies.Resolvers.Set(() => _originalSessionFactory);
        _sessionFactory?.Dispose();
    }

    [SetUp]
    public void SetUp()
    {
        _session = _sessionFactory.OpenSession();
        CurrentSessionContext.Bind(_session);
    }

    [TearDown]
    public void TearDown()
    {
        CurrentSessionContext.Unbind(_sessionFactory);
        _session.Dispose();
    }

    [TestCase("POST")]
    [TestCase("PUT")]
    [TestCase("DELETE")]
    public async Task Should_not_use_stored_data_that_lacks_a_collection_when_modifying(string httpMethod)
    {
        var storedData = Store(
            new WidgetBeforeLabels { Id = 1, Name = "Stored", Parts = [new WidgetPart { Id = 10 }] });

        var entity = await CreateDeserializer(httpMethod).DeserializeAsync<Widget>(storedData);

        entity.ShouldBeNull();
        ShouldHaveNothingInSession();
    }

    [Test]
    public async Task Should_not_use_stored_data_with_a_child_that_lacks_a_collection_when_modifying()
    {
        var storedData = Store(
            new WidgetBeforeScrews { Id = 1, Name = "Stored", Parts = [new WidgetPartBeforeScrews { Id = 10 }], Labels = [] });

        var entity = await CreateDeserializer(HttpMethods.Put).DeserializeAsync<Widget>(storedData);

        entity.ShouldBeNull();
        ShouldHaveNothingInSession();
    }

    [Test]
    public async Task Should_use_stored_data_that_lacks_a_collection_when_reading()
    {
        var storedData = Store(
            new WidgetBeforeLabels { Id = 1, Name = "Stored", Parts = [new WidgetPart { Id = 10 }] });

        var entity = await CreateDeserializer(HttpMethods.Get).DeserializeAsync<Widget>(storedData);

        entity.Name.ShouldBe("Stored");
        entity.Parts.Single().Id.ShouldBe(10);
        entity.Labels.ShouldBeEmpty();
    }

    [Test]
    public async Task Should_use_stored_data_with_all_the_collections_when_modifying()
    {
        var storedData = Store(
            new Widget
            {
                Id = 1,
                Name = "Stored",
                Parts = new HashSet<WidgetPart> { new() { Id = 10 } },
                Labels = new HashSet<WidgetLabel>()
            });

        var entity = await CreateDeserializer(HttpMethods.Put).DeserializeAsync<Widget>(storedData);

        entity.Name.ShouldBe("Stored");
        entity.Parts.Single().Id.ShouldBe(10);
        _session.Contains(entity).ShouldBeTrue();
        _session.Contains(entity.Parts.Single()).ShouldBeTrue();
    }

    private void ShouldHaveNothingInSession()
    {
        _session.Statistics.EntityCount.ShouldBe(0);
        _session.Statistics.CollectionCount.ShouldBe(0);
    }

    private EntityDeserializer CreateDeserializer(string httpMethod)
    {
        var contextProvider = A.Fake<IContextProvider<DataManagementResourceContext>>();
        A.CallTo(() => contextProvider.Get()).Returns(new DataManagementResourceContext(null, httpMethod));

        return new EntityDeserializer([], _sessionFactory, contextProvider, A.Fake<IDeserializationContextProvider>());
    }

    private static IItemRawData Store<T>(T item)
    {
        // The stored data starts with the last modified date
        byte[] lastModifiedDate = BitConverter.GetBytes(DateTime.UtcNow.ToBinary());

        var itemRawData = A.Fake<IItemRawData>();
        itemRawData.AggregateData = [.. lastModifiedDate, .. MessagePackSerializer.Serialize(item, _storageOptions)];

        return itemRawData;
    }

    private static ICollection<T> Reattach<T>(ICollection<T> collection, object parent, string propertyName)
    {
        if (collection is DeserializedPersistentGenericSet<T> set)
        {
            set.Reattach(parent, propertyName);
        }

        return collection;
    }

    [MessagePackObject(SuppressSourceGeneration = true)]
    public class WidgetBeforeLabels
    {
        [Key(0)]
        public int Id { get; set; }

        [Key(1)]
        public string Name { get; set; }

        [Key(2)]
        public List<WidgetPart> Parts { get; set; }
    }

    [MessagePackObject(SuppressSourceGeneration = true)]
    public class WidgetBeforeScrews
    {
        [Key(0)]
        public int Id { get; set; }

        [Key(1)]
        public string Name { get; set; }

        [Key(2)]
        public List<WidgetPartBeforeScrews> Parts { get; set; }

        [Key(3)]
        public List<WidgetLabel> Labels { get; set; }
    }

    [MessagePackObject(SuppressSourceGeneration = true)]
    public class WidgetPartBeforeScrews
    {
        [Key(0)]
        public int Id { get; set; }
    }

    [MessagePackObject(SuppressSourceGeneration = true)]
    public class Widget
    {
        private ICollection<WidgetPart> _parts = new HashSet<WidgetPart>();
        private ICollection<WidgetLabel> _labels = new HashSet<WidgetLabel>();

        [Key(0)]
        public virtual int Id { get; set; }

        [Key(1)]
        public virtual string Name { get; set; }

        [Key(2)]
        [MessagePackFormatter(typeof(PersistentCollectionFormatter<WidgetPart>))]
        public virtual ICollection<WidgetPart> Parts
        {
            get => Reattach(_parts, this, nameof(Parts));
            set => _parts = value;
        }

        [Key(3)]
        [MessagePackFormatter(typeof(PersistentCollectionFormatter<WidgetLabel>))]
        public virtual ICollection<WidgetLabel> Labels
        {
            get => Reattach(_labels, this, nameof(Labels));
            set => _labels = value;
        }
    }

    [MessagePackObject(SuppressSourceGeneration = true)]
    public class WidgetPart : IChildEntity
    {
        private ICollection<WidgetPartScrew> _screws = new HashSet<WidgetPartScrew>();

        [Key(0)]
        public virtual int Id { get; set; }

        [Key(1)]
        [MessagePackFormatter(typeof(PersistentCollectionFormatter<WidgetPartScrew>))]
        public virtual ICollection<WidgetPartScrew> Screws
        {
            get => Reattach(_screws, this, nameof(Screws));
            set => _screws = value;
        }

        public virtual void SetParent(object value) { }
    }

    [MessagePackObject(SuppressSourceGeneration = true)]
    public class WidgetLabel : IChildEntity
    {
        [Key(0)]
        public virtual int Id { get; set; }

        public virtual void SetParent(object value) { }
    }

    [MessagePackObject(SuppressSourceGeneration = true)]
    public class WidgetPartScrew : IChildEntity
    {
        [Key(0)]
        public virtual int Id { get; set; }

        public virtual void SetParent(object value) { }
    }
}
