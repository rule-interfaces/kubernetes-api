# Notice

`swagger.json` in this folder is a copy of `api/openapi-spec/swagger.json` on the branch `release-1.38` of
https://github.com/kubernetes/kubernetes. It is licensed under the Apache License 2.0, the text of which is in
`LICENSE`, unchanged from that branch. The repository has no NOTICE file, so none is copied here.

The weekly update (`.github/workflows/update.yml`) copies it again, from the address in `source.json`, so the history of the file says when its copy was made; the update stops when the licence text changes. The file is not changed by us. It follows Kubernetes 1.38: a newer minor release is not taken up by
itself.
`profile.json` states, in its `corrections`, what it gets wrong or leaves out.
The sources are files of the tag `v1.38.0`:

- **Watches.** A list with `watch=true` answers a line of JSON for each change,
  a `WatchEvent`, and the calls below `watch` answer nothing else
  (`staging/src/k8s.io/apiserver/pkg/endpoints/handlers/watch.go`). The
  description marks those calls as deprecated only in words.
- **Deletions.** `DELETE` of one object answers a `Status` once it is gone, and
  the object itself while it has to wait for its finalizers; the description
  states the `Status` alone (`DeleteResource` in
  `staging/src/k8s.io/apiserver/pkg/endpoints/handlers/delete.go`,
  `finalizeDelete` in `staging/src/k8s.io/apiserver/pkg/registry/generic/registry/store.go`).
  `DELETE` of a collection answers the list of what it held (`DeleteCollection`
  in the same file).
- **Options of a deletion.** They stand in the query and in the body. The server
  reads the query only where there is no body (`delete.go`), so they are left out
  of the query.
- **Patches.** The five kinds of patch share one body of no stated content. The
  body is bytes with a media type the caller names.
- **`IntOrString`** is a number or a text, not a text alone
  (`staging/src/k8s.io/apimachinery/pkg/util/intstr/intstr.go`).
- **Null.** `eventTime` of an `Event` of `events.k8s.io/v1` and `limits` of a
  `LimitRangeSpec` are required, and the server writes `null` for an empty one.
- **Fields that may be absent.** The description requires `reason`, `action`,
  `type`, `reportingController` and `reportingInstance` of an `Event` of
  `events.k8s.io/v1`, `imageRef` of an `ImageVolumeStatus`, `message` of a
  `StorageVersionCondition` and `volumeName` of a ScaleIO or StorageOS volume.
  The server leaves each out where it is empty (`omitempty` in the `types.go` of
  their groups in `staging/src/k8s.io/api`), so none is required here.
- **`command`** of `exec` and `ports` of `portforward` are lists
  (`staging/src/k8s.io/api/core/v1/types.go`).
- **Proxies** answer what the server behind them answers, so any success, as
  bytes; a `POST`, `PUT` or `PATCH` to one takes a body. `{path}` keeps its
  slashes, as does `{logpath}`.
- **`/logs/`** has a reply, a file or a list of files; the log of a pod is text;
  the two documents of OpenID are objects, not texts.
- **Secrets.** The values of a `Secret` and the tokens of a `TokenRequest` and a
  `TokenReview` are marked as sensitive.

The addresses are the vendor's. The calls take their names from the description's
tags and kinds: `/apis/rbac.authorization.k8s.io/v1/clusterroles` is
`rbacAuthorization.v1.clusterRoles`.
