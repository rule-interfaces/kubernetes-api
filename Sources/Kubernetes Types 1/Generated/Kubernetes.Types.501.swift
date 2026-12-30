import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ImageVolumeStatus: Hashable, Sendable, JSON.Coded {
        @Named("imageRef")
        public var imageRef: String?

        public init(imageRef: String? = nil) {
            self.imageRef = imageRef
        }
    }
}
