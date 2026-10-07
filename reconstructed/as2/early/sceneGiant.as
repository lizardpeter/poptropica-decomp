// Reconstructed from preserved AVM1 bytecode in sceneGiant.swf.
// Semantic reconstruction: control flow/state effects are recovered; original
// source formatting/comments and some animation helper structure are not.

var haveEgg:Boolean = false;

function init():Void {
    if (char.avatar.checkItem(2)) {
        haveEgg = true;
    }

    if (char.avatar.checkEvent("returnEgg")) {
        openGiantGate();
    }
}

function openGiantGate():Void {
    club._visible = false;
    clubShadow._visible = false;

    clubHit.id = undefined;
    clubHit2.id = undefined;

    delete giant.onPress;
    delete giant.onRollOver;
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();
    nextFrame();
}

// The preserved giant interaction tests whether the player owns item 2.
// If so it routes through the normal give-card popup before consuming the item.
giant.onPress = function():Void {
    if (!haveEgg) {
        sayBox._visible = true;
        sayBox.gotoAndPlay(2);
        return;
    }

    giant.coordinates.x = giant._x;
    giant.coordinates.y = giant._y;
    giant.coordinates.localToGlobal();

    pickedItem = 2;
    giveTarget = giant;

    giveFunction = function():Void {
        // Retail animates the giant's club away before opening the passage.
        // The persistent state transition occurs after that handoff.
        char.avatar.completeEvent("returnEgg");
        char.avatar.deleteItem(2);

        haveEgg = false;
        openGiantGate();

        // Advance the giant/dialogue state after the successful exchange.
        sayBox.nextFrame();
    };

    popup("givecard.swf");
};

baseGround = 1000;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2064;
upLimit = 0;
downLimit = 700;
roomName = "The Purple Giant";
roomNo = 0;
hasItems = false;

sayBox._visible = false;

_root.makeBackground();
_root.makeBackdrop();
