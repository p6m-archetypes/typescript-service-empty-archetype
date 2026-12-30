# What the archetype renders

typescript-service-empty-archetype is a retrofit overlay. Run against an existing TypeScript
project, it renders only the platform layer: CI, container builds, Kubernetes manifests and editor
settings. It renders no project and no domain code. This page states what a render guarantees. The
proofs in [proofs/](../../proofs/) render this checkout and check each claim, so a change is caught
before a release moves the archetype's tag.

Each normative sentence carries a `<!-- claim: id -->` anchor. A proof names the claims it proves
with `covers`, and CI fails when a claim has no passing proof, or a proof has no claim.

The overlay standards E1–E7 (confinement to the platform layer, leaving the application's files
alone, the prompt surface, image names that agree across CI, manifests and CD, and the layout
vocabulary) are held by `proofs/overlay.prova.lua`. Those tests come from prova-p6m-standards, and
its own `docs/standards.md` states their claims, so they aren't repeated here.

## The render

<!-- claim: overlay-layout -->
A render writes, in place at the destination root: the CI workflows `.github/workflows/build.yaml`
and `promote.yaml`; both Dockerfiles under `.platform/docker/` and a `.dockerignore`; the
PlatformApplication kustomize base under `.platform/kubernetes/base/` with `dev`, `stg` and `prd`
overlays; and `.editorconfig`, `.gitattributes` and `.gitignore`. It writes no `package.json`, no
`tsconfig.json`, no `src/` and no `tests/`. No template marker survives the render, and every
Kubernetes manifest parses as YAML.
