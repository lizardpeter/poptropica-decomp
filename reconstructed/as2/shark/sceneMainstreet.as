// Reconstructed from preserved AVM1 bytecode in sceneMainstreet.swf.
// Shark Tooth Island — Main Street (room 20).

function init():Void {
    checkNPCFriend(char6);

    // The preserved scene creates char4 in initChars() but removes/unloads it
    // during init before normal interaction.
    delete char4.onEnterFrame;
    loader4.unloadClip(char4);

    if (
        char.avatar.checkEvent(
            "usedPotion"
        )
    ) {
        char2.talkyText =
            "Thanks to you our\n" +
            "island is safe again!";
        char3.talkyText =
            "Thanks to you our\n" +
            "island is safe again!";
    }

    // The secret Main Street -> Temple3 hole is hidden only while the player
    // has neither acquired the key ingredient nor completed madePotion.
    //
    // Exact AVM1 branch:
    //   checkItem(15) || checkEvent("madePotion")
    if (
        !char.avatar.checkItem(15) &&
        !char.avatar.checkEvent(
            "madePotion"
        )
    ) {
        secretExit.id = undefined;
        secretExit._visible = false;
        secretHole._visible = false;
    }

    // Shark Fin vendor.
    if (char.avatar.checkItem(13)) {
        char1.talkyText =
            "Now your outfit's complete!";
    } else {
        char1.sayFunction = function():Void {
            var item:Number = 13;

            char.avatar.getItem(item);

            pickedItem = item;
            popup("getcard.swf");

            char1.interaction = "phrase";
            char1.talkyText =
                "Now your outfit's complete!";

            char1.sayFunction = undefined;
        };
    }

    // Carbonated Coconut Milk vendor.
    if (char.avatar.checkItem(10)) {
        char5.talkyText =
            "Enjoy your drink!";
    } else {
        char5.sayFunction = function():Void {
            var item:Number = 10;

            char.avatar.getItem(item);

            pickedItem = item;
            popup("getcard.swf");

            char5.talkyText =
                "Enjoy your drink!";

            char5.sayFunction = undefined;
        };
    }
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();

    char1.createNPC(
        100, 100, 0, 0,
        "specific",
        1,
        norm,
        0xFEE636,
        0x6D4023,
        "squint",
        1,
        "sideBurns",
        1,
        "finVendor",
        "finVendor",
        "finVendor",
        "shark",
        1
    );
    char1.avatar.nextFrame();

    char2.createNPC(
        300, 300, 0, 0,
        "random",
        undefined,
        "both"
    );
    char2.avatar.nextFrame();

    char3.createNPC(
        100, 200, 0, 0,
        "random",
        undefined,
        "both"
    );
    char3.avatar.nextFrame();

    char4.createNPC(
        0, 0, 0, 0,
        "specific",
        1,
        norm,
        0xF1BE5F,
        0x784321,
        "squint",
        "greekWarrior",
        "greekWarrior",
        "greekWarrior",
        "greekWarrior",
        31,
        "greekWarrior",
        "greekWarrior",
        "greekSpear",
        1
    );
    char4.avatar.nextFrame();

    char5.createNPC(
        100, 100, 0, 0,
        "specific",
        1,
        norm,
        0xB77E48,
        0x49321D,
        "squint",
        5,
        "shadow2",
        1,
        35,
        "bare",
        13,
        1,
        "guitar",
        "lei",
        1
    );
    char5.avatar.nextFrame();

    blankNPC(char6);

    nextFrame();
}

baseGround = 1400;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4510;
upLimit = 0;
downLimit = 1156;
roomName = "Main Street";
roomNo = 20;
hasItems = false;

_root.makeBackground();
_root.makeBackdrop();

// Main Street is a newer scene and delegates all six character loads to the
// shared gameplay.swf runtime.
_root.loadSceneChars(6);

// Recovered direct secret transition metadata:
//     secretExit -> Temple3 @ (188, 190), label "GO DOWN".
