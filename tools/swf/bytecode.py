"""The original ActionScript 1/2 byte code of a build's movies. FFDec finds and names the scripts; the bytes are the
movies' own."""
import os
import subprocess
from pathlib import Path

from fetch_originals import build, fetch
from model import ROOT, movies


def originals(ident):
    """(movie, script) -> (Flash version, bytes)."""
    work = ROOT / "build" / "swf" / ident
    work.mkdir(parents=True, exist_ok=True)
    (work / "movies").write_text("".join(m + "\n" for m in movies(ident, ("AVM1",))))
    subprocess.run(["java", "-Djava.awt.headless=true", "-Xmx5g", "-cp",
                    str(Path(os.environ["FFDEC"]).parent / "lib/ffdec_lib.jar"), str(ROOT / "tools/swf/Extract.java"),
                    str(fetch(build(ident))), str(work / "movies"), str(work / "original.tsv")], check=True)
    out = {}
    with open(work / "original.tsv") as f:
        for line in f:
            movie, script, version, code = line.rstrip("\n").split("\t")
            if (movie, script) in out:
                raise SystemExit(f"two scripts called {movie}/{script}")
            out[movie, script] = int(version), bytes.fromhex(code)
    return out
