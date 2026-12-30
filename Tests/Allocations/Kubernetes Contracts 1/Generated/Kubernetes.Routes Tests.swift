#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Kubernetes_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.List.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.List.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Watch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Create.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.DeleteCollection.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Replace.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Patch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Delete.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Endpoints.List.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Endpoints.List.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Endpoints.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Endpoints.Watch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Endpoints.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Endpoints.Create.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Endpoints.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Endpoints.DeleteCollection.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Endpoints.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Endpoints.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Endpoints.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Endpoints.Replace.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Endpoints.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Endpoints.Patch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Endpoints.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Endpoints.Delete.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Events.List.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Events.List.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Events.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Events.Watch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Events.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Events.Create.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Events.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Events.DeleteCollection.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Events.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Events.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Events.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Events.Replace.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Events.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Events.Patch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Events.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Events.Delete.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.LimitRanges.List.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.LimitRanges.List.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.LimitRanges.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.LimitRanges.Watch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.LimitRanges.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.LimitRanges.Create.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.LimitRanges.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.LimitRanges.DeleteCollection.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.LimitRanges.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.LimitRanges.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.LimitRanges.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.LimitRanges.Replace.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.LimitRanges.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.LimitRanges.Patch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.LimitRanges.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.LimitRanges.Delete.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Status.Get.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Status.Replace.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Status.Patch.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.List.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Watch.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Create.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.DeleteCollection.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Get.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Replace.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Patch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Patch.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims.Delete.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Attach.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Attach.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Attach.Post.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Attach.Post.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Dynamic.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Dynamic.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Dynamic.Replace.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Dynamic.Replace.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Dynamic.Patch.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Dynamic.Patch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.EphemeralContainers.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.EphemeralContainers.Get.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.EphemeralContainers.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.EphemeralContainers.Replace.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.EphemeralContainers.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.EphemeralContainers.Patch.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Exec.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Exec.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Exec.Post.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Exec.Post.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Log.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Log.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward.Post.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward.Post.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.GetNamespaceNameQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.GetNamespaceNameQuery.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PostNamespaceNameQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PostNamespaceNameQuery.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PutNamespaceNameQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PutNamespaceNameQuery.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PatchNamespaceNameQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PatchNamespaceNameQuery.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.DeleteNamespaceNameQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.DeleteNamespaceNameQuery.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.HeadNamespaceNameQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.HeadNamespaceNameQuery.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.OptionsNamespaceNameQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.OptionsNamespaceNameQuery.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.GetNamespaceNamePath.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.GetNamespaceNamePath.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PostNamespaceNamePath.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PostNamespaceNamePath.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PutNamespaceNamePath.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PutNamespaceNamePath.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PatchNamespaceNamePath.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PatchNamespaceNamePath.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.DeleteNamespaceNamePath.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.DeleteNamespaceNamePath.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.HeadNamespaceNamePath.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.HeadNamespaceNamePath.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.OptionsNamespaceNamePath.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.OptionsNamespaceNamePath.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Resize.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Resize.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Resize.Replace.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Resize.Replace.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Resize.Patch.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Resize.Patch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Status.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Status.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Status.Replace.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Status.Replace.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Status.Patch.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Status.Patch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.List.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.List.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Watch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Create.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.DeleteCollection.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.DeleteCollection.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Replace.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Patch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Delete.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Binding.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Binding.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Pods.Eviction.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Pods.Eviction.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PodTemplates.List.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PodTemplates.List.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PodTemplates.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PodTemplates.Watch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PodTemplates.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PodTemplates.Create.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PodTemplates.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PodTemplates.DeleteCollection.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PodTemplates.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PodTemplates.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PodTemplates.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PodTemplates.Replace.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PodTemplates.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PodTemplates.Patch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.PodTemplates.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.PodTemplates.Delete.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Scale.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Scale.Get.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Scale.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Scale.Replace.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Scale.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Scale.Patch.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Status.Get.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Status.Replace.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Status.Patch.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.List.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Watch.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Create.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.DeleteCollection.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Get.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Replace.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Patch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Patch.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers.Delete.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Status.Get.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Status.Replace.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Status.Patch.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.List.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.List.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Watch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Create.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.DeleteCollection.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Replace.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Patch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas.Delete.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Secrets.List.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Secrets.List.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Secrets.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Secrets.Watch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Secrets.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Secrets.Create.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Secrets.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Secrets.DeleteCollection.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Secrets.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Secrets.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Secrets.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Secrets.Replace.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Secrets.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Secrets.Patch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.Secrets.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.Secrets.Delete.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.List.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.List.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Watch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Create.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.DeleteCollection.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Get.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Replace.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Patch.route) }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Delete.route)
            }
            Self.record("KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Token.route", expected: 4) { Benchmark.consume(KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Token.route) }
        }
    }
#endif
