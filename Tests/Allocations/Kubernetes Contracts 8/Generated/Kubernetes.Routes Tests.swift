#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Kubernetes_Contracts_8
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.List.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Watch.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Create.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.DeleteCollection.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Get.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Replace.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Patch.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Delete.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.List.route", expected: 3) { Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.List.route) }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Watch.route) }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Create.route) }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.DeleteCollection.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Get.route) }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Replace.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Patch.route) }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Delete.route) }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.List.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Watch.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Create.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.DeleteCollection.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Get.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Replace.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Patch.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Delete.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.List.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.Watch.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.Create.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.DeleteCollection.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.Get.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.Replace.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.Patch.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles.Delete.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.RoleBindings.List.route", expected: 3) { Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.RoleBindings.List.route) }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.RoleBindings.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.RoleBindings.Watch.route) }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Roles.List.route", expected: 3) { Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Roles.List.route) }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Roles.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Roles.Watch.route) }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Watch.ClusterRoleBindings.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Watch.ClusterRoleBindings.GetQuery.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Watch.ClusterRoleBindings.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Watch.ClusterRoleBindings.GetName.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Watch.ClusterRoles.GetQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Watch.ClusterRoles.GetQuery.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Watch.ClusterRoles.GetName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Watch.ClusterRoles.GetName.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Watch.Namespaces.RoleBindings.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Watch.Namespaces.RoleBindings.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Watch.Namespaces.RoleBindings.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Watch.Namespaces.RoleBindings.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Watch.Namespaces.Roles.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Watch.Namespaces.Roles.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Watch.Namespaces.Roles.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Watch.Namespaces.Roles.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Watch.RoleBindings.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Watch.RoleBindings.Get.route)
            }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Watch.Roles.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Watch.Roles.Get.route) }
            Self.record("KubernetesContracts8.RbacAuthorization.V1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts8.RbacAuthorization.V1.Get.route) }
            Self.record("KubernetesContracts8.RbacAuthorization.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts8.RbacAuthorization.Get.route) }
            Self.record("KubernetesContracts8.Scheduling.V1.PriorityClasses.List.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1.PriorityClasses.List.route) }
            Self.record("KubernetesContracts8.Scheduling.V1.PriorityClasses.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1.PriorityClasses.Watch.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("KubernetesContracts8.Scheduling.V1.PriorityClasses.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1.PriorityClasses.Create.route) }
            Self.record("KubernetesContracts8.Scheduling.V1.PriorityClasses.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1.PriorityClasses.DeleteCollection.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1.PriorityClasses.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1.PriorityClasses.Get.route) }
            Self.record("KubernetesContracts8.Scheduling.V1.PriorityClasses.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1.PriorityClasses.Replace.route) }
            Self.record("KubernetesContracts8.Scheduling.V1.PriorityClasses.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1.PriorityClasses.Patch.route) }
            Self.record("KubernetesContracts8.Scheduling.V1.PriorityClasses.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1.PriorityClasses.Delete.route) }
            Self.record("KubernetesContracts8.Scheduling.V1.Watch.PriorityClasses.GetQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1.Watch.PriorityClasses.GetQuery.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1.Watch.PriorityClasses.GetName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1.Watch.PriorityClasses.GetName.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1.Get.route) }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.CompositePodGroups.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.CompositePodGroups.List.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.CompositePodGroups.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.CompositePodGroups.Watch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Status.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Status.Get.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Status.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Status.Replace.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Status.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Status.Patch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.List.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Watch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Create.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.DeleteCollection.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Get.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Replace.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Patch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Delete.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Status.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Status.Get.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Status.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Status.Replace.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Status.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Status.Patch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.List.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Watch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Create.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.DeleteCollection.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Get.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Replace.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Patch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups.Delete.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.List.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Watch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Create.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.DeleteCollection.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Get.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Replace.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Patch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Delete.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.PodGroups.List.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.PodGroups.List.route) }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.PodGroups.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.PodGroups.Watch.route) }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Watch.CompositePodGroups.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Watch.CompositePodGroups.Get.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Watch.Namespaces.CompositePodGroups.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Watch.Namespaces.CompositePodGroups.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Watch.Namespaces.CompositePodGroups.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Watch.Namespaces.CompositePodGroups.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Watch.Namespaces.PodGroups.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Watch.Namespaces.PodGroups.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Watch.Namespaces.PodGroups.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Watch.Namespaces.PodGroups.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Watch.Namespaces.Workloads.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Watch.Namespaces.Workloads.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Watch.Namespaces.Workloads.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Watch.Namespaces.Workloads.GetNamespaceName.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Watch.PodGroups.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Watch.PodGroups.Get.route) }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Watch.Workloads.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Watch.Workloads.Get.route) }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Workloads.List.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Workloads.List.route) }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Workloads.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Workloads.Watch.route) }
            Self.record("KubernetesContracts8.Scheduling.V1alpha3.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1alpha3.Get.route) }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.CompositePodGroups.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.CompositePodGroups.List.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.CompositePodGroups.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.CompositePodGroups.Watch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Status.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Status.Get.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Status.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Status.Replace.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Status.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Status.Patch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.List.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Watch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Create.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.DeleteCollection.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Get.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Replace.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Patch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.CompositePodGroups.Delete.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Get.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Replace.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Patch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.List.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Watch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Create.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.DeleteCollection.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Get.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Replace.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Patch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Delete.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.List.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.Watch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.Create.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.DeleteCollection.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.Get.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.Replace.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.Patch.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Namespaces.Workloads.Delete.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.PodGroups.List.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.PodGroups.List.route) }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.PodGroups.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.PodGroups.Watch.route) }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Watch.CompositePodGroups.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Watch.CompositePodGroups.Get.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces.CompositePodGroups.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces.CompositePodGroups.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces.CompositePodGroups.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces.CompositePodGroups.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces.PodGroups.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces.PodGroups.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces.PodGroups.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces.PodGroups.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces.Workloads.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces.Workloads.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces.Workloads.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces.Workloads.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Watch.PodGroups.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Watch.PodGroups.Get.route) }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Watch.Workloads.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Watch.Workloads.Get.route) }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Workloads.List.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Workloads.List.route) }
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Workloads.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Workloads.Watch.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("KubernetesContracts8.Scheduling.V1beta1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.V1beta1.Get.route) }
            Self.record("KubernetesContracts8.Scheduling.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts8.Scheduling.Get.route) }
        }
    }
#endif
