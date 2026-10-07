// Reconstructed from preserved AVM1 bytecode in scenePit.swf.
// The Pit — Early Poptropica room 7.

function init():Void {
    char.avatar.hideObtainedItems();
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();

    // Exact 18-argument retail call; the two optional over-layer arguments
    // are omitted in this older scene.
    char1.createNPC(
        0, 0, 0, 0,
        "specific",
        0,
        undefined,
        0xFFFFFF,
        0,
        "squint",
        10,
        "goth",
        1,
        "goth",
        11,
        4,
        1,
        1
    );
    char1.avatar.nextFrame();

    // Retail mirrors this NPC horizontally.
    char1._xscale *= -1;

    nextFrame();
}

baseGround = 1719;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1037;
upLimit = 0;
downLimit = 1719;
roomName = "The Pit";
roomNo = 7;
hasItems = false;

_root.makeBackground();

// Older two-character scene loader.
var Chars:Array = new Array();

var loader:MovieClipLoader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);

var loader1:MovieClipLoader = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);

var loadCheck:MovieClip =
    createEmptyMovieClip("loadCheck", 1);

loadCheck.onEnterFrame = function():Void {
    if (Chars.length <= 0) {
        delete this.onEnterFrame;
        initChars();
        loadCheck.removeMovieClip();
        return;
    }

    for (var i:Number = 0; i < Chars.length; ++i) {
        if (Chars[i].loadingFinished) {
            Chars.splice(i, 1);
        }
    }
};

// PlaceObject clip-event evidence on char1:
//     interaction = "phrase"
//     talkyText = "I hope you're not\nafraid of spiders."
//
// Timeline placement evidence:
//     spider at approximately (898.9, 1669.65)
//     item6 / Prized Porker at exactly (918, 1685)
//
// The scene additionally places five hanging-spider instances whose load
// records set their travel distance to 435, 385, 378, 340 and 110.
