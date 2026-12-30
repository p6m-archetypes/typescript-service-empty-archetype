--- The overlay's own layout (docs/design/archetype.md): a render writes the platform layer in
--- place at the destination root, fully rendered, with manifests that parse, and no project.
---
--- The rendering comes from `p6m.empty.spec{}` + `p6m.empty.render`, the same harness the overlay
--- standards in proofs/overlay.prova.lua use. Those hold the seams a retrofit breaks on (E1–E7);
--- this file holds the list of files the README promises. Nothing builds or boots (E7).

local p6m = require("p6m")

-- The claims these proofs back.
local D = "docs/design/archetype.md#"

local overlay = p6m.empty.spec{
  language = "typescript",
  application = "Example Service",
  solution = "acme-platform",
  registry = "ghcr.io/acme",
  protocol = "REST",
}

archetect.verify(p6m.empty.render(overlay), {
  name = overlay.label .. ":layout",
  expected_files = {
    ".github/workflows/build.yaml",
    ".github/workflows/promote.yaml",
    ".platform/docker/local/Dockerfile",
    ".platform/docker/prd/Dockerfile",
    ".dockerignore",
    ".platform/kubernetes/base/application.yaml",
    ".platform/kubernetes/base/kustomization.yaml",
    ".platform/kubernetes/dev/kustomization.yaml",
    ".platform/kubernetes/stg/kustomization.yaml",
    ".platform/kubernetes/prd/kustomization.yaml",
    ".editorconfig",
    ".gitattributes",
    ".gitignore",
  },
  -- An overlay generates no project scaffolding and no domain code.
  absent_files = {
    "package.json",
    "tsconfig.json",
    "src",
    "tests",
  },
  yaml_globs = { ".platform/kubernetes/**/*.yaml" },
  covers = D .. "overlay-layout",
})
