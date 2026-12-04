{
  lib,
  fetchFromGitHub,
  fetchPypi,
  python3Packages,
  systemd,
}:

python3Packages.buildPythonPackage rec {
  pname = "pyjoulescope_driver";
  version = "2.5.9";
  pyproject = true;

  firmwareSource = fetchPypi {
    inherit pname version;
    hash = "sha256-I3HUeHKq1u/DYEhlGie3aATj7IEoG24kzjkZhrqB5wc=";
  };

  src = fetchFromGitHub {
    owner = "jetperch";
    repo = "joulescope_driver";
    tag = "v${version}";
    hash = "sha256-JdjbYYztkdvJI7Sa8u4baJuL80hOM56r9/k1thGxB0o=";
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
