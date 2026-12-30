#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Kubernetes_Contracts_5
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("KubernetesContracts5.Autoscaling.V1.HorizontalPodAutoscalers.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.HorizontalPodAutoscalers.List.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.HorizontalPodAutoscalers.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.HorizontalPodAutoscalers.Watch.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Status.Get.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Status.Replace.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Status.Patch.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.List.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Watch.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Create.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.DeleteCollection.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Get.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Replace.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Patch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Patch.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers.Delete.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.Watch.HorizontalPodAutoscalers.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.Watch.HorizontalPodAutoscalers.Get.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.Watch.Namespaces.HorizontalPodAutoscalers.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.Watch.Namespaces.HorizontalPodAutoscalers.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.Watch.Namespaces.HorizontalPodAutoscalers.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V1.Watch.Namespaces.HorizontalPodAutoscalers.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V1.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts5.Autoscaling.V1.Get.route) }
            Self.record("KubernetesContracts5.Autoscaling.V2.HorizontalPodAutoscalers.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.HorizontalPodAutoscalers.List.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.HorizontalPodAutoscalers.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.HorizontalPodAutoscalers.Watch.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Get.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Replace.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Patch.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.List.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.List.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Watch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Watch.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Create.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Create.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.DeleteCollection.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Get.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Replace.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Replace.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Patch.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Patch.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Delete.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Delete.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.Watch.HorizontalPodAutoscalers.Get.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.Watch.HorizontalPodAutoscalers.Get.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.Watch.Namespaces.HorizontalPodAutoscalers.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.Watch.Namespaces.HorizontalPodAutoscalers.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.Watch.Namespaces.HorizontalPodAutoscalers.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Autoscaling.V2.Watch.Namespaces.HorizontalPodAutoscalers.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts5.Autoscaling.V2.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts5.Autoscaling.V2.Get.route) }
            Self.record("KubernetesContracts5.Autoscaling.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts5.Autoscaling.Get.route) }
            Self.record("KubernetesContracts5.Batch.V1.CronJobs.List.route", expected: 2) { Benchmark.consume(KubernetesContracts5.Batch.V1.CronJobs.List.route) }
            Self.record("KubernetesContracts5.Batch.V1.CronJobs.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts5.Batch.V1.CronJobs.Watch.route) }
            Self.record("KubernetesContracts5.Batch.V1.Jobs.List.route", expected: 2) { Benchmark.consume(KubernetesContracts5.Batch.V1.Jobs.List.route) }
            Self.record("KubernetesContracts5.Batch.V1.Jobs.Watch.route", expected: 2) { Benchmark.consume(KubernetesContracts5.Batch.V1.Jobs.Watch.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Status.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Status.Get.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Status.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Status.Replace.route)
            }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Status.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Status.Patch.route)
            }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.CronJobs.List.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.CronJobs.List.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Watch.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Create.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.CronJobs.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.CronJobs.DeleteCollection.route)
            }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Get.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Replace.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Patch.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.Jobs.Status.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.Jobs.Status.Get.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.Jobs.Status.Replace.route", expected: 4) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.Jobs.Status.Replace.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.Jobs.Status.Patch.route", expected: 4) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.Jobs.Status.Patch.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.Jobs.List.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.Jobs.List.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.Jobs.Watch.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.Jobs.Watch.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.Jobs.Create.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.Jobs.Create.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.Jobs.DeleteCollection.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.Jobs.DeleteCollection.route)
            }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.Jobs.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.Jobs.Get.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.Jobs.Replace.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.Jobs.Replace.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.Jobs.Patch.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.Jobs.Patch.route) }
            Self.record("KubernetesContracts5.Batch.V1.Namespaces.Jobs.Delete.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Batch.V1.Namespaces.Jobs.Delete.route) }
            Self.record("KubernetesContracts5.Batch.V1.Watch.CronJobs.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts5.Batch.V1.Watch.CronJobs.Get.route) }
            Self.record("KubernetesContracts5.Batch.V1.Watch.Jobs.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts5.Batch.V1.Watch.Jobs.Get.route) }
            Self.record("KubernetesContracts5.Batch.V1.Watch.Namespaces.CronJobs.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Batch.V1.Watch.Namespaces.CronJobs.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts5.Batch.V1.Watch.Namespaces.CronJobs.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Batch.V1.Watch.Namespaces.CronJobs.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts5.Batch.V1.Watch.Namespaces.Jobs.GetNamespaceQuery.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Batch.V1.Watch.Namespaces.Jobs.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts5.Batch.V1.Watch.Namespaces.Jobs.GetNamespaceName.route", expected: 3) {
                Benchmark.consume(KubernetesContracts5.Batch.V1.Watch.Namespaces.Jobs.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts5.Batch.V1.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts5.Batch.V1.Get.route) }
            Self.record("KubernetesContracts5.Batch.Get.route", expected: 2) { Benchmark.consume(KubernetesContracts5.Batch.Get.route) }
            Self.record("KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Get.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Replace.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Patch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Status.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Status.Get.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Status.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Status.Replace.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Status.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Status.Patch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.CertificateSigningRequests.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.List.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Watch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Create.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.CertificateSigningRequests.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.DeleteCollection.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Get.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Replace.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Patch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Delete.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.ClusterTrustBundles.List.route", expected: 4) { Benchmark.consume(KubernetesContracts5.Certificates.V1.ClusterTrustBundles.List.route) }
            Self.record("KubernetesContracts5.Certificates.V1.ClusterTrustBundles.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.ClusterTrustBundles.Watch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.ClusterTrustBundles.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.ClusterTrustBundles.Create.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.ClusterTrustBundles.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.ClusterTrustBundles.DeleteCollection.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.ClusterTrustBundles.Get.route", expected: 4) { Benchmark.consume(KubernetesContracts5.Certificates.V1.ClusterTrustBundles.Get.route) }
            Self.record("KubernetesContracts5.Certificates.V1.ClusterTrustBundles.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.ClusterTrustBundles.Replace.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.ClusterTrustBundles.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.ClusterTrustBundles.Patch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.ClusterTrustBundles.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.ClusterTrustBundles.Delete.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Status.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Status.Get.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Status.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Status.Replace.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Status.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Status.Patch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.List.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Watch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Create.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.DeleteCollection.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Get.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Replace.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Patch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Namespaces.PodCertificateRequests.Delete.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.PodCertificateRequests.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.PodCertificateRequests.List.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.PodCertificateRequests.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.PodCertificateRequests.Watch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Watch.CertificateSigningRequests.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Watch.CertificateSigningRequests.GetQuery.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Watch.CertificateSigningRequests.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Watch.CertificateSigningRequests.GetName.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Watch.ClusterTrustBundles.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Watch.ClusterTrustBundles.GetQuery.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Watch.ClusterTrustBundles.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Watch.ClusterTrustBundles.GetName.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Watch.Namespaces.PodCertificateRequests.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Watch.Namespaces.PodCertificateRequests.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Watch.Namespaces.PodCertificateRequests.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Watch.Namespaces.PodCertificateRequests.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Watch.PodCertificateRequests.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1.Watch.PodCertificateRequests.Get.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Certificates.V1.Get.route) }
            Self.record("KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.List.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.Watch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.Create.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.DeleteCollection.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.Get.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.Replace.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.Patch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.ClusterTrustBundles.Delete.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Get.route", expected: 5) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Get.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Replace.route", expected: 5) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Replace.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Patch.route", expected: 5) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Patch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.List.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Watch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Create.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Create.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.DeleteCollection.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.DeleteCollection.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Get.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Replace.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Replace.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Patch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Patch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Delete.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Delete.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.PodCertificateRequests.List.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.PodCertificateRequests.List.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.PodCertificateRequests.Watch.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.PodCertificateRequests.Watch.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Watch.ClusterTrustBundles.GetQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Watch.ClusterTrustBundles.GetQuery.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Watch.ClusterTrustBundles.GetName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Watch.ClusterTrustBundles.GetName.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Watch.Namespaces.PodCertificateRequests.GetNamespaceQuery.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Watch.Namespaces.PodCertificateRequests.GetNamespaceQuery.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Watch.Namespaces.PodCertificateRequests.GetNamespaceName.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Watch.Namespaces.PodCertificateRequests.GetNamespaceName.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Watch.PodCertificateRequests.Get.route", expected: 4) {
                Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Watch.PodCertificateRequests.Get.route)
            }
            Self.record("KubernetesContracts5.Certificates.V1beta1.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Certificates.V1beta1.Get.route) }
            Self.record("KubernetesContracts5.Certificates.Get.route", expected: 3) { Benchmark.consume(KubernetesContracts5.Certificates.Get.route) }
        }
    }
#endif
