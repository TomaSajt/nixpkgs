{
  lib,
  fetchurl,
  appimageTools,
}:
appimageTools.wrapType2 (finalAttrs: {
  pname = "noteblockstudio";
  version = "3.12.0-rc.2";

  src = fetchurl {
    url = "https://github.com/OpenNBS/NoteBlockStudio/releases/download/v${finalAttrs.version}/3.Minecraft.Note.Block.Studio.AppImage";
    hash = "sha256-sGKTyn6h62K6xtQvcAa58F0KbBadrnenp9nCbWHgVTA=";
  };

  extraInstallCommands = ''
    install -Dm644 ${finalAttrs.contents}/org.opennbs.onbs.desktop \
      -t $out/share/applications/
    install -Dm644 ${finalAttrs.contents}/usr/share/mime/packages/opennbs-nbs.xml \
      -t $out/share/mime/packages/
    install -Dm644 ${finalAttrs.contents}/usr/share/icons/hicolor/64x64/apps/org.opennbs.onbs.png \
      -t $out/share/icons/hicolor/64x64/apps/


    substituteInPlace $out/share/applications/org.opennbs.onbs.desktop \
      --replace-fail 'Exec=AppRun' 'Exec=noteblockstudio'
  '';

  meta = {
    description = "Open-source Minecraft music editor";
    homepage = "https://noteblock.studio";
    license = lib.licenses.mit;
    mainProgram = "noteblockstudio";
    maintainers = with lib.maintainers; [
      tomasajt
    ];
    platforms = [
      "x86_64-linux"
    ];
  };
})
