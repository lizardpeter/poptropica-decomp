function init()
{
   mag.startx = wand._x;
   mag.starty = wand._y;
   glass.onPress = mag.onPress = dragMag;
   glass.onRelease = glass.onReleaseOutside = mag.onRelease = mag.onReleaseOutside = stopDragMag;
}
function dragMag()
{
   startDrag(mag,0);
}
function stopDragMag()
{
   mag.stopDrag();
}
function sceneEnterFrame()
{
   windowFollow();
   checkFound();
}
function windowFollow()
{
   glass._x = mag._x;
   glass._y = mag._y;
   bigPicture._x = - glass._x * 2;
   bigPicture._y = - glass._y * 2;
}
function checkFound()
{
   if(sighit1.hitTest(mag._x + _root._x,mag._y + _root._y))
   {
      hit1 = true;
   }
   if(sighit2.hitTest(mag._x + _root._x,mag._y + _root._y))
   {
      hit2 = true;
   }
   if(sighit3.hitTest(mag._x + _root._x,mag._y + _root._y))
   {
      hit3 = true;
   }
   if(hit1 && hit2 && hit3)
   {
      scene.i = 0;
      scene.onEnterFrame = finish;
   }
}
function finish()
{
   windowFollow();
   var _loc3_;
   if(this.i > 10)
   {
      delete scene.onEnterFrame;
      stopDragMag();
      par.showMessage("You Found It!","The signature on the middle painting is different than the other two... obviously a forgery.","Next",cleanup);
      _loc3_ = scene.attachMovie("sigthumbs","sigthumbs",scene.getNextHighestDepth());
      _loc3_._x = _parent.stageWidth / 2;
      _loc3_._y = 350;
   }
   this.i++;
}
function cleanup()
{
   par.nextFrame();
}
stop();
var scene = this;
var par = this._parent;
var hit1 = false;
var hit2 = false;
var hit3 = false;
init();
scene.onEnterFrame = sceneEnterFrame;
