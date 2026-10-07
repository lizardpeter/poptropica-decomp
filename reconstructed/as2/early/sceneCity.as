// Reconstructed from preserved AVM1 bytecode in sceneCity.swf.
// Poptropica Towers, Early Poptropica room 3.
//
// This file contains only the scene-specific layer. The large embedded legacy
// movement/collision/transition runtime is reconstructed separately.

var curBalloon:MovieClip;
var usedColors:Array;
var setColor:Color;

function init():Void {
    char.avatar.hideObtainedItems();

    // Balloon 1 always reflects the player's current saved skin color.
    curBalloon = cart.balloon1.balloon;
    curBalloon.colorNum =
        char.avatar.FunBrain_so.data.skinColor;
    curBalloon.balloonColor = curBalloon.colorNum;

    setColor = new Color(curBalloon.shape);
    setColor.setRGB(curBalloon.balloonColor);

    curBalloon.onPress = function():Void {
        char.changeSkinColor(this.balloonColor);
        saveChangedLook();
    };
    curBalloon.onRollOver = _root.useArrow;

    setBalloonColors();

    trace(
        "checking for hidden button : " +
        char.avatar.checkItem(3121)
    );

    // Item 3121 is campaign/hidden-item content, not an Early quest item.
    if (!char.avatar.checkItem(3121)) {
        trace("enabling hidden button : " + hiddenButton);

        hiddenButton.onRollOver = _root.useArrow;

        hiddenButton.onPress = function():Void {
            if (!char.avatar.checkItem(3121)) {
                char.avatar.getItem(3121);
                pickedItem = 3121;
                popup("getcard.swf");

                trackCampaign(
                    "HiddenItem",
                    "ItemCollected",
                    "Hypnotic"
                );

                delete hiddenButton.onRollOver;
                delete hiddenButton.onPress;
            }
        };
    }
}

function setBalloonColors():Void {
    // Retail reserves the player's current skin color so the other balloons
    // do not duplicate it.
    usedColors = [
        char.avatar.FunBrain_so.data.skinColor
    ];

    var i:Number = 2;

    while (i <= 5) {
        curBalloon = cart["balloon" + i].balloon;

        curBalloon.colorNum = Math.floor(
            Math.random() * char.avatar.colors.length
        );
        curBalloon.balloonColor =
            char.avatar.colors[curBalloon.colorNum];

        if (
            curBalloon.balloonColor == usedColors[0] ||
            curBalloon.balloonColor == usedColors[1] ||
            curBalloon.balloonColor == usedColors[2] ||
            curBalloon.balloonColor == usedColors[3] ||
            curBalloon.balloonColor == usedColors[4]
        ) {
            // The preserved implementation restarts the whole selection
            // recursively instead of retrying only the colliding balloon.
            setBalloonColors();
            return;
        }

        setColor = new Color(curBalloon.shape);
        setColor.setRGB(curBalloon.balloonColor);

        usedColors.push(curBalloon.balloonColor);

        curBalloon.onPress = function():Void {
            char.changeSkinColor(this.balloonColor);
            saveChangedLook();
        };
        curBalloon.onRollOver = _root.useArrow;

        ++i;
    }
}

function saveChangedLook():Void {
    // Preserve the retail misspelled SharedObject field name.
    if (!char.avatar.FunBrain_so.data.Registred) {
        return;
    }

    var sendVars:LoadVars = new LoadVars();
    var receiveVars:LoadVars = new LoadVars();

    receiveVars.onLoad = function():Void {
    };

    sendVars.login = char.avatar.loadLogin();
    sendVars.pass =
        char.avatar.FunBrain_so.data.password;
    sendVars.look = char.avatar.loadLook();

    sendVars.sendAndLoad(
        _root.getPrefix() + "/change_look.php",
        receiveVars,
        "POST"
    );
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();

    // Older scenes often omit the final optional createNPC parameters.
    char1.createNPC(
        1000, 0, 0, 0,
        "specific", 1, undefined,
        0xFFCC99, 0x5A4B30,
        "open", 1, "shadow1",
        "explorer", "explorer", "explorer",
        "explorer", "explorer", 1
    );
    char1.avatar.nextFrame();

    char2.createNPC(
        800, 0, 0, 0,
        "specific", 1, undefined,
        0x663300, 0,
        "squint", 15, 1,
        1, "skater", "skater",
        "skater", 1, "skater"
    );
    char2.avatar.nextFrame();

    char3.createNPC(
        0, 0, 0, 0,
        "specific", 1, undefined,
        0xD89C90, 0xD89C90,
        "open", "vendor", "shadow1",
        1, "vendor", "vendor",
        1, 1, 1
    );
    char3.avatar.nextFrame();
    char3._xscale = -100;

    nextFrame();
}

baseGround = 1572;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3700;
upLimit = 0;
downLimit = 1370;
roomName = "Poptropica Towers";
roomNo = 3;
hasItems = false;

_root.makeBackground();
_root.makeBackdrop();

// This scene manually loads the player plus three NPC char.swf instances.
Chars = new Array();

loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);

loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);

loader2 = new MovieClipLoader();
loader2.loadClip("char.swf", char2);
Chars.push(char2);

loader3 = new MovieClipLoader();
loader3.loadClip("char.swf", char3);
Chars.push(char3);

loadCheck =
    createEmptyMovieClip("loadCheck", getNextHighestDepth());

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
