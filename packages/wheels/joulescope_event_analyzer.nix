{
  lib,
  fetchPypi,
  pyjls,
  python3Packages,
}:

python3Packages.buildPythonPackage rec {
  pname = "joulescope_event_analyzer";
  version = "0.1.1";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-Qk3Vf1+Y18b5ecbZNyENu6FEPA4qeo3E/KjHfcZ+JxQ=";
  };

  build-system = [ python3Packages.setuptools ];

  dependencies = [
    python3Packages.numpy
    pyjls
  ];

  pythonImportsCheck = [ "joulescope_event_analyzer" ];

  meta = {
    description = "Analyze current events in Joulescope captures";
    homepage = "https://github.com/jetperch/joulescope_event_analyzer";
    license = lib.licenses.asl20;
    mainProgram = "joulescope_event_analyzer";
  };
}
