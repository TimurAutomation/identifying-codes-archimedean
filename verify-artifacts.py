"""Check the exact released certificate archive and its dependency manifest."""
from pathlib import Path, PurePosixPath
import argparse, hashlib, json, posixpath, zipfile

def digest(stream):
    h = hashlib.sha256()
    for block in iter(lambda: stream.read(1024 * 1024), b""):
        h.update(block)
    return h.hexdigest()

def verify(path):
    identity = json.loads(Path(__file__).with_name("PROOF-ASSET.json").read_text(encoding="utf-8"))
    assert path.stat().st_size == identity["bytes"], "archive size mismatch"
    with path.open("rb") as f:
        assert digest(f) == identity["sha256"], "archive SHA-256 mismatch"
    with zipfile.ZipFile(path) as z:
        assert len(z.namelist()) == identity["members"], "archive member count mismatch"
        names = z.namelist()
        assert len(names) == len(set(names)), "duplicate ZIP members"
        for name in names:
            p = PurePosixPath(name)
            assert not p.is_absolute() and ".." not in p.parts and "\\" not in name
        manifest = json.loads(z.read("artifact-manifest.json"))
        for name, expected in manifest.items():
            with z.open(name) as f:
                assert digest(f) == expected, name
        m = json.loads(z.read("finite-certificates/manifest.json"))
        used = set()
        for recipe in m["recipes"]:
            used.update(recipe["inputs"].values())
            used.update(x["object"] for x in recipe.get("expected", []) if "object" in x)
        assert used <= set(m["objects"]), "missing recipe objects"
        for key in used:
            obj = m["objects"][key]
            if "path" in obj:
                name = posixpath.normpath("finite-certificates/" + obj["path"])
                assert name in manifest and manifest[name] == obj["sha256"] == key, name
            else:
                assert "external" in obj or any(k in obj for k in ("archive", "reference", "source")), obj
        return {"members": len(names), "checked_hashes": len(manifest), "recipes": len(m["recipes"]), "objects": len(used)}

if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("archive", type=Path)
    print(json.dumps(verify(p.parse_args().archive), indent=2))
