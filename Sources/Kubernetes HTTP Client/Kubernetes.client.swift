#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Kubernetes

    extension Kubernetes {
        public static func client(
            access: IETF.RFC.`6750`.Bearer? = nil,
            origin: IETF.RFC.`3986`.URI,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            guard let access else { return client.origin(origin) }
            return try client.origin(origin).bearer(access)
        }
    }
#endif
