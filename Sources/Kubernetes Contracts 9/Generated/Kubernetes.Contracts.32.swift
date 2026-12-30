public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Storagemigration: Storagemigration.Interface, Sendable {
        public protocol Interface {
            var v1: KubernetesContracts9.Storagemigration.V1 { get }
            var v1beta1: KubernetesContracts9.Storagemigration.V1beta1 { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup
        }
    }
}

extension KubernetesContracts9.Storagemigration: HTTP.Interface {}

extension KubernetesContracts9.Storagemigration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/storagemigration.k8s.io"
        HTTP.Segment("")
    }
}
