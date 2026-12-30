import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1StatefulSetSpec: Hashable, Sendable, JSON.Coded {
        public var selector: Kubernetes.MetaV1LabelSelector
        public var template: Kubernetes.CoreV1PodTemplateSpec
        @Named("minReadySeconds")
        public var minReadySeconds: Int32?
        public var ordinals: Kubernetes.AppsV1StatefulSetOrdinals?
        @Named("persistentVolumeClaimRetentionPolicy")
        public var persistentVolumeClaimRetentionPolicy: Kubernetes.AppsV1StatefulSetPersistentVolumeClaimRetentionPolicy?
        @Named("podManagementPolicy")
        public var podManagementPolicy: String?
        public var replicas: Int32?
        @Named("revisionHistoryLimit")
        public var revisionHistoryLimit: Int32?
        @Named("serviceName")
        public var serviceName: String?
        @Named("updateStrategy")
        public var updateStrategy: Kubernetes.AppsV1StatefulSetUpdateStrategy?
        @Named("volumeClaimTemplates")
        public var volumeClaimTemplates: [Kubernetes.CoreV1PersistentVolumeClaim]?

        @inline(never)
        public init(
            selector: Kubernetes.MetaV1LabelSelector,
            template: Kubernetes.CoreV1PodTemplateSpec,
            minReadySeconds: Int32? = nil,
            ordinals: Kubernetes.AppsV1StatefulSetOrdinals? = nil,
            persistentVolumeClaimRetentionPolicy: Kubernetes.AppsV1StatefulSetPersistentVolumeClaimRetentionPolicy? = nil,
            podManagementPolicy: String? = nil,
            replicas: Int32? = nil,
            revisionHistoryLimit: Int32? = nil,
            serviceName: String? = nil,
            updateStrategy: Kubernetes.AppsV1StatefulSetUpdateStrategy? = nil,
            volumeClaimTemplates: [Kubernetes.CoreV1PersistentVolumeClaim]? = nil
        ) {
            self.selector = selector
            self.template = template
            self.minReadySeconds = minReadySeconds
            self.ordinals = ordinals
            self.persistentVolumeClaimRetentionPolicy = persistentVolumeClaimRetentionPolicy
            self.podManagementPolicy = podManagementPolicy
            self.replicas = replicas
            self.revisionHistoryLimit = revisionHistoryLimit
            self.serviceName = serviceName
            self.updateStrategy = updateStrategy
            self.volumeClaimTemplates = volumeClaimTemplates
        }
    }
}
