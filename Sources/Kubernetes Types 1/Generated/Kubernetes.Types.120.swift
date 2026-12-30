import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1OwnerReference: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String
        public var kind: String
        public var name: String
        public var uid: String
        @Named("blockOwnerDeletion")
        public var blockOwnerDeletion: Bool?
        public var controller: Bool?

        public init(apiVersion: String, kind: String, name: String, uid: String, blockOwnerDeletion: Bool? = nil, controller: Bool? = nil) {
            self.apiVersion = apiVersion
            self.kind = kind
            self.name = name
            self.uid = uid
            self.blockOwnerDeletion = blockOwnerDeletion
            self.controller = controller
        }
    }
}
