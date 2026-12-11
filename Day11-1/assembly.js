const { getAsset, getAssetKeys } = require('node:sea');

const data = getAsset('data.txt', 'utf8')
var acc = 2026;

console.log(data)