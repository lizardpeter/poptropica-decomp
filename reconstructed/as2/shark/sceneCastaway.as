// Reconstructed from preserved AVM1 bytecode in sceneCastaway.swf.
// Shark Tooth Island — Castaway Island (room 22).

function beginRescueFollow():Void {
    char1.followPlayer(char);
    char2.followPlayer(char1);

    char.avatar.completeEvent(
        "savedBoy"
    );

    char1.sayFunction = undefined;

    // Preserve the retail typo in the second clear. The compiled SWF writes
    // sayFunciton, not sayFunction.
    char2.sayFunciton = undefined;
}

function init():Void {
    // Once the island medallion is owned, the rescued pair is no longer
    // present on Castaway Island.
    if (char.avatar.checkItem(1002)) {
        delete char1.onEnterFrame;
        delete char2.onEnterFrame;

        char1._visible = false;
        char2._visible = false;
        return;
    }

    if (
        char.avatar.checkEvent(
            "savedBoy"
        )
    ) {
        char1.followPlayer(char);
        char2.followPlayer(char1);
        return;
    }

    // Either castaway can start the same rescue/follow sequence.
    char1.sayFunction = beginRescueFollow;
    char2.sayFunction = beginRescueFollow;
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();

    char1.createNPC(
        300, 100, 0, 0,
        "specific",
        1,
        norm,
        0xE29E72,
        0xE1E1E1,
        "squint",
        "oldExplorer",
        "beardLong",
        1,
        "oldExplorer",
        "explorer",
        "explorer",
        "explorer",
        "oldExplorer"
    );
    char1.avatar.nextFrame();

    char2.createNPC(
        100, 100, 0, 0,
        "specific",
        1,
        norm,
        0xD89552,
        0x5A3614,
        "open",
        12,
        1,
        1,
        10,
        1,
        1,
        1,
        1
    );
    char2.avatar.nextFrame();

    nextFrame();
}

baseGround = 900;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1940;
upLimit = 0;
downLimit = 778;
roomName = "Castaway Island";
roomNo = 22;
hasItems = false;

_root.makeBackground();
_root.makeBackdrop();

_root.loadSceneChars(2);
