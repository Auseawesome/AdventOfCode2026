const { getAsset, getAssetKeys } = require('node:sea');

const data = getAsset('data.txt', 'utf8')
var acc = 2026;

data.split("\n").forEach(line => {
    if (line == "") return;

    const words = line.split(" ");

    // Has an if condition
    if (words.length > 5) {
        var num = parseInt(words[8]);

        if (words[7] == '>') {
            if (acc <= num) {
                return;
            }
        } else {
            if (acc >= num) {
                return;
            }
        }
    }

    if (words[3] == "+") {
        acc += parseInt(words[4]);
    } else {
        acc = parseInt(words[2]) - acc;
    }
});

console.log(acc);