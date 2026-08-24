{
  lib,
  joulescope,
  joulescope-ui-python,
  makeWrapper,
  pyjls,
  pyjoulescope_driver,
  pyside6-qtads,
  python3Packages,
  qt6,
  stdenv,
}:
let
  pname = "joulescope_ui";
  version = "1.7.0";

  pythonEnv = python3Packages.python.withPackages (ps: [
    ps.appnope
    ps.fs
    ps.markdown
    ps.polib
    ps.psutil
    ps.pyinstaller
    ps.pyopengl
    ps.pyqtgraph
    ps.pyserial
    ps.pyside6
    ps.python-dateutil
    ps.qtpy
    ps.requests
    ps.setuptools
    ps.watchdog
    joulescope
    joulescope-ui-python
    pyjls
    pyjoulescope_driver
    pyside6-qtads
  ]);
in
stdenv.mkDerivation {
  inherit pname version;

  src = joulescope-ui-python.src;

  nativeBuildInputs = [
    makeWrapper
    pythonEnv
    qt6.qtbase
    qt6.wrapQtAppsHook
  ];

  dontConfigure = true;

  buildPhase = ''
    runHook preBuild

    substituteInPlace setup.py \
      --replace-fail "raise ValueError('Could not find rcc executable')" "return '${qt6.qtbase}/libexec/rcc'"

    python setup.py sdist
    python -m PyInstaller joulescope.spec

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/lib
    cp -R dist/joulescope_${lib.replaceStrings [ "." ] [ "_" ] version} $out/lib/joulescope

    makeWrapper $out/lib/joulescope/joulescope_launcher $out/bin/joulescope_ui

    install -Dm644 /dev/stdin $out/lib/udev/rules.d/72-joulescope.rules <<'EOF'
    # Joulescope udev rules
    # Grants local active users access to Joulescope USB devices through systemd-logind.
    SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTRS{idVendor}=="16d0", ATTRS{idProduct}=="0e88", MODE="0666", TAG+="uaccess"
    SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTRS{idVendor}=="16d0", ATTRS{idProduct}=="0e87", MODE="0666", TAG+="uaccess"
    SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTRS{idVendor}=="16d0", ATTRS{idProduct}=="10ba", MODE="0666", TAG+="uaccess"
    SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTRS{idVendor}=="16d0", ATTRS{idProduct}=="10b9", MODE="0666", TAG+="uaccess"
    SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTRS{idVendor}=="16d0", ATTRS{idProduct}=="135a", MODE="0666", TAG+="uaccess"
    SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTRS{idVendor}=="16d0", ATTRS{idProduct}=="1359", MODE="0666", TAG+="uaccess"
    EOF

    runHook postInstall
  '';

  passthru = {
    pythonPackage = joulescope-ui-python;
  };

  meta = {
    description = "Joulescope graphical user interface";
    homepage = "https://github.com/jetperch/pyjoulescope_ui";
    license = lib.licenses.asl20;
    mainProgram = "joulescope_ui";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.fromSource ];
  };
}
