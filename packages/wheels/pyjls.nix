{
  lib,
  fetchPypi,
  python3Packages,
}:

python3Packages.buildPythonPackage rec {
  pname = "pyjls";
  version = "0.16.0";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-Uj1pKqoCZ7PrBGZJ7l7jq2OsigsIXbNgOxDsDxl9/bs=";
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
