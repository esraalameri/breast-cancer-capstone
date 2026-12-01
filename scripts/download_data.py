from pathlib import Path
import subprocess
import hashlib

BASE_URL = "https://tcga.xenahubs.net/download/"

DATASETS = {
    "TCGA.BRCA.sampleMap_HiSeqV2.gz":
        BASE_URL + "TCGA.BRCA.sampleMap/HiSeqV2.gz",

    "TCGA.BRCA.sampleMap_BRCA_clinicalMatrix":
        BASE_URL + "TCGA.BRCA.sampleMap/BRCA_clinicalMatrix",
}

RAW_DIR = Path("data/raw")
RAW_DIR.mkdir(parents=True, exist_ok=True)

# Load expected checksums
checksums = {}

with open("metadata/checksums.sha256") as file:
    for line in file:
        checksum, filename = line.split()
        checksums[filename] = checksum


def calculate_checksum(path):
    with open(path, "rb") as file:
        return hashlib.file_digest(file, "sha256").hexdigest()


for filename, url in DATASETS.items():
    path = RAW_DIR / filename
    expected = checksums[str(path)]

    if path.exists():
        if calculate_checksum(path) == expected:
            print(f"Already downloaded and verified: {filename}")
            continue

        raise ValueError(f"Existing file has incorrect checksum: {filename}")

    print(f"Downloading: {filename}")

    temporary_path = path.with_suffix(path.suffix + ".part")
    subprocess.run(
    ["curl", "-fL", url, "-o", str(temporary_path)],
    check=True
)

    if calculate_checksum(temporary_path) != expected:
        temporary_path.unlink()
        raise ValueError(f"Checksum mismatch: {filename}")

    temporary_path.rename(path)
    print(f"Download verified: {filename}")

print("All datasets are ready.")