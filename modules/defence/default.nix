# Layer DEFENCE category modules (§3.2 <https://github.com/kailash-os/kailash-os/blob/master/docs/spec.md#32-the-kailash-os-repo-layout> fold + §3.5 <https://github.com/kailash-os/kailash-os/blob/master/docs/spec.md#35-the-category-module-contract> contract). The full
# D-1…D-7 set lands with KA-24 (os#24): one §3.5 <https://github.com/kailash-os/kailash-os/blob/master/docs/spec.md#35-the-category-module-contract> category module per
# manifest category — `options.kailash.layers.defence.categories.<id>`
# composed config-only (the KA-09.1 typed spine declares the
# enable/packages baseline members). New category modules join this
# import list.
{ lib, ... }: {
  imports = [
    ./d-01-runtime-defence.nix
    ./d-02-detection-monitoring-observability.nix
    ./d-03-assurance-evals-benchmarks.nix
    ./d-04-provenance-signing-trust.nix
    ./d-05-threat-modelling.nix
    ./d-06-governance-regulation-mapping.nix
    ./d-07-standards-verification.nix
  ];
}
