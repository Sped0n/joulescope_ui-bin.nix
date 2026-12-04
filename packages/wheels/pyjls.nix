{
  lib,
  fetchFromGitHub,
  python3Packages,
}:

python3Packages.buildPythonPackage rec {
  pname = "pyjls";
  version = "0.19.3";
  pyproject = true;

  # The PyPI sdist ships generated C instead of the Cython source.
  src = fetchFromGitHub {
    owner = "jetperch";
    repo = "jls";
    tag = "v${version}";
    hash = "sha256-8X0KAZXMfX7v8ULDtW9JIlhU2J45xsPoT5MZwZJ+ZzI=";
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
