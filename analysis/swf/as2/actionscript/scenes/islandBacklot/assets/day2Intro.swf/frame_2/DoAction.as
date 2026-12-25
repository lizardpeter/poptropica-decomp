function doStart()
{
   _root.camera.scene.startDay2();
   this._parent.removeMovieClip();
}
btnStart.onRelease = doStart;
this._x = - _root.camera._x;
this._y = - _root.camera._y;
