{
  lib,
  fetchFromGitHub,
  python3Packages,
  qt6,
}:

python3Packages.buildPythonPackage rec {
  pname = "pyside6-qtads";
  version = "4.5.0.5";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "mborgerson";
    repo = "pyside6_qtads";
    tag = "v${version}";
    fetchSubmodules = true;
    hash = "sha256-/0tQEq+lk0ZvlpRm001GdhaRngLvZLk5+xvjgZyojjg=";
  };

  patches = [ ./patches/pyside6-qtads-find-nix-deps.patch ];

  postPatch = ''
    substituteInPlace setup.py \
      --replace-fail 'f"-DPython_EXECUTABLE={Path(sys.executable)}"' 'f"-DPython_EXECUTABLE={Path(sys.executable)}", "-Dshiboken_generator_path=@shiboken6@/bin", "-Dpyside_path=@pyside6@/share/PySide6"' \
      --replace-fail 'py_limited_api=True' 'py_limited_api=False' \
      --replace-fail @shiboken6@ ${python3Packages.shiboken6-generator} \
      --replace-fail @pyside6@ ${python3Packages.pyside6}

    substituteInPlace pyproject.toml \
      --replace-warn 'PySide6-Essentials' "" \
      --replace-warn 'shiboken6_generator' "" \
      --replace-quiet '"",' "" \
      --replace-quiet '""' ""
  '';

  build-system = with python3Packages; [
    cmake-build-extension
    shiboken6-generator
    setuptools
    setuptools-scm
  ];

  buildInputs = with qt6; [
    qtbase
    qtquick3d
  ];

  dependencies = with python3Packages; [
    pyside6
    shiboken6
  ];

  dontUseCmakeConfigure = true;
  dontWrapQtApps = true;
  dontCheckRuntimeDeps = true;

  pythonImportsCheck = [ "PySide6QtAds" ];

  meta = {
    description = "PySide6 bindings for Qt Advanced Docking System";
    homepage = "https://github.com/mborgerson/pyside6_qtads";
    license = lib.licenses.lgpl21Only;
  };
}
