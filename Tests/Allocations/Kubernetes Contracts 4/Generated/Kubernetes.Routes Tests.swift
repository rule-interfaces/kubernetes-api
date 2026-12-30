#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Kubernetes_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Get.route)
            }
            Self.record("KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Replace.route)
            }
            Self.record("KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Patch.route)
            }
            Self.record("KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.List.route)
            }
            Self.record("KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Watch.route)
            }
            Self.record("KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Create.route)
            }
            Self.record("KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.DeleteCollection.route)
            }
            Self.record("KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Get.route)
            }
            Self.record("KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Replace.route)
            }
            Self.record("KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Patch.route)
            }
            Self.record("KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Delete.route)
            }
            Self.record("KubernetesContracts4.Apiextensions.V1.Watch.CustomResourceDefinitions.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apiextensions.V1.Watch.CustomResourceDefinitions.GetQuery.route)
            }
            Self.record("KubernetesContracts4.Apiextensions.V1.Watch.CustomResourceDefinitions.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apiextensions.V1.Watch.CustomResourceDefinitions.GetName.route)
            }
            Self.record("KubernetesContracts4.Apiextensions.V1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apiextensions.V1.Get.route) }
            Self.record("KubernetesContracts4.Apiextensions.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apiextensions.Get.route) }
            Self.record("KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Get.route)
            }
            Self.record("KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Replace.route)
            }
            Self.record("KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Patch.route)
            }
            Self.record("KubernetesContracts4.Apiregistration.V1.ApiServices.List.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apiregistration.V1.ApiServices.List.route) }
            Self.record("KubernetesContracts4.Apiregistration.V1.ApiServices.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apiregistration.V1.ApiServices.Watch.route) }
            Self.record("KubernetesContracts4.Apiregistration.V1.ApiServices.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apiregistration.V1.ApiServices.Create.route) }
            Self.record("KubernetesContracts4.Apiregistration.V1.ApiServices.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apiregistration.V1.ApiServices.DeleteCollection.route)
            }
            Self.record("KubernetesContracts4.Apiregistration.V1.ApiServices.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apiregistration.V1.ApiServices.Get.route) }
            Self.record("KubernetesContracts4.Apiregistration.V1.ApiServices.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apiregistration.V1.ApiServices.Replace.route) }
            Self.record("KubernetesContracts4.Apiregistration.V1.ApiServices.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apiregistration.V1.ApiServices.Patch.route) }
            Self.record("KubernetesContracts4.Apiregistration.V1.ApiServices.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apiregistration.V1.ApiServices.Delete.route) }
            Self.record("KubernetesContracts4.Apiregistration.V1.Watch.ApiServices.GetQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apiregistration.V1.Watch.ApiServices.GetQuery.route)
            }
            Self.record("KubernetesContracts4.Apiregistration.V1.Watch.ApiServices.GetName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apiregistration.V1.Watch.ApiServices.GetName.route)
            }
            Self.record("KubernetesContracts4.Apiregistration.V1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apiregistration.V1.Get.route) }
            Self.record("KubernetesContracts4.Apiregistration.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apiregistration.Get.route) }
            Self.record("KubernetesContracts4.Apps.V1.ControllerRevisions.List.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.ControllerRevisions.List.route) }
            Self.record("KubernetesContracts4.Apps.V1.ControllerRevisions.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.ControllerRevisions.Watch.route) }
            Self.record("KubernetesContracts4.Apps.V1.DaemonSets.List.route", expected: 2) { Benchmark.consume(KubernetesContracts4.Apps.V1.DaemonSets.List.route) }
            Self.record("KubernetesContracts4.Apps.V1.DaemonSets.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts4.Apps.V1.DaemonSets.Watch.route) }
            Self.record("KubernetesContracts4.Apps.V1.Deployments.List.route", expected: 2) { Benchmark.consume(KubernetesContracts4.Apps.V1.Deployments.List.route) }
            Self.record("KubernetesContracts4.Apps.V1.Deployments.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts4.Apps.V1.Deployments.Watch.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.List.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Watch.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Create.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.DeleteCollection.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Get.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Replace.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Patch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Patch.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Delete.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Status.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Status.Get.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Status.Replace.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Status.Patch.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.List.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.List.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Watch.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.DeleteCollection.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Get.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Replace.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Patch.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.DaemonSets.Delete.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.Deployments.Scale.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.Deployments.Scale.Get.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.Deployments.Scale.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.Deployments.Scale.Replace.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.Deployments.Scale.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.Deployments.Scale.Patch.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.Deployments.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.Deployments.Status.Get.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.Deployments.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.Deployments.Status.Replace.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.Deployments.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.Deployments.Status.Patch.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.Deployments.List.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.Deployments.List.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.Deployments.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.Deployments.Watch.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.Deployments.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.Deployments.Create.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.Deployments.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.Deployments.DeleteCollection.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.Deployments.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.Deployments.Get.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.Deployments.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.Deployments.Replace.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.Deployments.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.Deployments.Patch.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.Deployments.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.Deployments.Delete.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Scale.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Scale.Get.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Scale.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Scale.Replace.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Scale.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Scale.Patch.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Status.Get.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Status.Replace.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Status.Patch.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.List.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.List.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Watch.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Create.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.DeleteCollection.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Get.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Replace.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Patch.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets.Delete.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Scale.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Scale.Get.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Scale.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Scale.Replace.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Scale.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Scale.Patch.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Get.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Replace.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Patch.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.List.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.List.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Watch.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Create.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.DeleteCollection.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Get.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Replace.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Patch.route) }
            Self.record("KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Delete.route) }
            Self.record("KubernetesContracts4.Apps.V1.ReplicaSets.List.route", expected: 2) { Benchmark.consume(KubernetesContracts4.Apps.V1.ReplicaSets.List.route) }
            Self.record("KubernetesContracts4.Apps.V1.ReplicaSets.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts4.Apps.V1.ReplicaSets.Watch.route) }
            Self.record("KubernetesContracts4.Apps.V1.StatefulSets.List.route", expected: 2) { Benchmark.consume(KubernetesContracts4.Apps.V1.StatefulSets.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("KubernetesContracts4.Apps.V1.StatefulSets.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts4.Apps.V1.StatefulSets.Watch.route) }
            Self.record("KubernetesContracts4.Apps.V1.Watch.ControllerRevisions.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Apps.V1.Watch.ControllerRevisions.Get.route) }
            Self.record("KubernetesContracts4.Apps.V1.Watch.DaemonSets.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts4.Apps.V1.Watch.DaemonSets.Get.route) }
            Self.record("KubernetesContracts4.Apps.V1.Watch.Deployments.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts4.Apps.V1.Watch.Deployments.Get.route) }
            Self.record("KubernetesContracts4.Apps.V1.Watch.Namespaces.ControllerRevisions.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Watch.Namespaces.ControllerRevisions.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Watch.Namespaces.ControllerRevisions.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Watch.Namespaces.ControllerRevisions.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Watch.Namespaces.DaemonSets.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Watch.Namespaces.DaemonSets.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Watch.Namespaces.DaemonSets.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Watch.Namespaces.DaemonSets.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Watch.Namespaces.Deployments.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Watch.Namespaces.Deployments.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Watch.Namespaces.Deployments.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Watch.Namespaces.Deployments.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Watch.Namespaces.ReplicaSets.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Watch.Namespaces.ReplicaSets.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Watch.Namespaces.ReplicaSets.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Watch.Namespaces.ReplicaSets.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Watch.Namespaces.StatefulSets.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Watch.Namespaces.StatefulSets.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Watch.Namespaces.StatefulSets.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts4.Apps.V1.Watch.Namespaces.StatefulSets.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts4.Apps.V1.Watch.ReplicaSets.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts4.Apps.V1.Watch.ReplicaSets.Get.route) }
            Self.record("KubernetesContracts4.Apps.V1.Watch.StatefulSets.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts4.Apps.V1.Watch.StatefulSets.Get.route) }
            Self.record("KubernetesContracts4.Apps.V1.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts4.Apps.V1.Get.route) }
            Self.record("KubernetesContracts4.Apps.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts4.Apps.Get.route) }
            Self.record("KubernetesContracts4.Authentication.V1.SelfSubjectReviews.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Authentication.V1.SelfSubjectReviews.Create.route)
            }
            Self.record("KubernetesContracts4.Authentication.V1.TokenReviews.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Authentication.V1.TokenReviews.Create.route) }
            Self.record("KubernetesContracts4.Authentication.V1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Authentication.V1.Get.route) }
            Self.record("KubernetesContracts4.Authentication.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Authentication.Get.route) }
            Self.record("KubernetesContracts4.Authorization.V1.Namespaces.LocalSubjectAccessReviews.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Authorization.V1.Namespaces.LocalSubjectAccessReviews.route)
            }
            Self.record("KubernetesContracts4.Authorization.V1.SelfSubjectAccessReviews.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Authorization.V1.SelfSubjectAccessReviews.Create.route)
            }
            Self.record("KubernetesContracts4.Authorization.V1.SelfSubjectRulesReviews.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Authorization.V1.SelfSubjectRulesReviews.Create.route)
            }
            Self.record("KubernetesContracts4.Authorization.V1.SubjectAccessReviews.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts4.Authorization.V1.SubjectAccessReviews.Create.route)
            }
            Self.record("KubernetesContracts4.Authorization.V1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Authorization.V1.Get.route) }
            Self.record("KubernetesContracts4.Authorization.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts4.Authorization.Get.route) }
        }
    }
#endif
