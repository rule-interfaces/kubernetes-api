#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Kubernetes_Contracts_9
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KubernetesContracts9.Storage.V1.CsiDrivers.List.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiDrivers.List.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiDrivers.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiDrivers.Watch.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiDrivers.Create.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiDrivers.Create.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiDrivers.DeleteCollection.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiDrivers.DeleteCollection.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiDrivers.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiDrivers.Get.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiDrivers.Replace.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiDrivers.Replace.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiDrivers.Patch.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiDrivers.Patch.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiDrivers.Delete.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiDrivers.Delete.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiNodes.Status.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiNodes.Status.Get.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiNodes.Status.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiNodes.Status.Replace.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiNodes.Status.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiNodes.Status.Patch.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiNodes.List.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiNodes.List.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiNodes.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiNodes.Watch.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiNodes.Create.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiNodes.Create.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiNodes.DeleteCollection.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiNodes.DeleteCollection.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiNodes.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiNodes.Get.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiNodes.Replace.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiNodes.Replace.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiNodes.Patch.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiNodes.Patch.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiNodes.Delete.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiNodes.Delete.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiStorageCapacities.List.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiStorageCapacities.List.route) }
            Self.record("KubernetesContracts9.Storage.V1.CsiStorageCapacities.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.CsiStorageCapacities.Watch.route) }
            Self.record("KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.List.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Watch.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Create.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.DeleteCollection.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Get.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Replace.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Patch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Patch.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Delete.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.StorageClasses.List.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.StorageClasses.List.route) }
            Self.record("KubernetesContracts9.Storage.V1.StorageClasses.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.StorageClasses.Watch.route) }
            Self.record("KubernetesContracts9.Storage.V1.StorageClasses.Create.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.StorageClasses.Create.route) }
            Self.record("KubernetesContracts9.Storage.V1.StorageClasses.DeleteCollection.route", expected: 2) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.StorageClasses.DeleteCollection.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.StorageClasses.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.StorageClasses.Get.route) }
            Self.record("KubernetesContracts9.Storage.V1.StorageClasses.Replace.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.StorageClasses.Replace.route) }
            Self.record("KubernetesContracts9.Storage.V1.StorageClasses.Patch.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.StorageClasses.Patch.route) }
            Self.record("KubernetesContracts9.Storage.V1.StorageClasses.Delete.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.StorageClasses.Delete.route) }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Get.route) }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Replace.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Patch.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttachments.List.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttachments.List.route) }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttachments.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttachments.Watch.route) }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttachments.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttachments.Create.route) }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttachments.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttachments.DeleteCollection.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttachments.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttachments.Get.route) }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttachments.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttachments.Replace.route) }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttachments.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttachments.Patch.route) }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttachments.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttachments.Delete.route) }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttributesClasses.List.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttributesClasses.List.route) }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Watch.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Create.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttributesClasses.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttributesClasses.DeleteCollection.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Get.route) }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Replace.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Patch.route) }
            Self.record("KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Delete.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.Watch.CsiDrivers.GetQuery.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.Watch.CsiDrivers.GetQuery.route) }
            Self.record("KubernetesContracts9.Storage.V1.Watch.CsiDrivers.GetName.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.Watch.CsiDrivers.GetName.route) }
            Self.record("KubernetesContracts9.Storage.V1.Watch.CsiNodes.GetQuery.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.Watch.CsiNodes.GetQuery.route) }
            Self.record("KubernetesContracts9.Storage.V1.Watch.CsiNodes.GetName.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.Watch.CsiNodes.GetName.route) }
            Self.record("KubernetesContracts9.Storage.V1.Watch.CsiStorageCapacities.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.Watch.CsiStorageCapacities.Get.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.Watch.Namespaces.CsiStorageCapacities.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.Watch.Namespaces.CsiStorageCapacities.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.Watch.Namespaces.CsiStorageCapacities.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.Watch.Namespaces.CsiStorageCapacities.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.Watch.StorageClasses.GetQuery.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.Watch.StorageClasses.GetQuery.route) }
            Self.record("KubernetesContracts9.Storage.V1.Watch.StorageClasses.GetName.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.Watch.StorageClasses.GetName.route) }
            Self.record("KubernetesContracts9.Storage.V1.Watch.VolumeAttachments.GetQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.Watch.VolumeAttachments.GetQuery.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.Watch.VolumeAttachments.GetName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.Watch.VolumeAttachments.GetName.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.Watch.VolumeAttributesClasses.GetQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.Watch.VolumeAttributesClasses.GetQuery.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.Watch.VolumeAttributesClasses.GetName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts9.Storage.V1.Watch.VolumeAttributesClasses.GetName.route)
            }
            Self.record("KubernetesContracts9.Storage.V1.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.V1.Get.route) }
            Self.record("KubernetesContracts9.Storage.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Storage.Get.route) }
            Self.record("KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Status.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Status.Get.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Status.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Status.Replace.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Status.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Status.Patch.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.List.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Watch.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Create.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.DeleteCollection.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Get.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Replace.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Patch.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1.StorageVersionMigrations.Delete.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1.Watch.StorageVersionMigrations.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1.Watch.StorageVersionMigrations.GetQuery.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1.Watch.StorageVersionMigrations.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1.Watch.StorageVersionMigrations.GetName.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storagemigration.V1.Get.route) }
            Self.record("KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Status.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Status.Get.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Status.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Status.Replace.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Status.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Status.Patch.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.List.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Watch.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Create.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.DeleteCollection.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Get.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Replace.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Patch.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Delete.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1beta1.Watch.StorageVersionMigrations.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1beta1.Watch.StorageVersionMigrations.GetQuery.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1beta1.Watch.StorageVersionMigrations.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts9.Storagemigration.V1beta1.Watch.StorageVersionMigrations.GetName.route)
            }
            Self.record("KubernetesContracts9.Storagemigration.V1beta1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storagemigration.V1beta1.Get.route) }
            Self.record("KubernetesContracts9.Storagemigration.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts9.Storagemigration.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("KubernetesContracts9.Logs.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Logs.Get.route) }
            Self.record("KubernetesContracts9.Logs.GetLogpath.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Logs.GetLogpath.route) }
            Self.record("KubernetesContracts9.Openid.V1.Jwks.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Openid.V1.Jwks.Get.route) }
            Self.record("KubernetesContracts9.Version.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts9.Version.Get.route) }
        }
    }
#endif
