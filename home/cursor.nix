{ pkgs, ... }:

{
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    name = "Banana";
    size = 36;

    package = pkgs.runCommand "banana-cursor" {} ''
      mkdir -p $out/share/icons
      ln -s ${
        pkgs.fetchzip {
          url = "https://github.com/dreamsofautonomy/banana-cursor/releases/download/v2.2.0/Banana.tar.xz";
          hash = "sha256-FA7iKldiuvWizVcrbANGAKgtQ3r/7nQovn2Lk+utvIU=";
        }
      } $out/share/icons/Banana
    '';
  };

  home.sessionVariables = {
    XCURSOR_THEME = "Banana";
    XCURSOR_SIZE = "36";
  };
}
