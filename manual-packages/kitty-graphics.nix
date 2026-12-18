{
  fetchFromGitHub,
  melpaBuild,
}:

melpaBuild {
  pname = "kitty-graphics";
  version = "1779376154";

  src = fetchFromGitHub {
    owner = "cashmeredev";
    repo = "kitty-graphics.el";
    rev = "e9f3590da727ae17fa603a53c019b04bd31e46a1";
    hash = "sha256-PKQ5l5OP9ceA2pu5ARHB/tN2HwJ7LUBd8gGHkKgmx1I=";
  };
}
