scene = _root.camera.scene;
sceneChar = scene[this._name];
sceneChar._x = scene.shipLoader._x + _parent.dir * this._x;
sceneChar._y = scene.shipLoader._y + this._y;
delete sceneChar.onEnterFrame;
_parent.startRock(sceneChar);
sceneChar.onRelease = sceneChar.onPress;
sceneChar.onPress = function()
{
   this.isPlayer = true;
};
this._visible = false;
