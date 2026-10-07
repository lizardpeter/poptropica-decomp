// Reconstructed from preserved AVM1 bytecode in items/item1002.swf.
// Shark Tooth Island Medallion.

if (
    _root.camera.scene.char.avatar.overshirtFrame ==
    "medalShark"
) {
    btnPutOn._visible = false;
} else {
    btnTakeOff._visible = false;
}

btnPutOn.onRelease = function():Void {
    _root.camera.scene.char.avatar.overshirtFrame =
        "medalShark";

    _root.camera.scene.char.avatar.setParts();
    _root.camera.scene.char.avatar.savePartsToSO();

    this._visible = false;
    btnTakeOff._visible = true;
};

btnTakeOff.onRelease = function():Void {
    _root.camera.scene.char.avatar.overshirtFrame = 1;

    _root.camera.scene.char.avatar.setParts();
    _root.camera.scene.char.avatar.savePartsToSO();

    this._visible = false;
    btnPutOn._visible = true;
};

interactive = true;
