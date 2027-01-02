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
    rev = "14600ba049eed62b236f7476ffca14010e1ef9db";
    hash = "sha256-1fBjDQnOwpOvYsAbWvY3r2kcB6L6koTaGr2CSCl2lKQ=";
  };
}
