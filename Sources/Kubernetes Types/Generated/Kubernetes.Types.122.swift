public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum BatchV1CronJobDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case batchV1CronJob(Kubernetes.BatchV1CronJob)
        case other(JSON)
    }
}

extension Kubernetes.BatchV1CronJobDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("CronJob") { return .batchV1CronJob(try Kubernetes.BatchV1CronJob.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .batchV1CronJob(let value): try Kubernetes.BatchV1CronJob.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
