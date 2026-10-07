// Reconstructed from preserved AVM1 bytecode in items/item11.swf.
// Shark Tooth item 11 = Grass Skirt.

if (
    _root.camera.scene.char.avatar.overpantsFrame ==
    "grass"
) {
    btnPutOn._visible = false;
} else {
    btnTakeOff._visible = false;
}

btnPutOn.onRelease = function():Void {
    _root.camera.scene.char.avatar.overpantsFrame =
        "grass";

    _root.camera.scene.char.avatar.setParts();
    _root.camera.scene.char.avatar.savePartsToSO();

    this._visible = false;
    btnTakeOff._visible = true;

    // Retail re-runs the scene's init after changing the disguise.
    _root.camera.scene.init();
};

btnTakeOff.onRelease = function():Void {
    _root.camera.scene.char.avatar.overpantsFrame = 1;

    _root.camera.scene.char.avatar.setParts();
    _root.camera.scene.char.avatar.savePartsToSO();

    this._visible = false;
    btnPutOn._visible = true;

    _root.camera.scene.init();
};

interactive = true;
