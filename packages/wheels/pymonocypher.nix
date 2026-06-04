{
  lib,
  fetchPypi,
  python3Packages,
}:

python3Packages.buildPythonPackage rec {
  pname = "pymonocypher";
  version = "3.1.3.6";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-trWLITvAlHaV4WM4nn7LJ6HUuneC7I9M6Xb3GtH879E=";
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
