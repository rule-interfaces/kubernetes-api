#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Kubernetes_Contracts_7
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.EvictionRequests.List.route", expected: 4) { Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.EvictionRequests.List.route) }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.EvictionRequests.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.EvictionRequests.Watch.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Evictions.List.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Evictions.List.route) }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Evictions.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Evictions.Watch.route) }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Status.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Status.Get.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Status.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Status.Replace.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Status.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Status.Patch.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.List.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Watch.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Create.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.DeleteCollection.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Get.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Replace.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Patch.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Delete.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Status.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Status.Get.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Status.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Status.Replace.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Status.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Status.Patch.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.List.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Watch.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Create.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.DeleteCollection.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Get.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Replace.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Patch.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Delete.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Watch.EvictionRequests.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Watch.EvictionRequests.Get.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Watch.Evictions.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Watch.Evictions.Get.route) }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.EvictionRequests.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.EvictionRequests.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.EvictionRequests.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.EvictionRequests.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts7.Lifecycle.V1alpha1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Lifecycle.V1alpha1.Get.route) }
            Self.record("KubernetesContracts7.Lifecycle.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Lifecycle.Get.route) }
            Self.record("KubernetesContracts7.Networking.V1.IngressClasses.List.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.IngressClasses.List.route) }
            Self.record("KubernetesContracts7.Networking.V1.IngressClasses.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.IngressClasses.Watch.route) }
            Self.record("KubernetesContracts7.Networking.V1.IngressClasses.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.IngressClasses.Create.route) }
            Self.record("KubernetesContracts7.Networking.V1.IngressClasses.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.IngressClasses.DeleteCollection.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.IngressClasses.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.IngressClasses.Get.route) }
            Self.record("KubernetesContracts7.Networking.V1.IngressClasses.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.IngressClasses.Replace.route) }
            Self.record("KubernetesContracts7.Networking.V1.IngressClasses.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.IngressClasses.Patch.route) }
            Self.record("KubernetesContracts7.Networking.V1.IngressClasses.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.IngressClasses.Delete.route) }
            Self.record("KubernetesContracts7.Networking.V1.Ingresses.List.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.Ingresses.List.route) }
            Self.record("KubernetesContracts7.Networking.V1.Ingresses.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.Ingresses.Watch.route) }
            Self.record("KubernetesContracts7.Networking.V1.IpAddresses.List.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.IpAddresses.List.route) }
            Self.record("KubernetesContracts7.Networking.V1.IpAddresses.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.IpAddresses.Watch.route) }
            Self.record("KubernetesContracts7.Networking.V1.IpAddresses.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.IpAddresses.Create.route) }
            Self.record("KubernetesContracts7.Networking.V1.IpAddresses.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.IpAddresses.DeleteCollection.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.IpAddresses.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.IpAddresses.Get.route) }
            Self.record("KubernetesContracts7.Networking.V1.IpAddresses.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.IpAddresses.Replace.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("KubernetesContracts7.Networking.V1.IpAddresses.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.IpAddresses.Patch.route) }
            Self.record("KubernetesContracts7.Networking.V1.IpAddresses.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.IpAddresses.Delete.route) }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Status.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Status.Get.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Status.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Status.Replace.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Status.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Status.Patch.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.Ingresses.List.route", expected: 4) { Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.Ingresses.List.route) }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Watch.route", expected: 4) { Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Watch.route) }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Create.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.Ingresses.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.Ingresses.DeleteCollection.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Get.route) }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Replace.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Patch.route", expected: 4) { Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Patch.route) }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Delete.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.List.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Watch.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Create.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.DeleteCollection.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Get.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Replace.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Patch.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Delete.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.NetworkPolicies.List.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.NetworkPolicies.List.route) }
            Self.record("KubernetesContracts7.Networking.V1.NetworkPolicies.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.NetworkPolicies.Watch.route) }
            Self.record("KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Get.route) }
            Self.record("KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Replace.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Patch.route", expected: 4) { Benchmark.consume(KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Patch.route) }
            Self.record("KubernetesContracts7.Networking.V1.ServiceCidrs.List.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.ServiceCidrs.List.route) }
            Self.record("KubernetesContracts7.Networking.V1.ServiceCidrs.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.ServiceCidrs.Watch.route) }
            Self.record("KubernetesContracts7.Networking.V1.ServiceCidrs.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.ServiceCidrs.Create.route) }
            Self.record("KubernetesContracts7.Networking.V1.ServiceCidrs.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.ServiceCidrs.DeleteCollection.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.ServiceCidrs.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.ServiceCidrs.Get.route) }
            Self.record("KubernetesContracts7.Networking.V1.ServiceCidrs.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.ServiceCidrs.Replace.route) }
            Self.record("KubernetesContracts7.Networking.V1.ServiceCidrs.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.ServiceCidrs.Patch.route) }
            Self.record("KubernetesContracts7.Networking.V1.ServiceCidrs.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.ServiceCidrs.Delete.route) }
            Self.record("KubernetesContracts7.Networking.V1.Watch.IngressClasses.GetQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Watch.IngressClasses.GetQuery.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Watch.IngressClasses.GetName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Watch.IngressClasses.GetName.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Watch.Ingresses.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.Watch.Ingresses.Get.route) }
            Self.record("KubernetesContracts7.Networking.V1.Watch.IpAddresses.GetQuery.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.Watch.IpAddresses.GetQuery.route) }
            Self.record("KubernetesContracts7.Networking.V1.Watch.IpAddresses.GetName.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.Watch.IpAddresses.GetName.route) }
            Self.record("KubernetesContracts7.Networking.V1.Watch.Namespaces.Ingresses.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Watch.Namespaces.Ingresses.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Watch.Namespaces.Ingresses.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Watch.Namespaces.Ingresses.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Watch.Namespaces.NetworkPolicies.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Watch.Namespaces.NetworkPolicies.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Watch.Namespaces.NetworkPolicies.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Watch.Namespaces.NetworkPolicies.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Watch.NetworkPolicies.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.Watch.NetworkPolicies.Get.route) }
            Self.record("KubernetesContracts7.Networking.V1.Watch.ServiceCidrs.GetQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Networking.V1.Watch.ServiceCidrs.GetQuery.route)
            }
            Self.record("KubernetesContracts7.Networking.V1.Watch.ServiceCidrs.GetName.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.Watch.ServiceCidrs.GetName.route) }
            Self.record("KubernetesContracts7.Networking.V1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.V1.Get.route) }
            Self.record("KubernetesContracts7.Networking.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Networking.Get.route) }
            Self.record("KubernetesContracts7.Node.V1.RuntimeClasses.List.route", expected: 2) { Benchmark.consume(KubernetesContracts7.Node.V1.RuntimeClasses.List.route) }
            Self.record("KubernetesContracts7.Node.V1.RuntimeClasses.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts7.Node.V1.RuntimeClasses.Watch.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("KubernetesContracts7.Node.V1.RuntimeClasses.Create.route", expected: 2) { Benchmark.consume(KubernetesContracts7.Node.V1.RuntimeClasses.Create.route) }
            Self.record("KubernetesContracts7.Node.V1.RuntimeClasses.DeleteCollection.route", expected: 2) { Benchmark.consume(KubernetesContracts7.Node.V1.RuntimeClasses.DeleteCollection.route) }
            Self.record("KubernetesContracts7.Node.V1.RuntimeClasses.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts7.Node.V1.RuntimeClasses.Get.route) }
            Self.record("KubernetesContracts7.Node.V1.RuntimeClasses.Replace.route", expected: 2) { Benchmark.consume(KubernetesContracts7.Node.V1.RuntimeClasses.Replace.route) }
            Self.record("KubernetesContracts7.Node.V1.RuntimeClasses.Patch.route", expected: 2) { Benchmark.consume(KubernetesContracts7.Node.V1.RuntimeClasses.Patch.route) }
            Self.record("KubernetesContracts7.Node.V1.RuntimeClasses.Delete.route", expected: 2) { Benchmark.consume(KubernetesContracts7.Node.V1.RuntimeClasses.Delete.route) }
            Self.record("KubernetesContracts7.Node.V1.Watch.RuntimeClasses.GetQuery.route", expected: 2) { Benchmark.consume(KubernetesContracts7.Node.V1.Watch.RuntimeClasses.GetQuery.route) }
            Self.record("KubernetesContracts7.Node.V1.Watch.RuntimeClasses.GetName.route", expected: 2) { Benchmark.consume(KubernetesContracts7.Node.V1.Watch.RuntimeClasses.GetName.route) }
            Self.record("KubernetesContracts7.Node.V1.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts7.Node.V1.Get.route) }
            Self.record("KubernetesContracts7.Node.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts7.Node.Get.route) }
            Self.record("KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Status.Get.route)
            }
            Self.record("KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Status.Replace.route)
            }
            Self.record("KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Status.Patch.route)
            }
            Self.record("KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.List.route)
            }
            Self.record("KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Watch.route)
            }
            Self.record("KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Create.route)
            }
            Self.record("KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.DeleteCollection.route)
            }
            Self.record("KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Get.route)
            }
            Self.record("KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Replace.route)
            }
            Self.record("KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Patch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Patch.route)
            }
            Self.record("KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Delete.route)
            }
            Self.record("KubernetesContracts7.Policy.V1.PodDisruptionBudgets.List.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Policy.V1.PodDisruptionBudgets.List.route) }
            Self.record("KubernetesContracts7.Policy.V1.PodDisruptionBudgets.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Policy.V1.PodDisruptionBudgets.Watch.route) }
            Self.record("KubernetesContracts7.Policy.V1.Watch.Namespaces.PodDisruptionBudgets.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Policy.V1.Watch.Namespaces.PodDisruptionBudgets.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts7.Policy.V1.Watch.Namespaces.PodDisruptionBudgets.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts7.Policy.V1.Watch.Namespaces.PodDisruptionBudgets.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts7.Policy.V1.Watch.PodDisruptionBudgets.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts7.Policy.V1.Watch.PodDisruptionBudgets.Get.route) }
            Self.record("KubernetesContracts7.Policy.V1.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts7.Policy.V1.Get.route) }
            Self.record("KubernetesContracts7.Policy.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts7.Policy.Get.route) }
        }
    }
#endif
