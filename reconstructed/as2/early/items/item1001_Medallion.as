// Reconstructed from preserved AVM1 bytecode in items/item1001.swf.
// Early Poptropica medallion card.

if (_root.camera.scene.char.avatar.overshirtFrame == "medalEarly") {
    btnPutOn._visible = false;
} else {
    btnTakeOff._visible = false;
}

btnPutOn.onRelease = function():Void {
    _root.camera.scene.char.avatar.overshirtFrame = "medalEarly";
    _root.camera.scene.char.avatar.setParts();
    _root.camera.scene.char.avatar.savePartsToSO();

    this._visible = false;
    btnTakeOff._visible = true;
};

btnTakeOff.onRelease = function():Void {
    // Retail resets the overshirt part to frame 1.
    _root.camera.scene.char.avatar.overshirtFrame = 1;
    _root.camera.scene.char.avatar.setParts();
    _root.camera.scene.char.avatar.savePartsToSO();

    this._visible = false;
    btnPutOn._visible = true;
};

interactive = true;
