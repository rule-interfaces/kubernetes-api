#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Kubernetes_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.GetNamespaceNameQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.GetNamespaceNameQuery.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.PostNamespaceNameQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.PostNamespaceNameQuery.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.PutNamespaceNameQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.PutNamespaceNameQuery.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.PatchNamespaceNameQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.PatchNamespaceNameQuery.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.DeleteNamespaceNameQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.DeleteNamespaceNameQuery.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.HeadNamespaceNameQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.HeadNamespaceNameQuery.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.OptionsNamespaceNameQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.OptionsNamespaceNameQuery.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.GetNamespaceNamePath.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.GetNamespaceNamePath.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.PostNamespaceNamePath.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.PostNamespaceNamePath.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.PutNamespaceNamePath.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.PutNamespaceNamePath.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.PatchNamespaceNamePath.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.PatchNamespaceNamePath.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.DeleteNamespaceNamePath.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.DeleteNamespaceNamePath.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.HeadNamespaceNamePath.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.HeadNamespaceNamePath.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.OptionsNamespaceNamePath.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Proxy.OptionsNamespaceNamePath.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Status.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Status.Get.route) }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Status.Replace.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Status.Patch.route", expected: 4) { Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Status.Patch.route) }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.List.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.List.route) }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Watch.route) }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Create.route) }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.DeleteCollection.route)
            }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Get.route) }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Replace.route) }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Patch.route) }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Services.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Services.Delete.route) }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Finalize.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Finalize.Replace.route) }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Status.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Status.Get.route) }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Status.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Status.Replace.route) }
            Self.record("KubernetesContracts2.Core.V1.Namespaces.Status.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Core.V1.Namespaces.Status.Patch.route) }
            Self.record("KubernetesContracts2.Resource.V1.DeviceClasses.List.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceClasses.List.route) }
            Self.record("KubernetesContracts2.Resource.V1.DeviceClasses.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceClasses.Watch.route) }
            Self.record("KubernetesContracts2.Resource.V1.DeviceClasses.Create.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceClasses.Create.route) }
            Self.record("KubernetesContracts2.Resource.V1.DeviceClasses.DeleteCollection.route", expected: 2) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceClasses.DeleteCollection.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.DeviceClasses.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceClasses.Get.route) }
            Self.record("KubernetesContracts2.Resource.V1.DeviceClasses.Replace.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceClasses.Replace.route) }
            Self.record("KubernetesContracts2.Resource.V1.DeviceClasses.Patch.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceClasses.Patch.route) }
            Self.record("KubernetesContracts2.Resource.V1.DeviceClasses.Delete.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceClasses.Delete.route) }
            Self.record("KubernetesContracts2.Resource.V1.DeviceTaintRules.Status.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceTaintRules.Status.Get.route) }
            Self.record("KubernetesContracts2.Resource.V1.DeviceTaintRules.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceTaintRules.Status.Replace.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.DeviceTaintRules.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceTaintRules.Status.Patch.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.DeviceTaintRules.List.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceTaintRules.List.route) }
            Self.record("KubernetesContracts2.Resource.V1.DeviceTaintRules.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceTaintRules.Watch.route) }
            Self.record("KubernetesContracts2.Resource.V1.DeviceTaintRules.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceTaintRules.Create.route) }
            Self.record("KubernetesContracts2.Resource.V1.DeviceTaintRules.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceTaintRules.DeleteCollection.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.DeviceTaintRules.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceTaintRules.Get.route) }
            Self.record("KubernetesContracts2.Resource.V1.DeviceTaintRules.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceTaintRules.Replace.route) }
            Self.record("KubernetesContracts2.Resource.V1.DeviceTaintRules.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceTaintRules.Patch.route) }
            Self.record("KubernetesContracts2.Resource.V1.DeviceTaintRules.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Resource.V1.DeviceTaintRules.Delete.route) }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Status.Get.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Status.Replace.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Status.Patch.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.List.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Watch.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Create.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.DeleteCollection.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Get.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Replace.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Patch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Patch.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaims.Delete.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.List.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.Watch.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.Create.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.DeleteCollection.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.Get.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.Replace.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.Patch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.Patch.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Namespaces.ResourceClaimTemplates.Delete.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.ResourceClaims.List.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.ResourceClaims.List.route) }
            Self.record("KubernetesContracts2.Resource.V1.ResourceClaims.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.ResourceClaims.Watch.route) }
            Self.record("KubernetesContracts2.Resource.V1.ResourceClaimTemplates.List.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Resource.V1.ResourceClaimTemplates.List.route) }
            Self.record("KubernetesContracts2.Resource.V1.ResourceClaimTemplates.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Resource.V1.ResourceClaimTemplates.Watch.route) }
            Self.record("KubernetesContracts2.Resource.V1.ResourceSlices.List.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.ResourceSlices.List.route) }
            Self.record("KubernetesContracts2.Resource.V1.ResourceSlices.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.ResourceSlices.Watch.route) }
            Self.record("KubernetesContracts2.Resource.V1.ResourceSlices.Create.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.ResourceSlices.Create.route) }
            Self.record("KubernetesContracts2.Resource.V1.ResourceSlices.DeleteCollection.route", expected: 2) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.ResourceSlices.DeleteCollection.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.ResourceSlices.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.ResourceSlices.Get.route) }
            Self.record("KubernetesContracts2.Resource.V1.ResourceSlices.Replace.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.ResourceSlices.Replace.route) }
            Self.record("KubernetesContracts2.Resource.V1.ResourceSlices.Patch.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.ResourceSlices.Patch.route) }
            Self.record("KubernetesContracts2.Resource.V1.ResourceSlices.Delete.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.ResourceSlices.Delete.route) }
            Self.record("KubernetesContracts2.Resource.V1.Watch.DeviceClasses.GetQuery.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.Watch.DeviceClasses.GetQuery.route) }
            Self.record("KubernetesContracts2.Resource.V1.Watch.DeviceClasses.GetName.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.Watch.DeviceClasses.GetName.route) }
            Self.record("KubernetesContracts2.Resource.V1.Watch.DeviceTaintRules.GetQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Watch.DeviceTaintRules.GetQuery.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Watch.DeviceTaintRules.GetName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Watch.DeviceTaintRules.GetName.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Watch.Namespaces.ResourceClaims.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Watch.Namespaces.ResourceClaims.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Watch.Namespaces.ResourceClaims.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Watch.Namespaces.ResourceClaims.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Watch.Namespaces.ResourceClaimTemplates.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Watch.Namespaces.ResourceClaimTemplates.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Watch.Namespaces.ResourceClaimTemplates.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Watch.Namespaces.ResourceClaimTemplates.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Watch.ResourceClaims.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.Watch.ResourceClaims.Get.route) }
            Self.record("KubernetesContracts2.Resource.V1.Watch.ResourceClaimTemplates.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Watch.ResourceClaimTemplates.Get.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Watch.ResourceSlices.GetQuery.route", expected: 2) {
                Benchmark.consume(KubernetesContracts2.Resource.V1.Watch.ResourceSlices.GetQuery.route)
            }
            Self.record("KubernetesContracts2.Resource.V1.Watch.ResourceSlices.GetName.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.Watch.ResourceSlices.GetName.route) }
            Self.record("KubernetesContracts2.Resource.V1.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1.Get.route) }
            Self.record("KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Get.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Replace.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Patch.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.List.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.List.route) }
            Self.record("KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Watch.route) }
            Self.record("KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Create.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.DeleteCollection.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Replace.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Patch.route) }
            Self.record("KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Delete.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Get.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Replace.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Patch.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.List.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Watch.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Create.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.DeleteCollection.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Get.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Replace.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Patch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Patch.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Delete.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.Watch.DeviceTaintRules.GetQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.Watch.DeviceTaintRules.GetQuery.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.Watch.DeviceTaintRules.GetName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.Watch.DeviceTaintRules.GetName.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.Watch.ResourcePoolStatusRequests.GetQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.Watch.ResourcePoolStatusRequests.GetQuery.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.Watch.ResourcePoolStatusRequests.GetName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.Watch.ResourcePoolStatusRequests.GetName.route)
            }
            Self.record("KubernetesContracts2.Resource.V1alpha3.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts2.Resource.V1alpha3.Get.route) }
        }
    }
#endif
