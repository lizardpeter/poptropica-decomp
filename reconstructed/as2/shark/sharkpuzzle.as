// Reconstructed from preserved AVM1 bytecode in popups/sharkpuzzle.swf.
// Shark Tooth temple door puzzle.
//
// Exact tooth solution encoded by the nose-button boolean chain:
//   t1=false, t2=true, t3=false, t4=true, t5=false, t6=true, t7=true
//
// Item 16 (Translation Key) does not itself open the temple. It controls the
// visibility of the symbol/translation overlay that reveals how to solve it.

var canPress:Boolean = true;

// Generic state carried by each of t1..t7.
function initTooth(tooth:MovieClip):Void {
    tooth.pressed = false;
    tooth.overlay._visible = false;

    tooth.onPress = function():Void {
        if (this.canPress) {
            // The tooth timeline alternates pressed/unpressed states; frame 1
            // sets pressed=true and frame 15 sets pressed=false.
            this.play();
        }
    };

    tooth.onRollOver = function():Void {
        if (this.canPress) {
            this.overlay._visible = true;
        }
    };

    tooth.onRollOut = function():Void {
        this.overlay._visible = false;
    };
}

function puzzleIsCorrect():Boolean {
    return (
        !t1.pressed &&
         t2.pressed &&
        !t3.pressed &&
         t4.pressed &&
        !t5.pressed &&
         t6.pressed &&
         t7.pressed
    );
}

btnNose.onPress = function():Void {
    if (!canPress) {
        return;
    }

    canPress = false;

    if (puzzleIsCorrect()) {
        eyes.gotoAndPlay("right");
    } else {
        eyes.gotoAndPlay("wrong");
    }
};

// Translation-Key overlay.
if (
    !_root.camera.scene.char.avatar.checkItem(16)
) {
    symbols._visible = false;
}

// Successful-puzzle timeline frame.
function finishCorrectPuzzle():Void {
    _root.camera.scene.char.avatar.completeEvent(
        "openedTemple"
    );

    _root.camera.scene.wallDoor.id = undefined;
    _root.camera.scene.wallExit._visible = true;
    _root.camera.scene.door.play();

    delete _root.camera.scene.btnPuzzle.onEnterFrame;
    _root.camera.scene.btnPuzzle._visible = false;

    _root.popupBack._visible = false;

    _root.unPauseGame();
    _root.popupClip.removeMovieClip();
}

// The puzzle timeline re-enables canPress after reset/wrong-answer animation.
function enablePuzzleInput():Void {
    canPress = true;
}
