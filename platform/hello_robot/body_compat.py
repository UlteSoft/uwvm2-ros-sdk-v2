"""Load the single malformed exception clause shipped in the archived Body 0.7.25 wheel."""
import hashlib
import importlib.machinery
import sys
from pathlib import Path

MODULE = "stretch_body.robot_collision"
SOURCE = "72edbec8ee3c33d9f61490d235856b2798cc00b596f2ee40ef3714d9ee04635c"
ORIGINAL = b"except AttributeError, ModuleNotFoundError as e:"
CORRECTED = b"except (AttributeError, ModuleNotFoundError) as e:"

class BodyCollisionSource(importlib.machinery.SourceFileLoader):
    def get_code(self, fullname):
        raw = self.get_data(self.path)
        if fullname != MODULE or hashlib.sha256(raw).hexdigest() != SOURCE or raw.count(ORIGINAL) != 1:
            raise ImportError("unexpected archived Body collision source")
        return self.source_to_code(raw.replace(ORIGINAL,CORRECTED),self.path)

class BodyCollisionFinder:
    @classmethod
    def find_spec(cls, fullname, path, target=None):
        if fullname != MODULE:
            return None
        spec=importlib.machinery.PathFinder.find_spec(fullname,path)
        if spec is None or not spec.origin or hashlib.sha256(Path(spec.origin).read_bytes()).hexdigest()!=SOURCE:
            return None
        spec.loader=BodyCollisionSource(fullname,spec.origin)
        return spec

def prepare(version):
    if version=="body@0.7.25" and BodyCollisionFinder not in sys.meta_path:
        sys.meta_path.insert(0,BodyCollisionFinder)
