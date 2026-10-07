// Reconstructed from preserved AVM1 bytecode in items/item5.swf.
// Item 5 = Early Poptropica Jet Pack.

stop();

// World/timeline behavior in the item asset.
this.onEnterFrame = function():Void {
    if (_parent.char.hit.hitTest(this)) {
        _parent.char.flying = true;

        // The world pickup visual/runtime uses numeric pack frame 7 before
        // advancing the item timeline. Persistent equipment uses "jet".
        _parent.char.avatar.packFrame = 7;
        _parent.char.avatar.setParts();

        delete this.onEnterFrame;
        nextFrame();
    }
};

// Inventory-card controls are only enabled for Early Poptropica.
if (_root.island != "Early") {
    btnPutOn._visible = false;
    btnTakeOff._visible = false;
}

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
    // Retail resets the part slot to frame 1; it does not assign undefined.
    _root.camera.scene.char.avatar.packFrame = 1;
    _root.camera.scene.char.avatar.setParts();
    _root.camera.scene.char.avatar.savePartsToSO();

    this._visible = false;
    btnPutOn._visible = true;
};

interactive = true;
