#!/usr/bin/env node
// Generate the first DARKBLOOD OTBM test map using the MIT-licensed OTBM2JSON writer.
const fs = require("fs");
const path = require("path");
const otbm = require(path.resolve(process.argv[2]));
const outDir = process.argv[3];
if (!otbm || !outDir) throw new Error("Usage: node generate-map.js <otbm2json.js> <output-world-dir>");
fs.mkdirSync(outDir, { recursive: true });

const H = otbm.HEADERS;
const BASE_X = 32000;
const BASE_Y = 32000;
const Z = 7;
const tiles = [];

function addTile(x, y, ground, options = {}) {
  const tile = {
    type: H.OTBM_TILE,
    x, y,
    tileid: ground,
    items: [],
  };
  if (options.protection) tile.zones = { protection: true };
  for (const item of (options.items || [])) {
    tile.items.push({ type: H.OTBM_ITEM, id: item.id, ...(item.depotId ? { depotId: item.depotId } : {}) });
  }
  tiles.push(tile);
}

function getTile(x, y) {
  return tiles.find(t => t.x === x && t.y === y);
}
function putItem(x, y, id, extra = {}) {
  const tile = getTile(x, y);
  if (!tile) throw new Error(`Missing tile at ${x},${y}`);
  tile.items.push({ type: H.OTBM_ITEM, id, ...extra });
}
function buildBuilding(x1, y1, x2, y2, floorId, wallId, doorSide, doorAt) {
  for (let y = y1; y <= y2; y++) {
    for (let x = x1; x <= x2; x++) {
      const boundary = x === x1 || x === x2 || y === y1 || y === y2;
      const tile = getTile(x, y);
      tile.tileid = floorId;
      tile.zones = { protection: true };
      if (boundary) {
        const isDoorGap =
          (doorSide === "south" && y === y2 && x === doorAt) ||
          (doorSide === "east" && x === x2 && y === doorAt);
        if (!isDoorGap) putItem(x, y, wallId);
      }
    }
  }
}

// Grass foundation: town on the west, forest and hunting grounds to the east.
for (let y = 0; y < 48; y++) {
  for (let x = 0; x < 64; x++) {
    const safe = x < 32 && y < 36;
    addTile(x, y, 4526, { protection: safe });
  }
}

// Main road and town square.
for (let y = 22; y <= 26; y++) {
  for (let x = 0; x < 64; x++) {
    const t = getTile(x, y);
    t.tileid = x < 32 ? 19744 : 103;
  }
}
for (let y = 17; y <= 29; y++) {
  for (let x = 10; x <= 22; x++) getTile(x, y).tileid = 19744;
}

// Temple, depot and future merchant hall.
buildBuilding(7, 7, 15, 15, 413, 371, "east", 11);
buildBuilding(17, 7, 24, 14, 405, 5261, "south", 20);
buildBuilding(26, 7, 31, 14, 405, 5261, "south", 28);
buildBuilding(26, 16, 31, 22, 413, 371, "south", 28);

// Town facilities: a fenced practice yard and a paved market forecourt.
function buildTrainingYard() {
  const x1 = 2, y1 = 16, x2 = 8, y2 = 20;
  for (let y = y1; y <= y2; y++) {
    for (let x = x1; x <= x2; x++) {
      const tile = getTile(x, y);
      tile.tileid = 405;
      tile.items = [];
      const boundary = x === x1 || x === x2 || y === y1 || y === y2;
      const gate = y === y2 && x === 5;
      if (boundary && !gate) putItem(x, y, 371);
    }
  }
  // Clear stone approach from the gate to the main road.
  for (let y = 20; y <= 22; y++) {
    const tile = getTile(5, y);
    tile.tileid = 19744;
    tile.items = [];
  }
  putItem(3, 17, 2044);
  putItem(7, 17, 2044);
}
buildTrainingYard();
for (let y = 16; y <= 20; y++) {
  for (let x = 17; x <= 24; x++) {
    const tile = getTile(x, y);
    tile.tileid = 19744;
    tile.items = [];
  }
}

// Depot chest and lamps. These IDs are present in the TFS 1.6 item catalog.
putItem(20, 10, 2594, { depotId: 1 });
putItem(9, 10, 2044);
putItem(13, 10, 2044);
putItem(16, 22, 2044);
putItem(22, 22, 2044);

// A small stone crossing into the forest.
for (let x = 32; x <= 36; x++) {
  for (let y = 22; y <= 26; y++) getTile(x, y).tileid = 19744;
}

