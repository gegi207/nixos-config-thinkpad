{ ... }:
let
  src = builtins.fetchTarball {
    url = "https://github.com/kubastick/claude-desktop-nixos/archive/e98bfe361515f6598edfb22f867b23e15e47d489.tar.gz";
    sha256 = "06lnrgyy2a04md5q4vzb1kihdz8kpsya3c79ql7y7bnk06spv5bd";
  };
in
{
  imports = [ "${src}/module.nix" ];
  nixpkgs.config.allowUnfree = true;
  programs.claude-desktop = {
    enable = true;
    cowork.users = [ "gregor" ];
  };
}
