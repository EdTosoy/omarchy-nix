{ pkgs, ... }:

{
  home.packages = with pkgs; [
    qutebrowser
  ];

  home.file.".config/qutebrowser/config.py".source =
    ../../config/qutebrowser/config.py;

  home.file.".local/share/qutebrowser-clean/data/greasemonkey".source =
    ../../config/qutebrowser/greasemonkey;

  home.file.".config/qutebrowser/styles".source =
    ../../config/qutebrowser/styles;

  home.file.".local/bin/qutebrowser-clean".text = ''
    #!/usr/bin/env bash
    export QT_OPENGL=software
    export QT_QUICK_BACKEND=software

    exec ${pkgs.qutebrowser}/bin/qutebrowser \
      --basedir "$HOME/.local/share/qutebrowser-clean" \
      --config-py "$HOME/.config/qutebrowser/config.py" \
      "$@"
  '';

  home.file.".local/bin/qutebrowser-clean".executable = true;

  home.file.".local/share/applications/org.qutebrowser.qutebrowser.desktop".text = ''
    [Desktop Entry]
    Name=Qutebrowser
    GenericName=Web Browser
    Comment=Keyboard-driven web browser
    Type=Application
    Exec=/home/jie/.local/bin/qutebrowser-clean %U
    Icon=qutebrowser
    Terminal=false
    StartupNotify=true
    StartupWMClass=qutebrowser
    Categories=Network;WebBrowser;
    MimeType=text/html;text/xml;application/xhtml+xml;x-scheme-handler/http;x-scheme-handler/https;
  '';
}
