{
  fetchFromGitHub,
  joulescope,
  pyjls,
  pyjoulescope_driver,
  pyside6-qtads,
  python3Packages,
}:

python3Packages.buildPythonApplication rec {
  pname = "joulescope_ui";
  version = "1.4.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jetperch";
    repo = "pyjoulescope_ui";
    tag = "v${version}";
    hash = "sha256-YLMOwUp04nJe/CdbcEflZRhs3tLqP8mkIrv3XSel5n8=";
  };

  build-system = with python3Packages; [
    polib
    pyside6
    setuptools
    wheel
  ];

  dependencies = with python3Packages; [
    appnope
    fs
    joulescope
    markdown
    psutil
    pyjls
    pyopengl
    pyjoulescope_driver
    pyqtgraph
    pyside6
    pyside6-qtads
    python-dateutil
    qtpy
    requests
    watchdog
  ];

  pythonRelaxDeps = [
    "pyqtgraph"
    "PySide6"
    "PySide6-QtAds"
  ];

  pythonImportsCheck = [ "joulescope_ui" ];
}
