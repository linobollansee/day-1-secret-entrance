<?php
$position = 50;
$count = 0;

$lines = file('../data/input.txt', FILE_IGNORE_NEW_LINES);

foreach ($lines as $line) {
    $direction = $line[0];
    $distance = (int)substr($line, 1);
    
    if ($direction == 'L') {
        $position = ($position - $distance + 100) % 100;
    } else {
        $position = ($position + $distance) % 100;
    }
    
    if ($position == 0) {
        $count++;
    }
}

echo $count . "\n";
?>
