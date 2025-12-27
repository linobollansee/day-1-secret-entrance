# Verify the solution

position = 50
count = 0

# Test with example from problem description
with open('../data/example.txt') as f:
    for line in f:
        direction = line[0]
        distance = int(line[1:].strip())
        
        old_position = position
        if direction == 'L':
            position = (position - distance) % 100
        else:
            position = (position + distance) % 100
        
        print(f"Position {old_position} -> {direction}{distance} -> {position}", end="")
        if position == 0:
            count += 1
            print(" ✓ ZERO", end="")
        print()

print(f"\nExample result: {count} (expected: 3)")

# Now test actual input
position = 50
count = 0
step = 0

print("\n" + "="*60)
print("Testing actual input (first 10 steps):")
print("="*60)

with open('../data/input.txt') as f:
    for line in f:
        direction = line[0]
        distance = int(line[1:].strip())
        
        old_position = position
        if direction == 'L':
            position = (position - distance) % 100
        else:
            position = (position + distance) % 100
        
        if position == 0:
            count += 1
        
        step += 1
        if step <= 10:
            print(f"Step {step}: Position {old_position} -> {direction}{distance} -> {position}", end="")
            if position == 0:
                print(" ✓ ZERO", end="")
            print()

# Continue counting rest
position_final = position
count_final = count

with open('../data/input.txt') as f:
    lines = f.readlines()
    total_steps = len(lines)

print(f"\nTotal steps in input: {total_steps}")
print(f"Final position: {position_final}")
print(f"Total times at zero: {count_final}")
