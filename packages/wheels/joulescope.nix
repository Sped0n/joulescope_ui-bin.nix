{
  lib,
  fetchFromGitHub,
  pyjls,
  pyjoulescope_driver,
  pymonocypher,
  python3Packages,
}:

python3Packages.buildPythonPackage rec {
  pname = "joulescope";
  version = "1.7.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jetperch";
    repo = "pyjoulescope";
    tag = "v${version}";
    hash = "sha256-MPEYouQmD/5TX4NeFCOce6ePUR8evWmmqKJvDZkBXFU=";
  };

  build-system = with python3Packages; [
    cython
    setuptools
    wheel
  ];

  dependencies = with python3Packages; [
    numpy
    psutil
    pyjls
    pyjoulescope_driver
    pymonocypher
    python-dateutil
  ];

  pythonImportsCheck = [ "joulescope" ];

  meta = {
    description = "Joulescope Python package";
    homepage = "https://github.com/jetperch/pyjoulescope";
    license = lib.licenses.asl20;
    mainProgram = "joulescope";
  };
}
