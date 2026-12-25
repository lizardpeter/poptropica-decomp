stop();
factor = 0.10675;
if(_root.desc == "Vent")
{
   placeMarker.youAreHere._x = _root.camera.scene.char._x * factor;
   placeMarker.youAreHere._y = _root.camera.scene.char._y * factor;
}
else
{
   placeMarker._visible = false;
}
