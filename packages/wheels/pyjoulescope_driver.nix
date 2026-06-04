{
  lib,
  fetchPypi,
  python3Packages,
  systemd,
}:

python3Packages.buildPythonPackage rec {
  pname = "pyjoulescope_driver";
  version = "2.2.2";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-Seqnv/Wb0+mvKUEDrrHp8vq6313TciIPoWqgd0H5120=";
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
