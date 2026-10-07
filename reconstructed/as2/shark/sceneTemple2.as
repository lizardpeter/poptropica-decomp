// Reconstructed from preserved AVM1 bytecode in sceneTemple2.swf.
// Shark Tooth Island — Temple Dungeon (room 28).

function init():Void {
    char.avatar.hideObtainedItems();
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();

    char1.createNPC(
        0, 0, 0, 0,
        "specific",
        1,
        "norm",
        0xFFE271,
        0x333333,
        "closed",
        "batman",
        1,
        "batman",
        31,
        "batman",
        "batman",
        "batman",
        1
    );
    char1.avatar.nextFrame();

    // Retail mirrors the dungeon NPC horizontally.
    char1._xscale *= -1;

    nextFrame();
}

baseGround = 1468;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3892;
upLimit = 0;
downLimit = 1492;
roomName = "Temple Dungeon";
roomNo = 28;
hasItems = false;

fg.swapDepths(10000);

_root.makeBackground();

// item12 / Old Bone is placed at approximately (490, 1151).
// Its symbol uses the generic itemHit pickup contract.

// Older scene: player + one NPC are loaded manually.
var Chars:Array = new Array();

var loader:MovieClipLoader =
    new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);

var loader1:MovieClipLoader =
    new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);

var loadCheck:MovieClip =
    createEmptyMovieClip(
        "loadCheck",
        1
    );

loadCheck.onEnterFrame = function():Void {
    if (Chars.length <= 0) {
        delete this.onEnterFrame;
        initChars();
        loadCheck.removeMovieClip();
        return;
    }

    for (
        var i:Number = 0;
        i < Chars.length;
        ++i
    ) {
        if (Chars[i].loadingFinished) {
            Chars.splice(i, 1);
        }
    }
};

// Temple Dungeon contains the island's largest temple hazard/collision set:
// moving platforms, swinging platforms, swim areas, and enemy controllers.
// They use the same generic collision dispatch contract already reconstructed
// in LegacyMovementCollision.as.
