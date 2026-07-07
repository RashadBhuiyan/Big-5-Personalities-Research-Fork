import os
import zipfile

# Path to the directory containing the .zip files
parent_dir = os.path.abspath(os.path.join(os.path.dirname(__file__), os.pardir))
target_folder = os.path.join(parent_dir, "data", "pandora")

# Loop through all files in the directory
for filename in os.listdir(target_folder):
    if filename.lower().endswith(".zip"):
        zip_path = os.path.join(target_folder, filename)

        print(f"Extracting {filename}...")

        with zipfile.ZipFile(zip_path, "r") as zip_ref:
            # Extract into the same directory
            zip_ref.extractall(target_folder)

print("Done!")