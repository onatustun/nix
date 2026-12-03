{
  nixConfig = {
    extra-substituters = [
      "https://nix-community.cachix.org"
      "https://cache.manic.systems"
      "https://cache.onatustun.com/zmk"
      "https://nyx-cache.chaotic.cx"
    ];

    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s="
      "zmk:zQgRE8h8eHNmG2btJWg4p6Hl2tuYwhkmfqsaxC5ju6I="
      "nyx-cache.chaotic.cx:dJxTrgMC3V3cFfyIiBQDQorG6k1LsqurH/srpMSq7qk="
    ];

    extra-experimental-features = [
      "flakes"
      "nix-command"
      "pipe-operators"
    ];
  };

  outputs =
    flakeInputs@{ self, ... }:
    let
      tackInputs = (import ./.tack) {
        inherit flakeInputs;
        overrides = flakeInputs.tackOverrides or { };
      };

      cleanInputs = removeAttrs tackInputs [
        "__functor"
        "_meta"
        "_patched"
      ];

      inputs = cleanInputs // {
        inherit (tackInputs) _meta;

        self = self // {
          inputs = cleanInputs;
        };
      };
    in
    import ./outputs.nix inputs;
}
