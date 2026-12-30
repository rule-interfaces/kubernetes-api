public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts7.Node.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var runtimeClasses: KubernetesContracts7.Node.V1.Watch.RuntimeClasses { get }
        }
    }
}

extension KubernetesContracts7.Node.V1.Watch: HTTP.Interface {}
