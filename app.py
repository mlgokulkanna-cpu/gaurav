import os
file_path = "/data/counter.txt"

if not os.path.exists(file_path):
    with open(file_path, "w") as f:
        f.write("0")


with open(file_path, "r") as f:
    count = int(f.read())

count += 1

with open(file_path, "w") as f:
    f.write(str(count))

print(f"Counter value: {count}")