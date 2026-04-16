{  lib
,  stdenv
,  makeWrapper
,  ninja
,  cmake
,  quickshell
,  qt6
}:
stdenv.mkDerivation {
  pname = "schnittstelle";
  version = "0.0.1";
  src = ../.;

  nativeBuildInputs = [
    makeWrapper
    ninja
    cmake
    qt6.wrapQtAppsHook
  ];

  buildInputs = [
    quickshell
    qt6.qtbase
    qt6.qtdeclarative
  ];

  postInstall =
  ''
    mkdir -p $out/share/schnittstelle
    cp ${../shell.qml} $out/share/schnittstelle/shell.qml

    makeWrapper ${quickshell}/bin/quickshell $out/bin/schnittstelle \
      --add-flags "-p $out/share/schnittstelle/shell.qml" \
      --set QML2_IMPORT_PATH "$out/lib/qt6/qml"
  '';

  meta = with lib; {
    description = "Desktop UI powered by QuickShell";
    mainProgram = "schnittstelle";
    homepage = "https://github.com/CONAME3/schnittstelle";
    license = licenses.gpl3Plus;
    platforms = platforms.linux;
  };
}
