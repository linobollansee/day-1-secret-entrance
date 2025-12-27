position = 50
count = 0

with open('../data/input.txt') as f:
    for line in f:
        direction = line[0]
        distance = int(line[1:].strip())
        
        if direction == 'L':
            position = (position - distance) % 100
        else:
            position = (position + distance) % 100
        
        if position == 0:
            count += 1

print(count)
