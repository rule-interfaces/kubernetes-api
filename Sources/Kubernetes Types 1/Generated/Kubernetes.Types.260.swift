public import JSON

extension Kubernetes {
    public enum IntOrString: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int32)
        indirect case text(String)
        case other(JSON)
    }
}

extension Kubernetes.IntOrString {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int32.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int32.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
