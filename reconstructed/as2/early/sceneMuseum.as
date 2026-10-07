// Reconstructed from preserved AVM1 bytecode in sceneMuseum.swf.
// The Museum — Early Poptropica room 9.
//
// This room contains a deliberate Counterfeit Island cross-quest hook. Its
// PACKAGE_NUM and KEY_NUM state belongs to island "Counter", not "Early".

var PACKAGE_NUM:Number = 140;
var KEY_NUM:Number = 136;

function showInfo(infoText:String):Void {
    info.fld.htmlText = infoText;
    info.sizeBubbles();
    info._alpha = 0;
    info._visible = true;
}

function init():Void {
    // Exact recovered signature: updateIslandData(island, callback).
    char.avatar.updateIslandData(
        "Counter",
        doInit
    );
}

function doInit():Void {
    var hasPackage:Boolean =
        char.avatar.checkItem(
            PACKAGE_NUM,
            "Counter"
        );

    var hasKey:Boolean =
        char.avatar.checkItem(
            KEY_NUM,
            "Counter"
        );

    // Bytecode branch targets prove this exact condition.
    if (!hasPackage || hasKey) {
        char4._visible = false;
        return;
    }

    char4._visible = true;
    char4.interaction = "chat";

    char4.q1 = "Who are you?";
    char4.a1 =
        "I'm the Curator\n" +
        "at the Museum\n" +
        "on Counterfeit Island.";

    char4.q2 =
        "Why did you\n" +
        "call me here?";
    char4.a2 =
        "I'm afraid you've gotten yourself\n" +
        "caught up in something much\n" +
        "bigger than you realize.";

    char4.chatFunction2 = function():Void {
        char4.sayFunction = function():Void {
            delete this.sayFunction;

            char4.manualSay(
                "The world's greatest artwork\n" +
                "is hidden in a secure location,\n" +
                "but now it's in danger!"
            );
        };
    };

    char4.q3 = "Can I help?";
    char4.a3 =
        "Just be safe – someone you trust\n" +
        "is watching you very closely.";

    char4.askFunction3 = function():Void {
        delete this.askFunction3;

        takeClick._visible = true;

        char4.sayFunction = function():Void {
            char4.manualSay(
                "And take this key. Be\n" +
                "careful with it, we lost\n" +
                "much just to obtain it."
            );

            char4.sayFunction = function():Void {
                takeClick._visible = false;

                // Counterfeit Island inventory, not Early Poptropica.
                char.avatar.getItem(
                    KEY_NUM,
                    "Counter"
                );

                pickedItem = KEY_NUM;
                popup("getcard.swf");

                delete this.sayFunction;
            };
        };
    };
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();

    char1.createNPC(
        50, 50, 0, 0,
        "specific", 1, undefined,
        0xFFCC99, 0xCCCCCC,
        "open", "leo", "beardMed1",
        1, "leo", "leo", "leo",
        1, 3
    );
    char1.avatar.nextFrame();

    char2.createNPC(
        100, 100, 0, 0,
        "specific", 1, undefined,
        0xFFDFD5, 0xDF8B37,
        "squint", "van", "beardShort1",
        1, 34, "van", "van",
        1, 3
    );
    char2.avatar.nextFrame();

    char3.createNPC(
        100, 100, 0, 0,
        "specific", 1, undefined,
        0xFFDFD5, 0x333333,
        "casual", "rat", "beardShort3",
        1, 35, "rat", 1,
        1, 3
    );
    char3.avatar.nextFrame();

    char4.createNPC(
        0, 0, 0, 0,
        "specific", 0, undefined,
        0xFEF8E2, 0xCCCCCC,
        "squint", "curator", "bangs1",
        "curator", "curator", "curator",
        "curator", 1, 1, 1
    );
    char4.avatar.nextFrame();
    char4._xscale *= -1;

    nextFrame();
}

baseGround = 767;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1200;
upLimit = 0;
downLimit = 800;

common = false;
useMouse = false;
chatRoom = true;

roomName = "The Museum";
roomNo = 9;
hasItems = false;

info._visible = false;

_root.makeBackground();

// Older scene: player + four NPC char.swf instances are loaded manually and
// initChars() runs only after every loadingFinished latch closes.
var Chars:Array = new Array();

function queueMuseumCharacter(
    clip:MovieClip,
    loaderName:String
):Void {
    var charLoader:MovieClipLoader =
        new MovieClipLoader();

    charLoader.loadClip(
        "char.swf",
        clip
    );

    Chars.push(clip);
}

// The original uses five distinct MovieClipLoader locals.
queueMuseumCharacter(char,  "loader");
queueMuseumCharacter(char1, "loader1");
queueMuseumCharacter(char2, "loader2");
queueMuseumCharacter(char3, "loader3");
queueMuseumCharacter(char4, "loader4");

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
