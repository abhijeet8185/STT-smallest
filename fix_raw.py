import subprocess
print("Removing empty raw draft file to force re-generation...")
subprocess.run(["rm", "-f", "outputs_smallest/001aMatuga_smallest_raw_draft.txt"])
print("Removed.")
