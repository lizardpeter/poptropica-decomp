// Recovered Early Poptropica world-item placements.
//
// Each row is grounded in:
//   1. ExportAssets linkage (_itemN -> character ID)
//   2. the corresponding PlaceObject2/3 character placement matrix
//   3. the shared legacy itemHit() pickup contract.
//
// Semantic source representation: this table did not exist in this exact form
// in the retail SWFs.

var EARLY_WORLD_ITEMS:Array = [
    {
        itemId: 1,
        name: "Water Bucket",
        scene: "Garden",
        sourceSwf: "scenes/islandEarly/sceneGarden.swf",
        linkage: "_item1",
        instanceName: "item1",
        x: 2385,
        y: 903
    },
    {
        itemId: 2,
        name: "Golden Egg",
        scene: "Dark",
        sourceSwf: "scenes/islandEarly/sceneDark.swf",
        linkage: "_item2",
        instanceName: "item2",
        x: 1144,
        y: 1210
    },
    {
        itemId: 3,
        name: "Signal Flag",
        scene: "City2",
        sourceSwf: "scenes/islandEarly/sceneCity2.swf",
        linkage: "_item3",
        instanceName: "item3",
        x: 1868,
        y: 245
    },
    {
        itemId: 4,
        name: "Glow Stick",
        scene: "Balance",
        sourceSwf: "scenes/islandEarly/sceneBalance.swf",
        linkage: "_item4",
        instanceName: "item4",
        x: 210,
        y: 203
    },
    {
        itemId: 5,
        name: "Jet Pack",
        scene: "Graveyard",
        sourceSwf: "scenes/islandEarly/sceneGraveyard.swf",
        linkage: "_item5",
        instanceName: "item5",
        x: 2275,
        y: 845
    },
    {
        itemId: 6,
        name: "Prized Porker",
        scene: "Pit",
        sourceSwf: "scenes/islandEarly/scenePit.swf",
        linkage: "_item6",
        instanceName: "item6",
        x: 918,
        y: 1685
    }
];

// The completion reward is not a world placement:
var EARLY_MEDALLION:Object = {
    itemId: 1001,
    name: "Early Poptropica Medallion",
    awardedInScene: "Jamestown",
    itemCard: "items/item1001.swf",
    overshirtFrame: "medalEarly"
};
