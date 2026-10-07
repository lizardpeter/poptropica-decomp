// Reconstructed from preserved AVM1 bytecode in items/item13.swf.
// Shark Tooth item 13 = Shark Fin.

if (
    _root.camera.scene.char.avatar.packFrame ==
    "shark"
) {
    btnPutOn._visible = false;
} else {
    btnTakeOff._visible = false;
}

btnPutOn.onRelease = function():Void {
    _root.camera.scene.char.avatar.packFrame =
        "shark";

    _root.camera.scene.char.avatar.setParts();
    _root.camera.scene.char.avatar.savePartsToSO();

    this._visible = false;
    btnTakeOff._visible = true;
};

btnTakeOff.onRelease = function():Void {
    _root.camera.scene.char.avatar.packFrame = 1;

    _root.camera.scene.char.avatar.setParts();
    _root.camera.scene.char.avatar.savePartsToSO();

    this._visible = false;
    btnPutOn._visible = true;
};

interactive = true;
