// Reconstructed from preserved AVM1 bytecode in items/item5.swf.
// Early Poptropica item 5: Jet Pack.

if (_root.island == "Early") {
    btnPutOn._visible = true;
    btnTakeOff._visible = true;

    if (_root.camera.scene.char.avatar.packFrame == "jet") {
        btnPutOn._visible = false;
    } else {
        btnTakeOff._visible = false;
    }

    btnPutOn.onRelease = function():Void {
        _root.camera.scene.char.avatar.packFrame = "jet";
        _root.camera.scene.char.avatar.setParts();
        _root.camera.scene.char.avatar.savePartsToSO();

        this._visible = false;
        btnTakeOff._visible = true;
    };

    btnTakeOff.onRelease = function():Void {
        // Retail resets the pack part to frame 1, not undefined/null.
        _root.camera.scene.char.avatar.packFrame = 1;
        _root.camera.scene.char.avatar.setParts();
        _root.camera.scene.char.avatar.savePartsToSO();

        this._visible = false;
        btnPutOn._visible = true;
    };

    interactive = true;
}

// The item SWF also contains the equipped-pack trigger animation.
// When its hit region touches char.hit it enables flight, changes the avatar
// pack to frame 7 for the active-flight visual, reapplies parts, removes the
// per-frame handler, and advances the clip.
this.onEnterFrame = function():Void {
    if (char.hit.hitTest(this)) {
        char.flying = true;
        char.avatar.packFrame = 7;
        char.avatar.setParts();

        delete this.onEnterFrame;
        nextFrame();
    }
};
