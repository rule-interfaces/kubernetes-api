public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Contracts_2
public import Kubernetes_Contracts_3
public import Kubernetes_Types_1

extension KubernetesContracts10 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resource: Resource.Interface, Sendable {
        public protocol Interface {
            var v1: KubernetesContracts2.Resource.V1 { get }
            var v1alpha3: KubernetesContracts2.Resource.V1alpha3 { get }
            var v1beta2: KubernetesContracts3.Resource.V1beta2 { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup
        }
    }
}

extension KubernetesContracts10.Resource: HTTP.Interface {}

extension KubernetesContracts10.Resource.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/resource.k8s.io"
        HTTP.Segment("")
    }
}

extension KubernetesContracts10.Resource {
    public typealias V1 = KubernetesContracts2.Resource.V1
}

extension KubernetesContracts10.Resource {
    public typealias V1alpha3 = KubernetesContracts2.Resource.V1alpha3
}

extension KubernetesContracts10.Resource {
    public typealias V1beta2 = KubernetesContracts3.Resource.V1beta2
}
