transitions = {
    "baseline": 120,
    "clock_gated": 72
}

print("Switching Activity Analysis")
print("----------------------------")

for key, value in transitions.items():
    print(f"{key}: {value} transitions")

reduction = ((120 - 72) / 120) * 100

print()
print(f"Power reduction estimate: {reduction:.2f}%")