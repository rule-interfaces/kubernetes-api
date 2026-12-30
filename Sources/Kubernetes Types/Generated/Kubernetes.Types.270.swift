import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1CSINodeSpec: Hashable, Sendable, JSON.Coded {
        @Named("driverRegistrations")
        public var driverRegistrations: [Kubernetes.StorageV1CSINodeDriverRegistration]?
        public var drivers: [Kubernetes.StorageV1CSINodeDriver]?

        public init(driverRegistrations: [Kubernetes.StorageV1CSINodeDriverRegistration]? = nil, drivers: [Kubernetes.StorageV1CSINodeDriver]? = nil) {
            self.driverRegistrations = driverRegistrations
            self.drivers = drivers
        }
    }
}
