{
  rustPlatform,
  pkg-config,
  dbus,
  fetchFromGitHub,
}:
rustPlatform.buildRustPackage {
  pname = "notify-call";
  version = "0.1.1";
  nativeBuildInputs = [pkg-config];
  buildInputs = [dbus];

  src = fetchFromGitHub {
    owner = "crabvk";
    repo = "notify-call";
    rev = "4c3974bded3e709d0a09cb7e17c099604c8d7cdc";
    hash = "sha256-6oUFA++M6O0snqMa7r/T3oAMG/uW39bv2hXDRvV1NrY=";
  };
  cargoHash = "sha256-bebWiK77YHJhRfe0tikdPrc6hAbrzzUXYWFMLN3P5j4=";
  doCheck = false;
  meta.mainProgram = "notify-call";
}
