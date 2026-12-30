import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1VolumeMount: Hashable, Sendable, JSON.Coded {
        @Named("mountPath")
        public var mountPath: String
        public var name: String
        @Named("bindMountOptions")
        public var bindMountOptions: [String]?
        @Named("mountPropagation")
        public var mountPropagation: String?
        @Named("readOnly")
        public var readOnly: Bool?
        @Named("recursiveReadOnly")
        public var recursiveReadOnly: String?
        @Named("subPath")
        public var subPath: String?
        @Named("subPathExpr")
        public var subPathExpr: String?

        public init(
            mountPath: String,
            name: String,
            bindMountOptions: [String]? = nil,
            mountPropagation: String? = nil,
            readOnly: Bool? = nil,
            recursiveReadOnly: String? = nil,
            subPath: String? = nil,
            subPathExpr: String? = nil
        ) {
            self.mountPath = mountPath
            self.name = name
            self.bindMountOptions = bindMountOptions
            self.mountPropagation = mountPropagation
            self.readOnly = readOnly
            self.recursiveReadOnly = recursiveReadOnly
            self.subPath = subPath
            self.subPathExpr = subPathExpr
        }
    }
}
