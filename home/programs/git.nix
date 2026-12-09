{ pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings.user.name = "Luuk";
    settings.user.email = "luuktorn@gmail.com";
  };
}