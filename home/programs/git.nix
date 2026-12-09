{ pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings.user.name = "Samsel100";
    settings.user.email = "luuktorn123@gmail.com";
  };
}