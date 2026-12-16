{
  fetchFromGitHub,
  melpaBuild,
}:

melpaBuild {
  pname = "blame-reveal";
  version = "1777978026";

  src = fetchFromGitHub {
    owner = "LuciusChen";
    repo = "blame-reveal";
    rev = "2c46e6ac7cb72065fc4af0e38c86b086b0eb4029";
    hash = "sha256-arpwWbTREa28YTr+63ppT0s5gHjrERiY9h93M76rgzg=";
  };
}
