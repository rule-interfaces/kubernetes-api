import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1Secret: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var data: [String: IETF.RFC.`4648`.Base64.Bytes]?
        public var immutable: Bool?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        @Named("stringData")
        public var stringData: [String: String]?
        public var type: String?

        public init(
            apiVersion: String? = nil,
            data: [String: IETF.RFC.`4648`.Base64.Bytes]? = nil,
            immutable: Bool? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            stringData: [String: String]? = nil,
            type: String? = nil
        ) {
            self.apiVersion = apiVersion
            self.data = data
            self.immutable = immutable
            self.kind = kind
            self.metadata = metadata
            self.stringData = stringData
            self.type = type
        }
    }
}

extension Kubernetes.CoreV1Secret: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "apiVersion": apiVersion as Any,
                "data": data.map { _ in "hidden" } as Any,
                "immutable": immutable as Any,
                "kind": kind as Any,
                "metadata": metadata as Any,
                "stringData": stringData.map { _ in "hidden" } as Any,
                "type": type as Any,
            ],
            displayStyle: .struct
        )
    }
}
