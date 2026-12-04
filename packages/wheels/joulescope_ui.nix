{
  lib,
  fetchFromGitHub,
  joulescope,
  joulescope_event_analyzer,
  pyjls,
  pyjoulescope_driver,
  pyside6-qtads,
  python3Packages,
  qt6,
  stdenv,
}:

python3Packages.buildPythonApplication rec {
  pname = "joulescope_ui";
  version = "1.8.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jetperch";
    repo = "pyjoulescope_ui";
    tag = "v${version}";
    hash = "sha256-u9GIds6v4wLd/nSu5oncG99/Qcyi1Up/uc/nckPx9Cc=";
  };

  postPatch = ''
    substituteInPlace setup.py \
      --replace-fail "raise ValueError('Could not find rcc executable')" "return '${qt6.qtbase}/libexec/rcc'"
  '';

  # Upstream's sdist command generates the Qt resources used by both builds.
  preBuild = "python setup.py sdist";

  build-system = with python3Packages; [
    polib
    pyside6
    setuptools
    wheel
  ];

  dependencies =
    with python3Packages;
    [
      appnope
      joulescope
      joulescope_event_analyzer
      markdown
      psutil
      pyjls
      pyopengl
      pyjoulescope_driver
      pyqtgraph
      pyserial
      pyside6
      pyside6-qtads
      python-dateutil
      qtpy
      requests
      watchdog
    ]
    ++ lib.optional stdenv.hostPlatform.isx86_64 python3Packages.pyopengl-accelerate;

  # App Nap is macOS-only; the Linux fallback in nixpkgs' Appnope 1.x is compatible.
  pythonRelaxDeps = [ "appnope" ];

  pythonImportsCheck = [ "joulescope_ui" ];
}
