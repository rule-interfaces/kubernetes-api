public import Kubernetes

extension Kubernetes.API {
    public enum Laws {}
}

extension Kubernetes.API.Laws {
    public static func reads(_ call: Kubernetes.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Kubernetes.API.router)
    }
}
