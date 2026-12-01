{ self, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      treefmt = pkgs.treefmt.withConfig {
        runtimeInputs = [
          pkgs.deadnix
          pkgs.mdsh
          pkgs.nixfmt-rs
          pkgs.prettier
          pkgs.ruff
          # mdsh runs the commands embedded in the README
          pkgs.python3
        ];
        settings.formatter = {
          deadnix = {
            command = "deadnix";
            options = [ "--edit" ];
            includes = [ "*.nix" ];
          };
          mdsh = {
            command = "mdsh";
            options = [ "--inputs" ];
            includes = [ "README.md" ];
          };
          nixfmt = {
            command = "nixfmt";
            includes = [ "*.nix" ];
          };
          prettier = {
            command = "prettier";
            options = [ "--write" ];
            includes = [
              "*.md"
              "*.yaml"
              "*.yml"
            ];
          };
          ruff-check = {
            command = "ruff";
            options = [
              "check"
              "--fix"
            ];
            includes = [ "*.py" ];
          };
          ruff-format = {
            command = "ruff";
            options = [ "format" ];
            includes = [ "*.py" ];
          };
        };
      };
    in
    {
      formatter = treefmt;
      checks.treefmt = treefmt.check self;
    };
}
