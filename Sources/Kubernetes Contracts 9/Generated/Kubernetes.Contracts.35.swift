public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts9.Openid {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var jwks: KubernetesContracts9.Openid.V1.Jwks { get }
        }
    }
}

extension KubernetesContracts9.Openid.V1: HTTP.Interface {}
