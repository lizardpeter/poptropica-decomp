// Reconstructed from preserved AVM1 bytecode in sceneMedicine.swf.
// Shark Tooth Island — Medicine Man room (room 24).
//
// Semantic reconstruction. The recipe gate, give-card sequence, potion award,
// persistent event, and consumed ingredient IDs are recovered exactly.

function init():Void {
    // The Medicine Man checks the equipped costume slot, not inventory item 11.
    if (char.avatar.overpantsFrame != "grass") {
        char1.interaction = "phrase";
        char1.talkyText =
            "I only talk to native\n" +
            "islanders, and you don't\n" +
            "look like one to me!";
        return;
    }

    var haveMilk:Boolean =
        char.avatar.checkItem(10);
    var haveBone:Boolean =
        char.avatar.checkItem(12);
    var haveIngredient:Boolean =
        char.avatar.checkItem(15);

    if (
        haveMilk &&
        haveBone &&
        haveIngredient
    ) {
        char1.interaction = "phrase";
        char1.talkyText =
            "I see you’ve brought everything.\n" +
            "I'll put the potion into\n" +
            "a coconut for you.";

        char1.sayFunction = function():Void {
            pickedItem = 10;
            giveTarget = char1;
            popup("givecard.swf");

            char1.giveFunction = function():Void {
                pickedItem = 12;
                giveTarget = char1;
                popup("givecard.swf");

                char1.giveFunction = function():Void {
                    pickedItem = 15;
                    giveTarget = char1;
                    popup("givecard.swf");

                    char1.giveFunction = function():Void {
                        makePotion.gotoAndPlay(2);
                    };
                };
            };

            char1.sayFunction = undefined;
        };

        return;
    }

    if (
        char.avatar.checkEvent(
            "madePotion"
        )
    ) {
        char1.interaction = "phrase";
        char1.talkyText =
            "There’s nothing else I can\n" +
            "do for you. Good luck!";
        return;
    }

    char1.interaction = "chat";

    char1.q1 = "What do you do?";
    char1.a1 =
        "I mix potions and\n" +
        "put them in coconuts.";

    char1.q2 =
        "What do you know\n" +
        "about the Great Booga?";
    char1.a2 =
        "I can make a potion to calm\n" +
        "him, but the key ingredient is\n" +
        "locked deep in the ancient ruins.";

    char1.q3 =
        "What else can\n" +
        "you tell me?";
    char1.a3 =
        "Deep in the temple there is a\n" +
        "wall carving. It will show you\n" +
        "what you need to bring me.";
}

// Reconstructed from makePotion timeline frame 119.
function finishPotionMix():Void {
    stop();

    var item:Number = 14;

    char.avatar.getItem(item);

    _root.pickedItem = item;
    _root.popup("getcard.swf");

    char1.targetFunction = undefined;

    char.avatar.completeEvent(
        "madePotion"
    );

    char.avatar.deleteItem(10);
    char.avatar.deleteItem(12);
    char.avatar.deleteItem(15);

    char1.interaction = "phrase";
    char1.talkyText =
        "There’s nothing else I can\n" +
        "do for you. Good luck!";
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();

    char1.createNPC(
        0, 0, 0, 0,
        "specific",
        1,
        norm,
        0xFEE636,
        0xE77916,
        "open",
        1,
        1,
        "voodoo",
        "voodoo",
        "bare",
        13,
        1,
        "voodoo",
        "voodoo",
        "grass"
    );
    char1.avatar.nextFrame();

    nextFrame();
}

baseGround = 1700;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1220;
upLimit = 0;
downLimit = 1380;
roomName = "The Medicine Man";
roomNo = 24;
hasItems = false;

_root.makeBackground();
_root.makeBackdrop();

// This is an older scene and manually loads player + one NPC.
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
