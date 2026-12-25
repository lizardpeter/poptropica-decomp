scene = _root.camera.scene;
copy = scene[this._name];
copy._x = scene.vendorCart._x + this._x;
copy._y = _parent.npcY;
this._visible = false;
