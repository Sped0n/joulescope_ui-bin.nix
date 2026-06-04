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
  version = "1.5.0";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-acdjuvuh0cu2xRnJmyZ6HlF3hJKFMP/Xl/FD9ULJrMc=";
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