// Dark forest: tree clusters deliberately leave a clear path and spawn pockets.
const treePositions = [
  [39,8],[42,10],[46,7],[51,9],[57,7],[61,12],
  [39,16],[44,17],[49,14],[54,18],[60,17],
  [39,32],[43,36],[48,34],[53,38],[58,33],[62,37],
  [36,41],[42,44],[48,42],[55,44],[61,43],
  [34,6],[36,12],[46,40],[52,5],[59,27],[37,29]
];
for (const [x,y] of treePositions) putItem(x, y, 2701);

// Cripta Carmesim: three connected chambers carved into the eastern forest.
function buildDungeonRoom(x1, y1, x2, y2, door) {
  for (let y = y1; y <= y2; y++) {
    for (let x = x1; x <= x2; x++) {
      const tile = getTile(x, y);
      tile.tileid = 413;
      tile.items = []; // clear any forest decoration inside the dungeon
      const boundary = x === x1 || x === x2 || y === y1 || y === y2;
      if (!boundary) continue;
      const isDoor =
        (door.side === "west" && x === x1 && y === door.at) ||
        (door.side === "east" && x === x2 && y === door.at) ||
        (door.side === "north" && y === y1 && x === door.at) ||
        (door.side === "south" && y === y2 && x === door.at);
      if (!isDoor) putItem(x, y, 371);
    }
  }
}
function paveDungeonCorridor(x1, y1, x2, y2) {
  const minX = Math.min(x1, x2), maxX = Math.max(x1, x2);
  const minY = Math.min(y1, y2), maxY = Math.max(y1, y2);
  for (let y = minY; y <= maxY; y++) {
    for (let x = minX; x <= maxX; x++) {
      const tile = getTile(x, y);
      tile.tileid = 413;
      tile.items = [];
    }
  }
}
buildDungeonRoom(43, 5, 50, 12, { side: "east", at: 9 });
buildDungeonRoom(53, 5, 61, 12, { side: "west", at: 9 });
buildDungeonRoom(48, 15, 61, 22, { side: "north", at: 57 });
paveDungeonCorridor(39, 9, 43, 9); // forest entrance
paveDungeonCorridor(50, 9, 53, 9); // first to second chamber
paveDungeonCorridor(57, 12, 57, 15); // descent to the boss chamber
 
// Cemitério Velho: walled graveyard south of the forest road.
function buildCemetery() {
  const x1 = 34, y1 = 31, x2 = 43, y2 = 44;
  // Stone walk from the forest road to the cemetery gate.
  for (let y = 27; y <= 31; y++) {
    const tile = getTile(38, y);
    tile.tileid = 19744;
    tile.items = [];
  }
  // Carve the graveyard interior and its stone perimeter.
  for (let y = y1; y <= y2; y++) {
    for (let x = x1; x <= x2; x++) {
      const tile = getTile(x, y);
      tile.tileid = 413;
      tile.items = [];
      const boundary = x === x1 || x === x2 || y === y1 || y === y2;
      const gate = y === y1 && x === 38;
      if (boundary && !gate) putItem(x, y, 371);
    }
  }
  // Low stone grave markers leave clear lanes for movement and hunting.
  for (const [x, y] of [[36,34],[40,34],[36,38],[40,38],[36,42],[40,42]]) {
    putItem(x, y, 371);
  }
  // Lanterns mark the gate and the rear corners.
  for (const [x, y] of [[35,32],[42,32],[35,43],[42,43]]) putItem(x, y, 2044);
}
buildCemetery();



if (tiles.length !== 64 * 48) throw new Error("Expected exactly 3,072 map tiles");
const uniquePositions = new Set(tiles.map(tile => `${tile.x},${tile.y}`));
if (uniquePositions.size !== tiles.length) throw new Error("Duplicate map tile coordinates detected");

const map = {
  version: otbm.__VERSION__,
  identifier: 0,
  data: {
    type: H.OTBM_MAP_HEADER,
    version: 2,
    mapWidth: 65535,
    mapHeight: 65535,
    itemsMajorVersion: 3,
    itemsMinorVersion: 57,
    nodes: [{
      type: H.OTBM_MAP_DATA,
      description: "DARKBLOOD - Vila do Crepusculo e Bosque dos Corvos - mapa inicial de teste",
      spawnfile: "darkblood-spawn.xml",
      housefile: "darkblood-house.xml",
      features: [
        { type: H.OTBM_TILE_AREA, x: BASE_X, y: BASE_Y, z: Z, tiles },
        {
          type: H.OTBM_TOWNS,
          towns: [{
            type: H.OTBM_TOWN,
            townid: 1,
            name: "Vila do Crepusculo",
            x: BASE_X + 11,
            y: BASE_Y + 11,
            z: Z
          }]
        },
        { type: H.OTBM_WAYPOINTS, nodes: [] }
      ]
    }]
  }
};

