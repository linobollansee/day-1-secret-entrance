const fs = require("fs");

let position = 50;
let count = 0;

const lines = fs.readFileSync("../data/input.txt", "utf8").trim().split("\n");

for (const line of lines) {
  const direction = line[0];
  const distance = parseInt(line.slice(1));

  if (direction === "L") {
    position = (position - distance + 100) % 100;
  } else {
    position = (position + distance) % 100;
  }

  if (position === 0) {
    count++;
  }
}

console.log(count);
