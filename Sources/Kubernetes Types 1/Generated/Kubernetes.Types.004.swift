import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ConfigMap: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        @Named("binaryData")
        public var binaryData: [String: IETF.RFC.`4648`.Base64.Bytes]?
        public var data: [String: String]?
        public var immutable: Bool?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?

        public init(
            apiVersion: String? = nil,
            binaryData: [String: IETF.RFC.`4648`.Base64.Bytes]? = nil,
            data: [String: String]? = nil,
            immutable: Bool? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil
        ) {
            self.apiVersion = apiVersion
            self.binaryData = binaryData
            self.data = data
            self.immutable = immutable
            self.kind = kind
            self.metadata = metadata
        }
    }
}