const mapPath = path.join(outDir, "darkblood.otbm");
otbm.write(mapPath, map);

// Spawn centers are on open grass beside the path, never inside the safe town.
const spawnXml = `<?xml version="1.0" encoding="UTF-8"?>
<spawns>
  <spawn centerx="${BASE_X + 48}" centery="${BASE_Y + 20}" centerz="${Z}" radius="4">
    <monster name="Wolf" x="0" y="0" z="${Z}" spawntime="60" />
    <monster name="Wolf" x="2" y="1" z="${Z}" spawntime="60" />
  </spawn>
  <spawn centerx="${BASE_X + 45}" centery="${BASE_Y + 27}" centerz="${Z}" radius="2">
    <monster name="Lobo Sombrio" x="0" y="0" z="${Z}" spawntime="90" />
  </spawn>
  <spawn centerx="${BASE_X + 55}" centery="${BASE_Y + 30}" centerz="${Z}" radius="3">
    <monster name="Spider" x="0" y="0" z="${Z}" spawntime="75" />
    <monster name="Bat" x="1" y="1" z="${Z}" spawntime="75" />
  </spawn>
  <spawn centerx="${BASE_X + 38}" centery="${BASE_Y + 37}" centerz="${Z}" radius="2">
    <monster name="Esqueleto Errante" x="-1" y="0" z="${Z}" spawntime="100" />
    <monster name="Esqueleto Errante" x="1" y="0" z="${Z}" spawntime="100" />
    <monster name="Esqueleto Errante" x="0" y="2" z="${Z}" spawntime="100" />
  </spawn>
  <spawn centerx="${BASE_X + 46}" centery="${BASE_Y + 8}" centerz="${Z}" radius="1">
    <monster name="Vampiro Menor" x="0" y="0" z="${Z}" spawntime="150" />
    <monster name="Vampiro Menor" x="1" y="1" z="${Z}" spawntime="150" />
  </spawn>
  <spawn centerx="${BASE_X + 55}" centery="${BASE_Y + 18}" centerz="${Z}" radius="1">
    <monster name="Senhor Carmesim" x="0" y="0" z="${Z}" spawntime="3600" />
  </spawn>
  <spawn centerx="${BASE_X + 12}" centery="${BASE_Y + 11}" centerz="${Z}" radius="1">
    <npc name="Guia de Darkblood" x="0" y="0" z="${Z}" spawntime="60" />
  </spawn>
  <spawn centerx="${BASE_X + 28}" centery="${BASE_Y + 11}" centerz="${Z}" radius="1">
    <npc name="Armeiro do Crepusculo" x="0" y="0" z="${Z}" spawntime="60" />
  </spawn>
  <spawn centerx="${BASE_X + 28}" centery="${BASE_Y + 19}" centerz="${Z}" radius="1">
    <npc name="Boticaria do Crepusculo" x="0" y="0" z="${Z}" spawntime="60" />
  </spawn>
</spawns>
`;
fs.writeFileSync(path.join(outDir, "darkblood-spawn.xml"), spawnXml);
fs.writeFileSync(path.join(outDir, "darkblood-house.xml"), '<?xml version="1.0" encoding="UTF-8"?>\n<houses />\n');

// Read the result back to catch malformed output before packaging.
const check = otbm.read(mapPath);
const mapData = check.data.nodes[0];
const tileArea = mapData.features.find(n => n.type === H.OTBM_TILE_AREA);
const towns = mapData.features.find(n => n.type === H.OTBM_TOWNS);
if (!tileArea || tileArea.tiles.length !== 64 * 48) throw new Error("OTBM tile count check failed");
if (!towns || !towns.towns || towns.towns[0].name !== "Vila do Crepusculo") throw new Error("OTBM town check failed");
console.log(`Generated DARKBLOOD map: ${mapPath}; ${tileArea.tiles.length} tiles; town + monster and NPC spawn groups.`);
