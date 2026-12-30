public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Openid: Openid.Interface, Sendable {
        public protocol Interface {
            var v1: KubernetesContracts9.Openid.V1 { get }
        }
    }
}

extension KubernetesContracts9.Openid: HTTP.Interface {}
