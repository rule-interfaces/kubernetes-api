#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Kubernetes_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KubernetesContracts3.WellKnown.OpenidConfiguration.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts3.WellKnown.OpenidConfiguration.Get.route) }
            Self.record("KubernetesContracts3.Apis.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Apis.Get.route) }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.List.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.Watch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.Create.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.DeleteCollection.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.Get.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.Replace.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.Patch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies.Delete.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.List.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.Watch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.Create.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.DeleteCollection.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.Get.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.Replace.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.Patch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings.Delete.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.List.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Watch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Create.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.DeleteCollection.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Get.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Replace.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Patch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Delete.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Get.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Replace.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Patch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.List.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Watch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Create.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.DeleteCollection.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Get.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Replace.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Patch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Delete.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.List.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Watch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Create.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.DeleteCollection.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Get.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Replace.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Patch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Delete.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.List.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.Watch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.Create.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.DeleteCollection.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.Get.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.Replace.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.Patch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations.Delete.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.Watch.MutatingAdmissionPolicies.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.Watch.MutatingAdmissionPolicies.GetQuery.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.Watch.MutatingAdmissionPolicies.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.Watch.MutatingAdmissionPolicies.GetName.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.Watch.MutatingAdmissionPolicyBindings.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.Watch.MutatingAdmissionPolicyBindings.GetQuery.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.Watch.MutatingAdmissionPolicyBindings.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.Watch.MutatingAdmissionPolicyBindings.GetName.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.Watch.MutatingWebhookConfigurations.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.Watch.MutatingWebhookConfigurations.GetQuery.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.Watch.MutatingWebhookConfigurations.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.Watch.MutatingWebhookConfigurations.GetName.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingAdmissionPolicies.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingAdmissionPolicies.GetQuery.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingAdmissionPolicies.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingAdmissionPolicies.GetName.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingAdmissionPolicyBindings.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingAdmissionPolicyBindings.GetQuery.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingAdmissionPolicyBindings.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingAdmissionPolicyBindings.GetName.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingWebhookConfigurations.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingWebhookConfigurations.GetQuery.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingWebhookConfigurations.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingWebhookConfigurations.GetName.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts3.Admissionregistration.V1.Get.route) }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.List.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.Watch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.Create.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.DeleteCollection.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.Get.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.Replace.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.Patch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicies.Delete.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.List.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Watch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Create.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.DeleteCollection.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Get.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Replace.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Patch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Delete.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.Watch.MutatingAdmissionPolicies.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.Watch.MutatingAdmissionPolicies.GetQuery.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.Watch.MutatingAdmissionPolicies.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.Watch.MutatingAdmissionPolicies.GetName.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.Watch.MutatingAdmissionPolicyBindings.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.Watch.MutatingAdmissionPolicyBindings.GetQuery.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.Watch.MutatingAdmissionPolicyBindings.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.Watch.MutatingAdmissionPolicyBindings.GetName.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1alpha1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts3.Admissionregistration.V1alpha1.Get.route) }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.List.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.Watch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.Create.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.DeleteCollection.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.Get.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.Replace.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.Patch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicies.Delete.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.List.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.Watch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.Create.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.DeleteCollection.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.Get.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.Replace.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.Patch.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.MutatingAdmissionPolicyBindings.Delete.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.Watch.MutatingAdmissionPolicies.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.Watch.MutatingAdmissionPolicies.GetQuery.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.Watch.MutatingAdmissionPolicies.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.Watch.MutatingAdmissionPolicies.GetName.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.Watch.MutatingAdmissionPolicyBindings.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.Watch.MutatingAdmissionPolicyBindings.GetQuery.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.Watch.MutatingAdmissionPolicyBindings.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.Watch.MutatingAdmissionPolicyBindings.GetName.route)
            }
            Self.record("KubernetesContracts3.Admissionregistration.V1beta1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts3.Admissionregistration.V1beta1.Get.route) }
            Self.record("KubernetesContracts3.Admissionregistration.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts3.Admissionregistration.Get.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceClasses.List.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceClasses.List.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceClasses.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceClasses.Watch.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceClasses.Create.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceClasses.Create.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceClasses.DeleteCollection.route", expected: 2) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceClasses.DeleteCollection.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceClasses.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceClasses.Get.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceClasses.Replace.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceClasses.Replace.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceClasses.Patch.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceClasses.Patch.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceClasses.Delete.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceClasses.Delete.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Status.Get.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Status.Replace.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Status.Patch.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.List.route", expected: 3) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.List.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Watch.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Create.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.DeleteCollection.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Get.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Replace.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Patch.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Delete.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Status.Get.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Status.Replace.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Status.Patch.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.List.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Watch.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Create.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.DeleteCollection.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Get.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Replace.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Patch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Patch.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Delete.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.List.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Watch.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Create.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.DeleteCollection.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Get.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Replace.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Patch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Patch.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Delete.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.ResourceClaims.List.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.ResourceClaims.List.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.ResourceClaims.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.ResourceClaims.Watch.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.ResourceClaimTemplates.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.ResourceClaimTemplates.List.route)
            }
        }

        @Test
        func `Routes 4`() {
            Self.record("KubernetesContracts3.Resource.V1beta2.ResourceClaimTemplates.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.ResourceClaimTemplates.Watch.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.ResourceSlices.List.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.ResourceSlices.List.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.ResourceSlices.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.ResourceSlices.Watch.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.ResourceSlices.Create.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.ResourceSlices.Create.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.ResourceSlices.DeleteCollection.route", expected: 2) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.ResourceSlices.DeleteCollection.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.ResourceSlices.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.ResourceSlices.Get.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.ResourceSlices.Replace.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.ResourceSlices.Replace.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.ResourceSlices.Patch.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.ResourceSlices.Patch.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.ResourceSlices.Delete.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.ResourceSlices.Delete.route) }
            Self.record("KubernetesContracts3.Resource.V1beta2.Watch.DeviceClasses.GetQuery.route", expected: 2) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Watch.DeviceClasses.GetQuery.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Watch.DeviceClasses.GetName.route", expected: 2) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Watch.DeviceClasses.GetName.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Watch.DeviceTaintRules.GetQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Watch.DeviceTaintRules.GetQuery.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Watch.DeviceTaintRules.GetName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Watch.DeviceTaintRules.GetName.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Watch.Namespaces.ResourceClaims.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Watch.Namespaces.ResourceClaims.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Watch.Namespaces.ResourceClaims.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Watch.Namespaces.ResourceClaims.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Watch.Namespaces.ResourceClaimTemplates.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Watch.Namespaces.ResourceClaimTemplates.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Watch.Namespaces.ResourceClaimTemplates.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Watch.Namespaces.ResourceClaimTemplates.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Watch.ResourceClaims.Get.route", expected: 2) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Watch.ResourceClaims.Get.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Watch.ResourceClaimTemplates.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Watch.ResourceClaimTemplates.Get.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Watch.ResourceSlices.GetQuery.route", expected: 2) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Watch.ResourceSlices.GetQuery.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Watch.ResourceSlices.GetName.route", expected: 2) {
                Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Watch.ResourceSlices.GetName.route)
            }
            Self.record("KubernetesContracts3.Resource.V1beta2.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts3.Resource.V1beta2.Get.route) }
        }
    }
#endif
