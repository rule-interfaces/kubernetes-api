public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Kubernetes_Contracts_1
public import Kubernetes_Contracts_10
public import Kubernetes_Contracts_2
public import Kubernetes_Contracts_3
public import Kubernetes_Contracts_4
public import Kubernetes_Contracts_5
public import Kubernetes_Contracts_6
public import Kubernetes_Contracts_7
public import Kubernetes_Contracts_8
public import Kubernetes_Contracts_9

extension KubernetesContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var wellKnown: KubernetesContracts3.WellKnown { get }
            var core: KubernetesContracts10.Core { get }
            var apis: KubernetesContracts3.Apis { get }
            var admissionregistration: KubernetesContracts3.Admissionregistration { get }
            var apiextensions: KubernetesContracts4.Apiextensions { get }
            var apiregistration: KubernetesContracts4.Apiregistration { get }
            var apps: KubernetesContracts4.Apps { get }
            var authentication: KubernetesContracts4.Authentication { get }
            var authorization: KubernetesContracts4.Authorization { get }
            var autoscaling: KubernetesContracts5.Autoscaling { get }
            var batch: KubernetesContracts5.Batch { get }
            var certificates: KubernetesContracts5.Certificates { get }
            var coordination: KubernetesContracts6.Coordination { get }
            var discovery: KubernetesContracts6.Discovery { get }
            var events: KubernetesContracts6.Events { get }
            var flowcontrolApiserver: KubernetesContracts6.FlowcontrolApiserver { get }
            var internalApiserver: KubernetesContracts6.InternalApiserver { get }
            var lifecycle: KubernetesContracts7.Lifecycle { get }
            var networking: KubernetesContracts7.Networking { get }
            var node: KubernetesContracts7.Node { get }
            var policy: KubernetesContracts7.Policy { get }
            var rbacAuthorization: KubernetesContracts8.RbacAuthorization { get }
            var resource: KubernetesContracts10.Resource { get }
            var scheduling: KubernetesContracts8.Scheduling { get }
            var storage: KubernetesContracts9.Storage { get }
            var storagemigration: KubernetesContracts9.Storagemigration { get }
            var logs: KubernetesContracts9.Logs { get }
            var openid: KubernetesContracts9.Openid { get }
            var version: KubernetesContracts9.Version { get }
        }
    }
}

extension KubernetesContracts.API: HTTP.Interface {}

extension KubernetesContracts.API {
    public typealias WellKnown = KubernetesContracts3.WellKnown
}

extension KubernetesContracts.API {
    public typealias Core = KubernetesContracts10.Core
}

extension KubernetesContracts.API {
    public typealias Apis = KubernetesContracts3.Apis
}

extension KubernetesContracts.API {
    public typealias Admissionregistration = KubernetesContracts3.Admissionregistration
}

extension KubernetesContracts.API {
    public typealias Apiextensions = KubernetesContracts4.Apiextensions
}

extension KubernetesContracts.API {
    public typealias Apiregistration = KubernetesContracts4.Apiregistration
}

extension KubernetesContracts.API {
    public typealias Apps = KubernetesContracts4.Apps
}

extension KubernetesContracts.API {
    public typealias Authentication = KubernetesContracts4.Authentication
}

extension KubernetesContracts.API {
    public typealias Authorization = KubernetesContracts4.Authorization
}

extension KubernetesContracts.API {
    public typealias Autoscaling = KubernetesContracts5.Autoscaling
}

extension KubernetesContracts.API {
    public typealias Batch = KubernetesContracts5.Batch
}

extension KubernetesContracts.API {
    public typealias Certificates = KubernetesContracts5.Certificates
}

extension KubernetesContracts.API {
    public typealias Coordination = KubernetesContracts6.Coordination
}

extension KubernetesContracts.API {
    public typealias Discovery = KubernetesContracts6.Discovery
}

extension KubernetesContracts.API {
    public typealias Events = KubernetesContracts6.Events
}

extension KubernetesContracts.API {
    public typealias FlowcontrolApiserver = KubernetesContracts6.FlowcontrolApiserver
}

extension KubernetesContracts.API {
    public typealias InternalApiserver = KubernetesContracts6.InternalApiserver
}

extension KubernetesContracts.API {
    public typealias Lifecycle = KubernetesContracts7.Lifecycle
}

extension KubernetesContracts.API {
    public typealias Networking = KubernetesContracts7.Networking
}

extension KubernetesContracts.API {
    public typealias Node = KubernetesContracts7.Node
}

extension KubernetesContracts.API {
    public typealias Policy = KubernetesContracts7.Policy
}

extension KubernetesContracts.API {
    public typealias RbacAuthorization = KubernetesContracts8.RbacAuthorization
}

extension KubernetesContracts.API {
    public typealias Resource = KubernetesContracts10.Resource
}

extension KubernetesContracts.API {
    public typealias Scheduling = KubernetesContracts8.Scheduling
}

extension KubernetesContracts.API {
    public typealias Storage = KubernetesContracts9.Storage
}

extension KubernetesContracts.API {
    public typealias Storagemigration = KubernetesContracts9.Storagemigration
}

extension KubernetesContracts.API {
    public typealias Logs = KubernetesContracts9.Logs
}

extension KubernetesContracts.API {
    public typealias Openid = KubernetesContracts9.Openid
}

extension KubernetesContracts.API {
    public typealias Version = KubernetesContracts9.Version
}
