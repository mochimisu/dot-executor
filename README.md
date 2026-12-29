# Dot executor

A Linux user service for an already enrolled native Codex executor. This
supervisor does not enroll devices. Use a distinct approved environment ID per
machine and never run a GUI executor with the same ID concurrently.

Import `homeManagerModules.default`. Set `services.dot-executor.enable`,
`hostName` and `environmentId` on the host. Override `services.dot-executor.package`
with `pkgs.callPackage .../package.nix { codex = myCodex; }` for a custom CLI.
Private login state belongs in the user's home, outside Git and the Nix store.

Run `nix flake check` to build and test, or `nix run . -- --help` for usage.
