// Reconstructed from preserved AVM1 bytecode in sceneTemple1.swf.
// Shark Tooth Island — Temple Entrance (room 27).

function init():Void {
    if (
        char.avatar.checkEvent(
            "openedTemple"
        )
    ) {
        // Completed puzzle: remove the closed-door collision and visual.
        wallDoor.id = undefined;
        door._visible = false;
        return;
    }

    // Before the puzzle is solved, the passage exit is hidden.
    wallExit._visible = false;

    btnPuzzle.onRollOver =
        _root.useArrow;

    btnPuzzle.onPress = function():Void {
        // Exact recovered source argument order: popup(path, true).
        popup(
            "sharkpuzzle.swf",
            true
        );
    };

    btnPuzzle.onEnterFrame = function():Void {
        // The puzzle hotspot is shown only while the player is near the
        // temple door on the left side.
        if (char._x < 293) {
            this._visible = true;
        } else {
            this._visible = false;
        }
    };
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();

    char1.createNPC(
        0, 0, 0, 0,
        "specific",
        1,
        undefined,
        0xB77E48,
        0x49321D,
        "squint",
        5,
        "shadow1",
        1,
        24,
        "explorer",
        "explorer",
        "explorer",
        1
    );
    char1.avatar.nextFrame();

    nextFrame();
}

baseGround = 1344;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2800;
upLimit = 0;
downLimit = 1370;
roomName = "Temple Entrance";
roomNo = 27;
hasItems = false;

_root.makeBackground();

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
