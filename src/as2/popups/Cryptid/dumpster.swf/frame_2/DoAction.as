function pickUp()
{
   startDrag(this);
}
function putDown()
{
   stopDrag();
}
scene = _root.camera.scene;
if(_root.avatar.checkItem(scene.doorNum) || _root.avatar.checkItem(scene.directionsNum))
{
   door._visible = false;
}
if(_root.avatar.checkItem(scene.lanternNum))
{
   lantern._visible = false;
}
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
for(i = 1; i <= 9; i++)
{
   g = this["garbage" + i];
   g.onRollOver = _root.useArrow;
   g.onPress = pickUp;
   g.onRelease = g.onReleaseOutside = putDown;
}
door.onRollOver = _root.useArrow;
door.onPress = pickUp;
door.onRelease = door.onReleaseOutside = function()
{
   stopDrag();
   this.swapDepths(getNextHighestDepth());
   this.onEnterFrame = function()
   {
      this._rotation += -this._rotation / 6;
      this._xscale = this._yscale += 1;
      if(this._xscale > 130)
      {
         delete this.onEnterFrame;
         scene.getDoor();
      }
   };
};
