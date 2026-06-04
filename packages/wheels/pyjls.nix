{
  lib,
  fetchPypi,
  python3Packages,
}:

python3Packages.buildPythonPackage rec {
  pname = "pyjls";
  version = "0.17.0";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-bRvGCLaomI09+en8wY28DKWssF4dIbt/D/e702brq+U=";
  };

  build-system = with python3Packages; [
    cython
    setuptools
    wheel
  ];

  dependencies = with python3Packages; [
    numpy
  ];

  pythonImportsCheck = [ "pyjls" ];

  meta = {
    description = "Joulescope file format Python package";
    homepage = "https://github.com/jetperch/jls";
    license = lib.licenses.asl20;
    mainProgram = "pyjls";
  };
}
