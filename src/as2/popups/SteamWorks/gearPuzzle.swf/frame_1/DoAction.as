function gearPuzzle()
{
   placeGears();
   _root.pointer.gotoAndStop("arrow");
   fadeTurnArrow();
}
function fadeTurnArrow() /*: 7 */
{
   caurina.transitions.Tweener.addTween(this.turnArrow, {time: 1, transition: "linear", _alpha: 0});
   caurina.transitions.Tweener.addTween(this.turnArrow, {delay: 1, time: 1, transition: "linear", _alpha: 100, onComplete: function()
   {
      fadeTurnArrow();
   }});
}
function removeArrow() /*: 6 */
{
   caurina.transitions.Tweener.addTween(this.turnArrow, {time: 1, transition: "linear", _alpha: 0, onComplete: function()
   {
      this.turnArrow._visible = false;
   }});
}
function placeGears() /*: 6 */
{
   for(var _loc1_ = 0; _loc1_ < 5; _loc1_++)
   {
      if(_loc1_ == 3 || _loc1_ == 4)
      {
         attachMovie("largeGear", "gear" + _loc1_, getNextHighestDepth(), {_x: startingPoints[_loc1_].x, _y: startingPoints[_loc1_].y, large: true});
      }
      else
      {
         attachMovie("smallGear", "gear" + _loc1_, getNextHighestDepth(), {_x: startingPoints[_loc1_].x, _y: startingPoints[_loc1_].y, large: false});
      }
   }
   attachMovie("takeClick", "takeClick", getNextHighestDepth(), {_alpha: 0});
}
function setRotation(rot)
{
   var _loc2_ = driverGears;
   var _loc4_ = activeGears;
   len = _loc2_.length;
   for(var _loc1_ = 0; _loc1_ < 4; _loc1_++)
   {
      if(_loc1_ == 1 || _loc1_ == 3 || _loc1_ == 4 || _loc1_ == 6 || _loc1_ == 8)
      {
         _loc2_[_loc1_]._rotation = -rot;
      }
      else
      {
         _loc2_[_loc1_]._rotation = rot;
      }
   }
   _loc2_[4].clockWise = false;
   _loc2_[4].setRotation(rot);
   if(endGearEngaged)
   {
      endGear._rotation = -rot;
      if(endGear._rotation + 180 >= 340 && won == false)
      {
         won = true;
         solve();
      }
   }
}
function solve() /*: 7 */
{
   engaged = false;
   takeClick._visible = true;
   autoRotate = true;
   startAutoRotate();
   caurina.transitions.Tweener.addTween(piston1, {delay: 2, time: 3, _x: 700});
   caurina.transitions.Tweener.addTween(piston2, {delay: 2.3, time: 3, _x: 700});
   caurina.transitions.Tweener.addTween(piston3, {delay: 2.7, time: 3, _x: 700});
   caurina.transitions.Tweener.addTween(piston4, {delay: 3, time: 1.5, _x: 650, onStart: function()
   {
      autoRotate = false;
   }, onComplete: function()
   {
      _root.camera.scene.gearsCompleted();
      trace("a");
   }});
}
function startAutoRotate() /*: 6 */
{
   if(autoRotate)
   {
      caurina.transitions.Tweener.addTween(arm, {_rotation: 360, time: 3, transition: "linear", onComplete: startAutoRotate, onUpdate: function()
      {
         setRotation(this._rotation);
      }});
   }
}
function checkGears()
{
   driver5.setDriver(driver4);
   for(mc in this)
   {
      if(this[mc].axle == this.axle5)
      {
         if(this[mc].large && this[mc].driver)
         {
            endGearEngaged = true;
         }
         else
         {
            endGearEngaged = false;
         }
      }
   }
}
var startingPoints = new Array(new flash.geom.Point(519.6, 76), new flash.geom.Point(571.1, 132.9), new flash.geom.Point(512.6, 186.1), new flash.geom.Point(561, 261), new flash.geom.Point(523, 360));
var activeGears = new Array(driver5);
var driverGears = new Array(driver1, driver2, driver3, driver4, driver5);
var won = false;
var engaged = false;
var endGearEngaged = false;
var autoRotate = false;
gearPuzzle();
