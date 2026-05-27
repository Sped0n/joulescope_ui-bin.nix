{
  lib,
  fetchPypi,
  python3Packages,
  systemd,
}:

python3Packages.buildPythonPackage rec {
  pname = "pyjoulescope_driver";
  version = "1.11.0";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-uy7KpJPeK2iOn0YBGIT5ROp5zmuLTlOj13J3GeskOPg=";
  };

  build-system = with python3Packages; [
    cython
    setuptools
    wheel
  ];

  buildInputs = [ systemd ];

  dependencies = with python3Packages; [
    numpy
    psutil
    requests
  ];

  pythonImportsCheck = [ "pyjoulescope_driver" ];

  meta = {
    description = "Joulescope driver Python package";
    homepage = "https://github.com/jetperch/joulescope_driver";
    license = lib.licenses.asl20;
    mainProgram = "pyjoulescope_driver";
  };
}
