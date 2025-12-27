position = 50
count = 0

File.readlines('../data/input.txt').each do |line|
    direction = line[0]
    distance = line[1..].to_i
    
    if direction == 'L'
        position = (position - distance) % 100
    else
        position = (position + distance) % 100
    end
    
    count += 1 if position == 0
end

puts count
