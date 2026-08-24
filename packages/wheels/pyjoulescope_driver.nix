{
  lib,
  fetchFromGitHub,
  fetchPypi,
  python3Packages,
  systemd,
}:

let
  firmwareSource = fetchPypi {
    pname = "pyjoulescope_driver";
    version = "2.4.0";
    hash = "sha256-giWOpUDUQPRCNmgNyKfI31+ASnPs0r9RQbb4js2NH9E=";
  };
in
python3Packages.buildPythonPackage rec {
  pname = "pyjoulescope_driver";
  version = "2.4.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jetperch";
    repo = "joulescope_driver";
    tag = "v${version}";
    hash = "sha256-GPyHq4NH9K5zw7dbVscck2IY3Y+jZPL8UsAgU7gsOR8=";
  };

  postPatch = ''
    for maturity in alpha beta stable; do
      tar -xzf ${firmwareSource} \
        --strip-components=1 \
        --wildcards "*/pyjoulescope_driver/img_$maturity.img"
    done
  '';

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
