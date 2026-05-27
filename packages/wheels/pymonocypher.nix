{
  lib,
  fetchPypi,
  python3Packages,
}:

python3Packages.buildPythonPackage rec {
  pname = "pymonocypher";
  version = "3.1.3.5";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-cuWF2Nh4cKDoKPZRSuQ697e+G9hehYD5nKOSPUPFIOs=";
  };

  build-system = with python3Packages; [
    cython
    setuptools
    wheel
  ];

  pythonImportsCheck = [ "monocypher" ];

  meta = {
    description = "Python bindings to the Monocypher library";
    homepage = "https://github.com/jetperch/pymonocypher";
    license = lib.licenses.bsd2;
  };
}
