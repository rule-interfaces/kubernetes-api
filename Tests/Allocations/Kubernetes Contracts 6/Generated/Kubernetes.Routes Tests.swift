#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Kubernetes_Contracts_6
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KubernetesContracts6.Coordination.V1.Leases.List.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Coordination.V1.Leases.List.route) }
            Self.record("KubernetesContracts6.Coordination.V1.Leases.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Coordination.V1.Leases.Watch.route) }
            Self.record("KubernetesContracts6.Coordination.V1.Namespaces.Leases.List.route", expected: 4) { Benchmark.consume(KubernetesContracts6.Coordination.V1.Namespaces.Leases.List.route) }
            Self.record("KubernetesContracts6.Coordination.V1.Namespaces.Leases.Watch.route", expected: 4) { Benchmark.consume(KubernetesContracts6.Coordination.V1.Namespaces.Leases.Watch.route) }
            Self.record("KubernetesContracts6.Coordination.V1.Namespaces.Leases.Create.route", expected: 4) { Benchmark.consume(KubernetesContracts6.Coordination.V1.Namespaces.Leases.Create.route) }
            Self.record("KubernetesContracts6.Coordination.V1.Namespaces.Leases.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1.Namespaces.Leases.DeleteCollection.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1.Namespaces.Leases.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts6.Coordination.V1.Namespaces.Leases.Get.route) }
            Self.record("KubernetesContracts6.Coordination.V1.Namespaces.Leases.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1.Namespaces.Leases.Replace.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1.Namespaces.Leases.Patch.route", expected: 4) { Benchmark.consume(KubernetesContracts6.Coordination.V1.Namespaces.Leases.Patch.route) }
            Self.record("KubernetesContracts6.Coordination.V1.Namespaces.Leases.Delete.route", expected: 4) { Benchmark.consume(KubernetesContracts6.Coordination.V1.Namespaces.Leases.Delete.route) }
            Self.record("KubernetesContracts6.Coordination.V1.Watch.Leases.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Coordination.V1.Watch.Leases.Get.route) }
            Self.record("KubernetesContracts6.Coordination.V1.Watch.Namespaces.Leases.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1.Watch.Namespaces.Leases.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1.Watch.Namespaces.Leases.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1.Watch.Namespaces.Leases.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Coordination.V1.Get.route) }
            Self.record("KubernetesContracts6.Coordination.V1alpha2.LeaseCandidates.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1alpha2.LeaseCandidates.List.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1alpha2.LeaseCandidates.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1alpha2.LeaseCandidates.Watch.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.List.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Watch.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Create.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.DeleteCollection.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Get.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Replace.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Patch.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Delete.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1alpha2.Watch.LeaseCandidates.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1alpha2.Watch.LeaseCandidates.Get.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1alpha2.Watch.Namespaces.LeaseCandidates.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1alpha2.Watch.Namespaces.LeaseCandidates.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1alpha2.Watch.Namespaces.LeaseCandidates.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1alpha2.Watch.Namespaces.LeaseCandidates.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1alpha2.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Coordination.V1alpha2.Get.route) }
            Self.record("KubernetesContracts6.Coordination.V1beta1.LeaseCandidates.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1beta1.LeaseCandidates.List.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1beta1.LeaseCandidates.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1beta1.LeaseCandidates.Watch.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.List.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.Watch.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.Create.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.DeleteCollection.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.Get.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.Replace.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.Patch.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1beta1.Namespaces.LeaseCandidates.Delete.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1beta1.Watch.LeaseCandidates.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1beta1.Watch.LeaseCandidates.Get.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1beta1.Watch.Namespaces.LeaseCandidates.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1beta1.Watch.Namespaces.LeaseCandidates.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1beta1.Watch.Namespaces.LeaseCandidates.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Coordination.V1beta1.Watch.Namespaces.LeaseCandidates.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts6.Coordination.V1beta1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Coordination.V1beta1.Get.route) }
            Self.record("KubernetesContracts6.Coordination.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Coordination.Get.route) }
            Self.record("KubernetesContracts6.Discovery.V1.EndpointSlices.List.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Discovery.V1.EndpointSlices.List.route) }
            Self.record("KubernetesContracts6.Discovery.V1.EndpointSlices.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Discovery.V1.EndpointSlices.Watch.route) }
            Self.record("KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.List.route)
            }
            Self.record("KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Watch.route)
            }
            Self.record("KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Create.route)
            }
            Self.record("KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.DeleteCollection.route)
            }
            Self.record("KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Get.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Replace.route)
            }
            Self.record("KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Patch.route)
            }
            Self.record("KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Delete.route)
            }
            Self.record("KubernetesContracts6.Discovery.V1.Watch.EndpointSlices.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Discovery.V1.Watch.EndpointSlices.Get.route) }
            Self.record("KubernetesContracts6.Discovery.V1.Watch.Namespaces.EndpointSlices.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Discovery.V1.Watch.Namespaces.EndpointSlices.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts6.Discovery.V1.Watch.Namespaces.EndpointSlices.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.Discovery.V1.Watch.Namespaces.EndpointSlices.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts6.Discovery.V1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Discovery.V1.Get.route) }
            Self.record("KubernetesContracts6.Discovery.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Discovery.Get.route) }
            Self.record("KubernetesContracts6.Events.V1.Events.List.route", expected: 2) { Benchmark.consume(KubernetesContracts6.Events.V1.Events.List.route) }
            Self.record("KubernetesContracts6.Events.V1.Events.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts6.Events.V1.Events.Watch.route) }
            Self.record("KubernetesContracts6.Events.V1.Namespaces.Events.List.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Events.V1.Namespaces.Events.List.route) }
            Self.record("KubernetesContracts6.Events.V1.Namespaces.Events.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Events.V1.Namespaces.Events.Watch.route) }
            Self.record("KubernetesContracts6.Events.V1.Namespaces.Events.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Events.V1.Namespaces.Events.Create.route) }
            Self.record("KubernetesContracts6.Events.V1.Namespaces.Events.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.Events.V1.Namespaces.Events.DeleteCollection.route)
            }
            Self.record("KubernetesContracts6.Events.V1.Namespaces.Events.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Events.V1.Namespaces.Events.Get.route) }
            Self.record("KubernetesContracts6.Events.V1.Namespaces.Events.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Events.V1.Namespaces.Events.Replace.route) }
            Self.record("KubernetesContracts6.Events.V1.Namespaces.Events.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Events.V1.Namespaces.Events.Patch.route) }
            Self.record("KubernetesContracts6.Events.V1.Namespaces.Events.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts6.Events.V1.Namespaces.Events.Delete.route) }
            Self.record("KubernetesContracts6.Events.V1.Watch.Events.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts6.Events.V1.Watch.Events.Get.route) }
            Self.record("KubernetesContracts6.Events.V1.Watch.Namespaces.Events.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.Events.V1.Watch.Namespaces.Events.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts6.Events.V1.Watch.Namespaces.Events.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.Events.V1.Watch.Namespaces.Events.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts6.Events.V1.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts6.Events.V1.Get.route) }
            Self.record("KubernetesContracts6.Events.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts6.Events.Get.route) }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Status.Get.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Status.Replace.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Status.Patch.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.List.route", expected: 3) { Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.List.route) }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Watch.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Create.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.DeleteCollection.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Get.route) }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Replace.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Patch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Patch.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Delete.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Get.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Replace.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Patch.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.List.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Watch.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Create.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.DeleteCollection.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Get.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Replace.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Patch.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Delete.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.Watch.FlowSchemas.GetQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.Watch.FlowSchemas.GetQuery.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.Watch.FlowSchemas.GetName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.Watch.FlowSchemas.GetName.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations.GetQuery.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations.GetName.route)
            }
            Self.record("KubernetesContracts6.FlowcontrolApiserver.V1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.V1.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("KubernetesContracts6.FlowcontrolApiserver.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts6.FlowcontrolApiserver.Get.route) }
            Self.record("KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Get.route)
            }
            Self.record("KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Replace.route)
            }
            Self.record("KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Patch.route)
            }
            Self.record("KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.List.route)
            }
            Self.record("KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Watch.route)
            }
            Self.record("KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Create.route)
            }
            Self.record("KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.DeleteCollection.route)
            }
            Self.record("KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Get.route)
            }
            Self.record("KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Replace.route)
            }
            Self.record("KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Patch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Patch.route)
            }
            Self.record("KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Delete.route)
            }
            Self.record("KubernetesContracts6.InternalApiserver.V1alpha1.Watch.StorageVersions.GetQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.InternalApiserver.V1alpha1.Watch.StorageVersions.GetQuery.route)
            }
            Self.record("KubernetesContracts6.InternalApiserver.V1alpha1.Watch.StorageVersions.GetName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts6.InternalApiserver.V1alpha1.Watch.StorageVersions.GetName.route)
            }
            Self.record("KubernetesContracts6.InternalApiserver.V1alpha1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts6.InternalApiserver.V1alpha1.Get.route) }
            Self.record("KubernetesContracts6.InternalApiserver.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts6.InternalApiserver.Get.route) }
        }
    }
#endif
