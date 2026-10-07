// Reconstructed from preserved AVM1 bytecode in sceneBooga.swf.
// Shark Tooth Island — Booga Bay (room 21).
//
// This is the island's rescue/completion room. Persistent events:
//   usedPotion - Great Booga has been calmed/removed
//   savedBoy   - Professor Hammerhead + boy were recovered from Castaway
//
// Item 1002 is the Shark Tooth Island medallion.

function init():Void {
    // Retail strips two old sponsor costume states on room entry.
    if (
        char.avatar.packFrame ==
        "sponsorSpace"
    ) {
        char.avatar.packFrame = 1;
        char.avatar.setParts();
        char.flying = false;
    }

    if (
        char.avatar.facialFrame ==
        "sponsorFLoops"
    ) {
        char.avatar.facialFrame =
            "sponsorFLoops2";
        char.avatar.setParts();
    }

    canCry = true;

    if (
        char.avatar.checkEvent(
            "usedPotion"
        )
    ) {
        bubbles.nextFrame();
        usedPotion = true;

        char2.interaction = "phrase";
        char2.talkyText =
            "Thanks for your help! The fishing\n" +
            "industry is back in business!";

        delete booga.onEnterFrame;
        booga._visible = false;
        boogaWall.id = undefined;
    }

    // Once the medallion is owned, the completion tableau collapses to
    // Professor Hammerhead's post-quest state.
    if (char.avatar.checkItem(1002)) {
        delete char1.onEnterFrame;
        delete char4.onEnterFrame;

        loader1.unloadClip(char1);
        loader4.unloadClip(char4);

        char3._x = 550;
        char3.targetX = 550;
        char3.Static = false;
        char3.maxLeft = 450;
        char3.maxRight = 650;
        char3.talkyText =
            "It's good to be\n" +
            "back. Thanks again!";
    } else if (
        char.avatar.checkEvent(
            "savedBoy"
        )
    ) {
        char3.followPlayer(char);
        char4.followPlayer(char3);

        char1.avatar.mouthFrame = 6;
        char1.avatar.setParts();

        canCry = false;

        char1.interaction = "phrase";
        char1.talkyText =
            "You've saved my son! Thank you!\n" +
            "Thank you! Thank you!";

        char1.sayFunction = function():Void {
            char3.following = false;
            char4.following = false;

            char1.sayFunction = undefined;

            char3.sayFunction = function():Void {
                var item:Number = 1002;

                char.avatar.getItem(item);

                pickedItem = item;
                popup("congrats.swf");

                char3.sayFunction = undefined;

                char3.talkyText =
                    "Thanks again!";
                char1.talkyText =
                    "Thank you for\n" +
                    "saving my son!";
                char4.talkyText =
                    "Well, back to\n" +
                    "school I guess.";

                takeClick._visible = false;
            };

            showSay(
                char3,
                "Well done my friend! Here,\n" +
                "take this gold medallion."
            );
        };

        // The retail scene auto-engages the distressed mother once the
        // returning player moves left of x=858.
        var checkPos:MovieClip =
            createEmptyMovieClip(
                "checkPos",
                getNextHighestDepth()
            );

        checkPos.onEnterFrame = function():Void {
            if (char._x >= 858) {
                return;
            }

            takeClick._visible = true;
            hideMenu();
            hideChat();

            responding = false;

            hideSay(char.targetPlayer);
            hideSay(char);

            char.targetHor = true;
            char.targetVer = true;
            char.tracking = true;
            char.targetPlayer = char1;

            useTargetControl = true;
            char1.targeted = true;

            delete this.onEnterFrame;
        };
    } else {
        // Before savedBoy, Professor Hammerhead and the boy are still on
        // Castaway Island and their Booga Bay clips are unloaded.
        delete char3.onEnterFrame;
        delete char4.onEnterFrame;

        loader3.unloadClip(char3);
        loader4.unloadClip(char4);
    }

    // Grass Skirt vendor.
    if (char.avatar.checkItem(11)) {
        char5.talkyText =
            "You'll look like a native\n" +
            "islander with that skirt!";
    } else {
        char5.sayFunction = function():Void {
            var item:Number = 11;

            char.avatar.getItem(item);

            pickedItem = item;
            popup("getcard.swf");

            char5.talkyText =
                "You'll look like a native\n" +
                "islander with that skirt!";

            char5.sayFunction = undefined;
        };
    }
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();

    // Distressed mother.
    char1.createNPC(
        0, 0, 0, 0,
        "specific",
        0,
        norm,
        0xD89552,
        0x5A3614,
        "open",
        2,
        1,
        1,
        40,
        "distressedMom",
        "distressedMom",
        1,
        "distressedMom"
    );
    char1.avatar.nextFrame();
    char1._xscale *= -1;

    // Fisherman.
    char2.createNPC(
        100, 200, 0, 0,
        "specific",
        1,
        norm,
        0xFFDD91,
        0x9D771E,
        "squint",
        "fisherman",
        "beardShort1",
        1,
        "fisherman",
        "fisherman",
        "fisherman",
        1,
        "fisherman"
    );
    char2.avatar.nextFrame();

    // Professor Hammerhead.
    char3.createNPC(
        0, 0, 0, 0,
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
    char3.avatar.nextFrame();

    // Rescued boy.
    char4.createNPC(
        0, 0, 0, 0,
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
    char4.avatar.nextFrame();

    // Grass-skirt vendor.
    char5.createNPC(
        100, 100, 0, 0,
        "specific",
        1,
        norm,
        0xF3E883,
        0xBA5F23,
        "squint",
        15,
        "shadow1",
        3,
        1,
        15,
        13,
        1,
        1,
        1,
        "grass"
    );
    char5.avatar.nextFrame();

    nextFrame();
}

baseGround = 900;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4170;
upLimit = 0;
downLimit = 756;
roomName = "Booga Bay";
roomNo = 21;
hasItems = false;

btnCannon.onRollOver = _root.useArrow;
btnCannon.onPress = function():Void {
    popup("sharkcannon.swf");
};

// Distressed-mother ambient crying. The odd random expression is preserved
// from AVM1: random()*31*3 < 1.
var cryTimer:MovieClip =
    createEmptyMovieClip(
        "cryTimer",
        getNextHighestDepth()
    );

cryTimer.onEnterFrame = function():Void {
    if (
        Math.random() * 31 * 3 < 1 &&
        !char1.engaged &&
        canCry
    ) {
        char1.action("cry");
    }
};

_root.makeBackground();
_root.makeBackdrop();

// The retail scene uses six explicitly named MovieClipLoader objects.
// Their names matter because init() later unloads selected characters through
// loader1, loader3, and loader4.
var Chars:Array = new Array();

var loader:MovieClipLoader =
    new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);

var loader1:MovieClipLoader =
    new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);

var loader2:MovieClipLoader =
    new MovieClipLoader();
loader2.loadClip("char.swf", char2);
Chars.push(char2);

var loader3:MovieClipLoader =
    new MovieClipLoader();
loader3.loadClip("char.swf", char3);
Chars.push(char3);

var loader4:MovieClipLoader =
    new MovieClipLoader();
loader4.loadClip("char.swf", char4);
Chars.push(char4);

var loader5:MovieClipLoader =
    new MovieClipLoader();
loader5.loadClip("char.swf", char5);
Chars.push(char5);

var loadCheck:MovieClip =
    createEmptyMovieClip("loadCheck", 1);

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
