{
  stdenvNoCC,

  bash,
  gawk,
  yq,
}:
stdenvNoCC.mkDerivation {
  name = "gamedownsights";
  buildInputs = [
    bash
    gawk
    yq
  ];

  src = ./.;

  unpackPhase = ''
    mkdir -p $out/bin
    cp $src/*.sh $out/
    cp -R $src/bin/* $out/bin/
    chmod +x $out/bin/*
  '';
}
