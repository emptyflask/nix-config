# Upstream AppImage; nixpkgs' source build lags behind. Shadows pkgs.photocraft.
{
  appimageTools,
  fetchurl,
}: let
  pname = "photocraft";
  version = "0.24.4";
  src = fetchurl {
    url = "https://github.com/storytold/photocraft/releases/download/v${version}/photocraft-${version}-linux-x86_64.AppImage";
    sha256 = "f0ee15cde4ca3b9882477d26b6e7445905ee830ebf71e2d6a98f526a674a2c27";
  };
  contents = appimageTools.extract {inherit pname version src;};
in
  appimageTools.wrapType2 {
    inherit pname version src;
    # Nix ships the .desktop/icons; skip the AppImage's own ~/.local/share registration.
    profile = "export PHOTOCRAFT_NO_DESKTOP_INTEGRATION=1";
    extraInstallCommands = ''
      install -Dm444 ${contents}/*.desktop -t $out/share/applications
      cp -r ${contents}/usr/share/icons $out/share 2>/dev/null || true
    '';
  }
