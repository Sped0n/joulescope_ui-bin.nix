{
  lib,
  fetchPypi,
  pyjls,
  pyjoulescope_driver,
  pymonocypher,
  python3Packages,
}:

python3Packages.buildPythonPackage rec {
  pname = "joulescope";
  version = "1.4.0";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-d2BCEKmIy9g3Zb+b+wTmLTMu56y7vyBFlfMTnbpoycs=";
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
