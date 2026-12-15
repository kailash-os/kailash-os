# Folds the category tree into one importable module list (§3.2 <https://github.com/kailash-os/kailash-os/blob/master/docs/spec.md#32-the-kailash-os-repo-layout>).
# Layer modules land per their roadmap items; empty dirs are folded as
# no-ops until then.
{ lib, ... }: {
  imports = [
    ./base
    ./classic
    ./attack
    ./defence
    ./ops
  ];
}
