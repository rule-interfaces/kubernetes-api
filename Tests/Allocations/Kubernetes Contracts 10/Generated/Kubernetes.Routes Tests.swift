#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Kubernetes_Contracts_10
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KubernetesContracts10.Core.V1.ComponentStatuses.List.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.ComponentStatuses.List.route) }
            Self.record("KubernetesContracts10.Core.V1.ComponentStatuses.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.ComponentStatuses.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.ComponentStatuses.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.ComponentStatuses.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.ConfigMaps.List.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.ConfigMaps.List.route) }
            Self.record("KubernetesContracts10.Core.V1.ConfigMaps.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.ConfigMaps.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.Endpoints.List.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Endpoints.List.route) }
            Self.record("KubernetesContracts10.Core.V1.Endpoints.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Endpoints.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.Events.List.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Events.List.route) }
            Self.record("KubernetesContracts10.Core.V1.Events.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Events.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.LimitRanges.List.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.LimitRanges.List.route) }
            Self.record("KubernetesContracts10.Core.V1.LimitRanges.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.LimitRanges.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.Namespaces.List.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Namespaces.List.route) }
            Self.record("KubernetesContracts10.Core.V1.Namespaces.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Namespaces.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.Namespaces.Create.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Namespaces.Create.route) }
            Self.record("KubernetesContracts10.Core.V1.Namespaces.Bindings.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Namespaces.Bindings.route) }
            Self.record("KubernetesContracts10.Core.V1.Namespaces.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Namespaces.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.Namespaces.Replace.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Namespaces.Replace.route) }
            Self.record("KubernetesContracts10.Core.V1.Namespaces.Patch.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Namespaces.Patch.route) }
            Self.record("KubernetesContracts10.Core.V1.Namespaces.Delete.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Namespaces.Delete.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Proxy.GetNameQuery.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Proxy.GetNameQuery.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Proxy.PostNameQuery.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Proxy.PostNameQuery.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Proxy.PutNameQuery.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Proxy.PutNameQuery.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Proxy.PatchNameQuery.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Proxy.PatchNameQuery.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Proxy.DeleteNameQuery.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Proxy.DeleteNameQuery.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Proxy.HeadNameQuery.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Proxy.HeadNameQuery.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Proxy.OptionsNameQuery.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Proxy.OptionsNameQuery.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Proxy.GetNamePath.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Proxy.GetNamePath.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Proxy.PostNamePath.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Proxy.PostNamePath.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Proxy.PutNamePath.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Proxy.PutNamePath.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Proxy.PatchNamePath.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Proxy.PatchNamePath.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Proxy.DeleteNamePath.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Proxy.DeleteNamePath.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Proxy.HeadNamePath.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Proxy.HeadNamePath.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Proxy.OptionsNamePath.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Proxy.OptionsNamePath.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Status.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Status.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Status.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Status.Replace.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Status.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Status.Patch.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.List.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.List.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Create.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Create.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.DeleteCollection.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.DeleteCollection.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Replace.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Replace.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Patch.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Patch.route) }
            Self.record("KubernetesContracts10.Core.V1.Nodes.Delete.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Nodes.Delete.route) }
            Self.record("KubernetesContracts10.Core.V1.PersistentVolumeClaims.List.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.PersistentVolumeClaims.List.route) }
            Self.record("KubernetesContracts10.Core.V1.PersistentVolumeClaims.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.PersistentVolumeClaims.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.PersistentVolumes.Status.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts10.Core.V1.PersistentVolumes.Status.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.PersistentVolumes.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts10.Core.V1.PersistentVolumes.Status.Replace.route)
            }
            Self.record("KubernetesContracts10.Core.V1.PersistentVolumes.Status.Patch.route", expected: 4) { Benchmark.consume(KubernetesContracts10.Core.V1.PersistentVolumes.Status.Patch.route) }
            Self.record("KubernetesContracts10.Core.V1.PersistentVolumes.List.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.PersistentVolumes.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("KubernetesContracts10.Core.V1.PersistentVolumes.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.PersistentVolumes.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.PersistentVolumes.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.PersistentVolumes.Create.route) }
            Self.record("KubernetesContracts10.Core.V1.PersistentVolumes.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.PersistentVolumes.DeleteCollection.route)
            }
            Self.record("KubernetesContracts10.Core.V1.PersistentVolumes.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.PersistentVolumes.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.PersistentVolumes.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.PersistentVolumes.Replace.route) }
            Self.record("KubernetesContracts10.Core.V1.PersistentVolumes.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.PersistentVolumes.Patch.route) }
            Self.record("KubernetesContracts10.Core.V1.PersistentVolumes.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.PersistentVolumes.Delete.route) }
            Self.record("KubernetesContracts10.Core.V1.Pods.List.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Pods.List.route) }
            Self.record("KubernetesContracts10.Core.V1.Pods.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Pods.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.PodTemplates.List.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.PodTemplates.List.route) }
            Self.record("KubernetesContracts10.Core.V1.PodTemplates.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.PodTemplates.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.ReplicationControllers.List.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.ReplicationControllers.List.route) }
            Self.record("KubernetesContracts10.Core.V1.ReplicationControllers.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.ReplicationControllers.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.ResourceQuotas.List.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.ResourceQuotas.List.route) }
            Self.record("KubernetesContracts10.Core.V1.ResourceQuotas.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.ResourceQuotas.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.Secrets.List.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Secrets.List.route) }
            Self.record("KubernetesContracts10.Core.V1.Secrets.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Secrets.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.ServiceAccounts.List.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.ServiceAccounts.List.route) }
            Self.record("KubernetesContracts10.Core.V1.ServiceAccounts.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.ServiceAccounts.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.Services.List.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Services.List.route) }
            Self.record("KubernetesContracts10.Core.V1.Services.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Services.Watch.route) }
            Self.record("KubernetesContracts10.Core.V1.Watch.ConfigMaps.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Watch.ConfigMaps.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.Watch.Endpoints.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Endpoints.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.Watch.Events.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Events.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.Watch.LimitRanges.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Watch.LimitRanges.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.ConfigMaps.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.ConfigMaps.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.ConfigMaps.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.ConfigMaps.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.Endpoints.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.Endpoints.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.Endpoints.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.Endpoints.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.Events.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.Events.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.Events.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.Events.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.LimitRanges.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.LimitRanges.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.LimitRanges.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.LimitRanges.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.PersistentVolumeClaims.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.PersistentVolumeClaims.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.PersistentVolumeClaims.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.PersistentVolumeClaims.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.Pods.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.Pods.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.Pods.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.Pods.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.PodTemplates.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.PodTemplates.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.PodTemplates.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.PodTemplates.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.ReplicationControllers.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.ReplicationControllers.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.ReplicationControllers.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.ReplicationControllers.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.ResourceQuotas.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.ResourceQuotas.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.ResourceQuotas.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.ResourceQuotas.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.Secrets.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.Secrets.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.Secrets.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.Secrets.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.ServiceAccounts.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.ServiceAccounts.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.ServiceAccounts.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.ServiceAccounts.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.Services.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.Services.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.Services.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.Services.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.GetQuery.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.GetQuery.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("KubernetesContracts10.Core.V1.Watch.Namespaces.GetNamespace.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Namespaces.GetNamespace.route) }
            Self.record("KubernetesContracts10.Core.V1.Watch.Nodes.GetQuery.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Nodes.GetQuery.route) }
            Self.record("KubernetesContracts10.Core.V1.Watch.Nodes.GetName.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Nodes.GetName.route) }
            Self.record("KubernetesContracts10.Core.V1.Watch.PersistentVolumeClaims.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.PersistentVolumeClaims.Get.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.PersistentVolumes.GetQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.PersistentVolumes.GetQuery.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.PersistentVolumes.GetName.route", expected: 3) { Benchmark.consume(KubernetesContracts10.Core.V1.Watch.PersistentVolumes.GetName.route) }
            Self.record("KubernetesContracts10.Core.V1.Watch.Pods.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Pods.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.Watch.PodTemplates.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Watch.PodTemplates.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.Watch.ReplicationControllers.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts10.Core.V1.Watch.ReplicationControllers.Get.route)
            }
            Self.record("KubernetesContracts10.Core.V1.Watch.ResourceQuotas.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Watch.ResourceQuotas.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.Watch.Secrets.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Secrets.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.Watch.ServiceAccounts.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Watch.ServiceAccounts.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.Watch.Services.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Watch.Services.Get.route) }
            Self.record("KubernetesContracts10.Core.V1.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.V1.Get.route) }
            Self.record("KubernetesContracts10.Core.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Core.Get.route) }
            Self.record("KubernetesContracts10.Resource.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts10.Resource.Get.route) }
        }
    }
#endif
