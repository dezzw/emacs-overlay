{ callPackage }:
{
  ebox = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      ecss,
    }:
    elpaBuild {
      pname = "ebox";
      ename = "ebox";
      version = "3.1.19";
      src = fetchurl {
        url = "https://etaf.top/packages/ebox-3.1.19.tar";
        hash = "sha256-JH5uvVl7madgnPHX1Sw9ZKHsrpmGPzl7Dnj80z0Zcro=";
      };
      packageRequires = [
        ecss
      ];
      meta = {
        description = "Pixel-perfect box model renderer";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  ecss = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
    }:
    elpaBuild {
      pname = "ecss";
      ename = "ecss";
      version = "0.1.5";
      src = fetchurl {
        url = "https://etaf.top/packages/ecss-0.1.5.tar";
        hash = "sha256-yd4VFdVz5UmCNjzMQUTVI/CDFAqF/VEvz48g4sgdqjM=";
      };
      packageRequires = [ ];
      meta = {
        description = "Pure extensible CSS cascade engine";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  ekp = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
    }:
    elpaBuild {
      pname = "ekp";
      ename = "ekp";
      version = "1.0.11";
      src = fetchurl {
        url = "https://etaf.top/packages/ekp-1.0.11.tar";
        hash = "sha256-2Drpwu30nSCxvOWh5MGByGEyFMavQ3n/b2Dss+pUk+A=";
      };
      packageRequires = [ ];
      meta = {
        description = "Knuth-Plass line breaking with CJK support";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      ebox,
      ecss,
    }:
    elpaBuild {
      pname = "etaf";
      ename = "etaf";
      version = "0.3.24";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-0.3.24.tar";
        hash = "sha256-Mr36n36vyLg9kE6344mzkiTJbWX+fmxIqXlSZf7ZQik=";
      };
      packageRequires = [
        ebox
        ecss
      ];
      meta = {
        description = "Text application framework facade";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-bili = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-db,
      etaf-media,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-bili";
      ename = "etaf-bili";
      version = "0.2.5";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-bili-0.2.5.tar";
        hash = "sha256-jrC3Uq6usSjl4X8TgrInd3LQZs0qKx3SjmBA/9fqCH4=";
      };
      packageRequires = [
        etaf
        etaf-db
        etaf-media
        etaf-ui
      ];
      meta = {
        description = "Bilibili video client built with ETAF";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-db = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
    }:
    elpaBuild {
      pname = "etaf-db";
      ename = "etaf-db";
      version = "0.1.6";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-db-0.1.6.tar";
        hash = "sha256-7IYTsetoD+lvBJDCiHIDaxPreDrSu5/9rtaMXRNK50U=";
      };
      packageRequires = [
        etaf
      ];
      meta = {
        description = "Database backends for ETAF";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-desktop = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-desktop";
      ename = "etaf-desktop";
      version = "0.1.14";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-desktop-0.1.14.tar";
        hash = "sha256-0QU2hXTFlbE5hIwttxy+BKSRJgDDu9i5EL3eZMm8Xmw=";
      };
      packageRequires = [
        etaf
        etaf-ui
      ];
      meta = {
        description = "Desktop application for ETAF";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-doc = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-doc";
      ename = "etaf-doc";
      version = "0.1.2";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-doc-0.1.2.tar";
        hash = "sha256-mY+paI6gvTgT4MmpXjD3cs3HBFBhVPAw3xemobqXRCU=";
      };
      packageRequires = [
        etaf
        etaf-ui
      ];
      meta = {
        description = "Document parsing, typesetting, caching and editorial widgets for ETAF";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-export = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-ext,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-export";
      ename = "etaf-export";
      version = "0.2.5";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-export-0.2.5.tar";
        hash = "sha256-KRegespVrDuAbJVjf/sRgoTrBUK27JljeAYg58OkYM4=";
      };
      packageRequires = [
        etaf
        etaf-ext
        etaf-ui
      ];
      meta = {
        description = "Zero-browser vector PDF & SVG export extension for ETAF";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-ext = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-posframe,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-ext";
      ename = "etaf-ext";
      version = "0.1.5";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-ext-0.1.5.tar";
        hash = "sha256-ddYc7qjct8QXgqkPkb74jSeCwl58i3ljYr+WvxRfmfM=";
      };
      packageRequires = [
        etaf
        etaf-posframe
        etaf-ui
      ];
      meta = {
        description = "Universal extension engine for mounted ETAF Views";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-gamekit = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-gamekit";
      ename = "etaf-gamekit";
      version = "0.2.7";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-gamekit-0.2.7.tar";
        hash = "sha256-3XgNWc22AtVffeUd687rgM9mDz4M3WwviOGfM3GuBOE=";
      };
      packageRequires = [
        etaf
        etaf-ui
      ];
      meta = {
        description = "Framework for games with native ETAF presentation";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-highlight = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-ext,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-highlight";
      ename = "etaf-highlight";
      version = "0.1.4";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-highlight-0.1.4.tar";
        hash = "sha256-ReJ1YIZBPIx+xuiePpXa5RrEo7LvX4a4kjUFw97wD7s=";
      };
      packageRequires = [
        etaf
        etaf-ext
        etaf-ui
      ];
      meta = {
        description = "Universal highlighter & notes extension for ETAF";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-hints = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-ext,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-hints";
      ename = "etaf-hints";
      version = "0.1.5";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-hints-0.1.5.tar";
        hash = "sha256-TH4d7ARH4uNHWhqprMiVsMvoTxBHMErTj8nieSs6FmM=";
      };
      packageRequires = [
        etaf
        etaf-ext
        etaf-ui
      ];
      meta = {
        description = "Vimium-style quick jump hints extension for ETAF";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-install = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
    }:
    elpaBuild {
      pname = "etaf-install";
      ename = "etaf-install";
      version = "0.2.41";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-install-0.2.41.tar";
        hash = "sha256-z5eF8EihR9tyNx4XhpSvoJnMOAcjV5KmZBLaA+s7F4Q=";
      };
      packageRequires = [ ];
      meta = {
        description = "Install ETAF with the Emacs package manager";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-manual = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-doc,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-manual";
      ename = "etaf-manual";
      version = "0.1.36";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-manual-0.1.36.tar";
        hash = "sha256-Rcc0Q1HySCmiCeAd+Anf2vXEW7YedfCQfDTaGhuo3v8=";
      };
      packageRequires = [
        etaf
        etaf-doc
        etaf-ui
      ];
      meta = {
        description = "The ETAF Reference Manual";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-md = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-doc,
      etaf-media,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-md";
      ename = "etaf-md";
      version = "0.3.21";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-md-0.3.21.tar";
        hash = "sha256-unkDtVlHTiAN7XoesMtkXieKx3B+GXVJnoZKX7SMTY4=";
      };
      packageRequires = [
        etaf
        etaf-doc
        etaf-media
        etaf-ui
      ];
      meta = {
        description = "Modern Markdown preview in ETAF";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-media = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      ebox,
      etaf,
    }:
    elpaBuild {
      pname = "etaf-media";
      ename = "etaf-media";
      version = "0.1.6";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-media-0.1.6.tar";
        hash = "sha256-NZiwD9MOOrHIHSxeI/jNb2ksoabJFmJgH4hvo9GTg6s=";
      };
      packageRequires = [
        ebox
        etaf
      ];
      meta = {
        description = "Native video playback and media engine for ETAF";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-ncm = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      ebox,
      etaf,
      etaf-db,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-ncm";
      ename = "etaf-ncm";
      version = "0.2.13";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-ncm-0.2.13.tar";
        hash = "sha256-/RE0g98vwhotc17V120u37D1EgxCcbvuc8zQ6VOvj8I=";
      };
      packageRequires = [
        ebox
        etaf
        etaf-db
        etaf-ui
      ];
      meta = {
        description = "NetEase Cloud Music player for ETAF";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-org = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-doc,
      etaf-media,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-org";
      ename = "etaf-org";
      version = "0.4.15";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-org-0.4.15.tar";
        hash = "sha256-rRV62VR59p8A+jwzHps8aZbFslqospeU4vP+tg975z0=";
      };
      packageRequires = [
        etaf
        etaf-doc
        etaf-media
        etaf-ui
      ];
      meta = {
        description = "Living Org document renderer & extension platform in ETAF";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-pomodoro = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-pomodoro";
      ename = "etaf-pomodoro";
      version = "0.2.6";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-pomodoro-0.2.6.tar";
        hash = "sha256-yIm28NH9Fpd3aywQDZAcvan15EWKn9fJe0tjNmiGjIQ=";
      };
      packageRequires = [
        etaf
        etaf-ui
      ];
      meta = {
        description = "Focus timer as an ETAF application";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-posframe = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-ui,
      posframe,
    }:
    elpaBuild {
      pname = "etaf-posframe";
      ename = "etaf-posframe";
      version = "0.3.7";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-posframe-0.3.7.tar";
        hash = "sha256-0SLDkYTFFHfaXC9bzr9AqSCEkikjuQfncMtWV3uKO7U=";
      };
      packageRequires = [
        etaf
        etaf-ui
        posframe
      ];
      meta = {
        description = "Floating ETAF panels in child frames";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-tanks = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-gamekit,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-tanks";
      ename = "etaf-tanks";
      version = "0.2.17";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-tanks-0.2.17.tar";
        hash = "sha256-wEjMUNg9Gbq+H8zakONB4BioIuLmlXxBDKiMq5vYXTA=";
      };
      packageRequires = [
        etaf
        etaf-gamekit
        etaf-ui
      ];
      meta = {
        description = "A Battle City-style tank game for Emacs";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-telega = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-media,
      etaf-ui,
      telega,
    }:
    elpaBuild {
      pname = "etaf-telega";
      ename = "etaf-telega";
      version = "0.1.15";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-telega-0.1.15.tar";
        hash = "sha256-h6k0QEMrEUHReTATK29eBaCmUqB04EGUlappgWivJnA=";
      };
      packageRequires = [
        etaf
        etaf-media
        etaf-ui
        telega
      ];
      meta = {
        description = "Telegram client with an ETAF interface on Telega's TDLib backend";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-translate = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-ext,
      etaf-posframe,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-translate";
      ename = "etaf-translate";
      version = "0.3.4";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-translate-0.3.4.tar";
        hash = "sha256-pu4yWzjFN7C0y85qMLmpll26kpkqmdtiBQMAuD8Ye1A=";
      };
      packageRequires = [
        etaf
        etaf-ext
        etaf-posframe
        etaf-ui
      ];
      meta = {
        description = "Universal immersive page translation for ETAF";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-ui = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
    }:
    elpaBuild {
      pname = "etaf-ui";
      ename = "etaf-ui";
      version = "0.3.20";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-ui-0.3.20.tar";
        hash = "sha256-chYZIo4hHDnN2+yJo23xcxxdDL8Y4EM6t7FWH29jYPQ=";
      };
      packageRequires = [
        etaf
      ];
      meta = {
        description = "Official ETAF component catalog";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-video-player = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-db,
      etaf-media,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-video-player";
      ename = "etaf-video-player";
      version = "0.3.1";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-video-player-0.3.1.tar";
        hash = "sha256-Q3NoA4UMp9fdXQZ5T0OOAWg8YsNSEedpLpFT0K7tjK8=";
      };
      packageRequires = [
        etaf
        etaf-db
        etaf-media
        etaf-ui
      ];
      meta = {
        description = "Play video with sound in an ETAF buffer";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-weread = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-db,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-weread";
      ename = "etaf-weread";
      version = "0.2.14";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-weread-0.2.14.tar";
        hash = "sha256-MLOZmWzWwQzhYrkdFkmG4kCOSK6g9573e7p9K0f/wj4=";
      };
      packageRequires = [
        etaf
        etaf-db
        etaf-ui
      ];
      meta = {
        description = "WeChat Reading client for ETAF";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-xiangqi = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-gamekit,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-xiangqi";
      ename = "etaf-xiangqi";
      version = "0.1.14";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-xiangqi-0.1.14.tar";
        hash = "sha256-NKwB1lTGQrC/6du5egFsbeqmBKReSHIhAPYLtTMwNaE=";
      };
      packageRequires = [
        etaf
        etaf-gamekit
        etaf-ui
      ];
      meta = {
        description = "Chinese chess (Xiangqi), a standalone GameKit application";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  etaf-youtube = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-db,
      etaf-media,
      etaf-ui,
    }:
    elpaBuild {
      pname = "etaf-youtube";
      ename = "etaf-youtube";
      version = "0.2.5";
      src = fetchurl {
        url = "https://etaf.top/packages/etaf-youtube-0.2.5.tar";
        hash = "sha256-GfY8bvCG+hsnRP3YPq3F7gPZq3JAFAVqkb3oOLDfX1Q=";
      };
      packageRequires = [
        etaf
        etaf-db
        etaf-media
        etaf-ui
      ];
      meta = {
        description = "Native YouTube client for ETAF";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  exc = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
    }:
    elpaBuild {
      pname = "exc";
      ename = "exc";
      version = "0.5.1";
      src = fetchurl {
        url = "https://etaf.top/packages/exc-0.5.1.tar";
        hash = "sha256-Rcwyec9XYoHKj4n+OIrPm+85vmhWx3WHMW3ynSVwJ+o=";
      };
      packageRequires = [
        etaf
      ];
      meta = {
        description = "A spreadsheet inside Emacs";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
  maillist = callPackage (
    {
      elpaBuild,
      fetchurl,
      lib,
      etaf,
      etaf-db,
      etaf-ui,
    }:
    elpaBuild {
      pname = "maillist";
      ename = "maillist";
      version = "0.4.8";
      src = fetchurl {
        url = "https://etaf.top/packages/maillist-0.4.8.tar";
        hash = "sha256-nz8CePyIvhTSJOSFx6FCsbbOAzNz2DWDe3xlR3EhWH8=";
      };
      packageRequires = [
        etaf
        etaf-db
        etaf-ui
      ];
      meta = {
        description = "Mailing-list archive client";
        homepage = "https://etaf.top";
        license = lib.licenses.gpl3Plus;
      };
    }
  ) { };
}
