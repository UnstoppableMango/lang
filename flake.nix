{
  description = "My pet lang so I can tell people I work on stuff like this";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    systems.url = "github:UnstoppableMango/nix-systems";

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    crane.url = "github:ipetkov/crane";

    mynix = {
      url = "github:unstoppablemango/nix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.gomod2nix.follows = "tdl/gomod2nix";
      inputs.systems.follows = "systems";
      inputs.treefmt-nix.follows = "treefmt-nix";
    };

    # The construct model in `model/` is checked by tdl's own flake module.
    tdl = {
      url = "github:UnstoppableMango/tdl";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.systems.follows = "systems";
      inputs.flake-parts.follows = "flake-parts";
      inputs.treefmt-nix.follows = "treefmt-nix";
    };
  };

  outputs =
    inputs@{ flake-parts, crane, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = import inputs.systems;
      imports = with inputs; [
        systems.flakeModule or { }
        treefmt-nix.flakeModule
        tdl.flakeModules.default
        mynix.flakeModules.ci
      ];

      perSystem =
        {
          pkgs,
          lib,
          inputs',
          ...
        }:
        let
          inherit (inputs'.fenix.packages.stable) toolchain;
          craneLib = (crane.mkLib pkgs).overrideToolchain (_: toolchain);

          llvm = pkgs.callPackage ./nix/llvm.nix { };

          features = pkgs.callPackage ./nix/feature-flags.nix {
            enabled = { };
          };

          compiler = pkgs.callPackage ./nix/compiler.nix {
            inherit craneLib features llvm;
          };
        in
        {
          # `tdl check` and `tdl fmt --check` over the construct model.
          tdl = {
            package = inputs'.tdl.packages.default;
            src = ./model;
            files = [ "ast.tdl" ];
            # Its shell needs `tdl-gmk` from tdl's overlay, and nothing here
            # pulls it in.
            devShell.enable = false;
          };

          packages = {
            inherit compiler;
            default = compiler;
          };

          # The golden tests run under `cargo test` inside the compiler build.
          # This covers the part they cannot: that the emitted IR links and runs.
          checks.e2e =
            pkgs.runCommand "unmangc-e2e"
              {
                nativeBuildInputs = [
                  compiler
                  pkgs.clang
                ];
              }
              ''
                unmangc ${./hack/hello.lang} > hello.ll
                clang -Wno-override-module hello.ll -o hello
                ./hello > actual.txt
                diff -u ${./hack/hello.expected} actual.txt
                touch $out
              '';

          devShells.default = pkgs.mkShellNoCC ({
            packages = [
              pkgs.clang
              pkgs.gnumake
              pkgs.nixfmt
              toolchain
            ]
            ++ llvm.nativeBuildInputs
            ++ llvm.buildInputs;

            inherit (llvm) LLVM_SYS_211_PREFIX LIBRARY_PATH;
            LD_LIBRARY_PATH = llvm.libPath;
            UNMANGC = lib.getExe compiler;
          });

          treefmt.programs = {
            nixfmt.enable = true;
            mdformat = {
              enable = true;
              # Design docs carry YAML frontmatter; plain mdformat rewrites it into a heading.
              # The influence grid is GFM tables with footnotes; plain mdformat escapes footnotes.
              plugins = ps: [
                ps.mdformat-frontmatter
                ps.mdformat-gfm
                ps.mdformat-footnote
              ];
            };
            rustfmt = {
              enable = true;
              package = inputs'.fenix.packages.stable.rustfmt;
              edition = "2021";
            };
          };

          treefmt.settings.global.excludes = [
            ".agents/skills/**"
            ".claude/skills/**"
          ];
        };
    };
}
