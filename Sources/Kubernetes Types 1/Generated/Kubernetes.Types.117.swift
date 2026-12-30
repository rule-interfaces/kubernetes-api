import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1ListMeta: Hashable, Sendable, JSON.Coded {
        public var `continue`: String?
        @Named("remainingItemCount")
        public var remainingItemCount: Int64?
        @Named("resourceVersion")
        public var resourceVersion: String?
        @Named("selfLink")
        public var selfLink: String?
        @Named("shardInfo")
        public var shardInfo: Kubernetes.MetaV1ShardInfo?

        public init(continue: String? = nil, remainingItemCount: Int64? = nil, resourceVersion: String? = nil, selfLink: String? = nil, shardInfo: Kubernetes.MetaV1ShardInfo? = nil) {
            self.`continue` = `continue`
            self.remainingItemCount = remainingItemCount
            self.resourceVersion = resourceVersion
            self.selfLink = selfLink
            self.shardInfo = shardInfo
        }
    }
}
