{
  description = "Home";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    talhelper = {
      url = "github:budimanjojo/talhelper";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
    };
    krew2nix = {
      url = "github:a1994sc/krew2nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ {flake-parts, ...}:
    flake-parts.lib.mkFlake {inherit inputs;} {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];
      perSystem = {
        pkgs,
        system,
        ...
      }: let
        inherit (pkgs) mkShell;
        talosctl = pkgs.talosctl;
        talhelper = inputs.talhelper.packages.${system}.default;
        kubectl = inputs.krew2nix.packages.${system}.kubectl;
      in {
        devShells = let
          shellHook = ''
            export BATS_LIB_PATH="$(git rev-parse --show-toplevel)/test/test_helper"
          '';
          commonPackages = with pkgs; [
            (bats.withLibraries (p: [p.bats-detik]))
            argocd
            go-task
            kubeconform
            kubernetes-helm
            kustomize
            pre-commit
            talhelper
            talosctl
          ];
        in {
          ci = mkShell {
            inherit shellHook;
            packages =
              commonPackages
              ++ [
                kubectl
              ];
          };
          default = mkShell {
            inherit shellHook;
            BATS_FORMATTER = "pretty";
            CONTAINER_HOST = "unix:///run/podman/podman.sock";
            packages = with pkgs;
              commonPackages
              ++ [
                (kubectl.withKrewPlugins (p: [
                  p.cilium
                  p.cnpg
                  p.ctx
                  p.images
                  p.linstor
                  p.ns
                  p.oidc-login
                  p.pv-migrate
                  p.resource-capacity
                  p.sniff
                  p.tree
                  p.view-secret
                  p.kor
                ]))
                age
                cilium-cli
                crossplane-cli
                hubble
                k9s
                kopia
                kubernetes-helm
                kubeseal
                kubevirt
                kyverno
                qemu
                renovate
                sops
                ssh-to-age
                vcluster
                velero
                yamlfmt
                yq-go
              ];
          };
        };
      };
    };
}
