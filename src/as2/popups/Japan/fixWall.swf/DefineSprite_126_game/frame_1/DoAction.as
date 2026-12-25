function init()
{
   for(i = 1; i < allBlocks.length + 1; i++)
   {
      this["block" + i].num = i;
      this["block" + i].onPress = function()
      {
         this.swapDepths(this._parent.getNextHighestDepth());
         startDrag(this, 0, 0, 0, 640, 480 - (this._height + 20));
      };
      this["block" + i].onRelease = this["block" + i].onReleaseOutside = function()
      {
         this.stopDrag();
         checkTarget(this);
      };
   }
}
function checkTarget(clip) /*: 10 2 */
{
   var _loc4_ = clip.num;
   var _loc3_ = this["target" + _loc4_];
   var _loc5_ = Math.abs(clip._x - _loc3_._x) + Math.abs(clip._y - _loc3_._y);
   if(_loc5_ <= 40)
   {
      clip._x = _loc3_._x;
      clip._y = _loc3_._y;
      delete clip.onPress;
      delete clip.onRelease;
      delete clip.onReleaseOutside;
      numInPlace++;
      trace("Got one in place!");
      if(numInPlace == 6)
      {
         gameWon();
      }
   }
   else
   {
      Gravity.pull(clip, {_weight: 10, _bounceIndex: 0.3, _divergeCnst: true, _rot: false});
   }
}
function gameWon()
{
   trace("won!!!!");
   _root.camera.scene.wallCompleted();
}
var allBlocks = [block1, block2, block3, block4, block5, block6];
var targets = [target1, target2, target3, target4, target5, target6];
var numInPlace = 0;
init();
