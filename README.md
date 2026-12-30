# kubernetes-api

The whole API of Kubernetes, generated as typed Swift.

## Left out

- `exec`, `attach` and `portforward` of a pod need a connection that is upgraded to WebSocket or SPDY. The calls are there, as the description has them, but an HTTP client does not hold such a connection.
- Reading a kubeconfig file, signing in at a cloud's cluster and trusting a cluster's own certificate: the address, the certificate and the token are yours. The certificates belong to the transport of the `HTTP.Client` you give; without `access` no token is sent.
- YAML, CBOR and Protocol Buffers: every body and reply is JSON, except the body of a patch, which is bytes of the kind you name.
- The query of a request to a proxied server: `proxy("orders")` holds a path alone.
- Your own resources (those of a `CustomResourceDefinition`): the description holds the definition, not what it defines.
- A mark at the end of a watch: Kubernetes states none, so a watch ends where the server closes it, and one that is cut between two changes is not told apart from a whole one. One that is cut within a change throws. Go on from the last `resourceVersion` you read.

`http` is an `HTTP.Client`:

```swift
let client = try Kubernetes.client(access: .init(token: token), origin: address, over: http)
let kubernetes = Kubernetes.Path(Kubernetes.API(over: client))

let pods = try await kubernetes.core.v1.namespace("shop").pods.list(labelSelector: "app=web")

for try await change in try await kubernetes.core.v1.namespace("shop").pods.watch(resourceVersion: pods.metadata?.resourceVersion) {
    let pod = try Kubernetes.CoreV1Pod.coder.parse(json: change.object)
    print(change.type, pod.metadata?.name ?? "")
}
```

An event of the type `ERROR` holds a `Kubernetes.MetaV1Status` as its `object`, such as when the `resourceVersion` is too old.

A patch names its kind. This one is a server-side apply, whose YAML may be JSON:

```swift
try await kubernetes.apps.v1.namespace("shop").deployment("web").patch(
    .init(fieldManager: "shop"),
    .init(bytes, as: .init("application/apply-patch+yaml"))
)
```

`pods.deleteCollection()` without a selector deletes every pod of the namespace.

## Notice

This package is independent of Kubernetes: it is not made, checked or endorsed by the project, the Cloud Native Computing Foundation or The Linux Foundation.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from the project's own description of its API, `Tests/Fixtures/swagger.json`: [`api/openapi-spec/swagger.json`](https://github.com/kubernetes/kubernetes/blob/v1.38.0/api/openapi-spec/swagger.json) of Kubernetes v1.38.0, unchanged. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add. `Tests/Fixtures/NOTICE.md` names what is corrected in it, and from which source.

`swift run --traits Generator "Kubernetes Generator" generate --description Tests/Fixtures/swagger.json` writes the files again, and `coverage` in the place of `generate` lists what is missing.
