{ ... }:

{
  home.stateVersion = "25.11";
  imports = [
    ./plasma.nix
    ./fonts.nix
    ./git.nix
    ./fish.nix
    ./zen.nix
    ./gram.nix
  ];
}
