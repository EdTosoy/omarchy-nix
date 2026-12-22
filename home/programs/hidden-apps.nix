{ ... }:

{
  xdg.dataFile = {
    "applications/omarchy-agent.desktop" = {
      force = true;
      text = ''
        [Desktop Entry]
        Type=Application
        Name=Agent
        Hidden=true
      '';
    };

    "applications/foot.desktop" = {
      force = true;
      text = ''
        [Desktop Entry]
        Type=Application
        Name=Foot
        Hidden=true
      '';
    };

    "applications/footclient.desktop" = {
      force = true;
      text = ''
        [Desktop Entry]
        Type=Application
        Name=Foot Client
        Hidden=true
      '';
    };

    "applications/foot-server.desktop" = {
      force = true;
      text = ''
        [Desktop Entry]
        Type=Application
        Name=Foot Server
        Hidden=true
      '';
    };

    "applications/omaview.desktop" = {
      force = true;
      text = ''
        [Desktop Entry]
        Type=Application
        Name=Media Viewer
        Hidden=true
      '';
    };

    "applications/omasnap.desktop" = {
      force = true;
      text = ''
        [Desktop Entry]
        Type=Application
        Name=Screenshot
        Hidden=true
      '';
    };

    "applications/org.gnome.Papers.desktop" = {
      force = true;
      text = ''
        [Desktop Entry]
        Type=Application
        Name=Document Viewer
        Hidden=true
      '';
    };

    "applications/org.gnome.Papers-previewer.desktop" = {
      force = true;
      text = ''
        [Desktop Entry]
        Type=Application
        Name=Document Viewer Previewer
        Hidden=true
      '';
    };
  };
}
