function prepareFiles()
{
   var _loc3_ = undefined;
   for(var _loc4_ = 0; _loc4_ < gFiles.length; _loc4_++)
   {
      _loc3_ = gFiles[_loc4_];
      _loc3_.savedRotation = _loc3_._rotation;
      _loc3_.savedX = _loc3_._x;
      _loc3_.savedY = _loc3_._y;
      _loc3_._x = gFolder._x;
      _loc3_._y = gFolder._y;
      _loc3_._rotation = gFolder._rotation;
      _loc3_._xscale = _loc3_._yscale = 0;
      if(_root.char.avatar.checkEvent("Ghost_caughtGhost_" + _loc3_._name, "Ghost"))
      {
         _loc3_.attachMovie("redX", "redX", _loc3_.getNextHighestDepth());
      }
      _loc3_.onRollOver = Delegate.create(this, fileRollOver, _loc3_);
      _loc3_.onRollOut = Delegate.create(this, fileRollOut, _loc3_);
   }
   setTimeout(Delegate.create(this, showFiles), 500);
}
function showFiles() /*: 11 */
{
   var _loc2_ = undefined;
   var _loc4_ = 0;
   for(var _loc3_ = 0; _loc3_ < gFiles.length; _loc3_++)
   {
      _loc2_ = gFiles[_loc3_];
      com.greensock.TweenLite.to(_loc2_, 0.5, {delay: _loc4_, _xscale: 100, _yscale: 100, _x: _loc2_.savedX, _y: _loc2_.savedY, _rotation: _loc2_.savedRotation + 360});
      _loc4_ += 0.15;
   }
   setTimeout(Delegate.create(this, unlock), 1250);
}
function fileRollOver(file) /*: 9 2 */
{
   if(!file.lock && !file.zoomed)
   {
      reset();
      file.swapDepths(this.getNextHighestDepth());
      file.zoomed = true;
      file.lock = true;
      com.greensock.TweenLite.to(file, 0.4, {_xscale: 140, _yscale: 140, _rotation: 0, _x: 320, _y: 240, onComplete: Delegate.create(this, unlockFile, file)});
   }
}
function reset() /*: 10 */
{
   var _loc2_ = undefined;
   for(var _loc3_ = 0; _loc3_ < gFiles.length; _loc3_++)
   {
      _loc2_ = gFiles[_loc3_];
      if(_loc2_.zoomed)
      {
         _loc2_.lock = true;
         _loc2_.zoomed = false;
         com.greensock.TweenLite.to(_loc2_, 0.25, {_xscale: 100, _yscale: 100, _rotation: _loc2_.savedRotation, _x: _loc2_.savedX, _y: _loc2_.savedY, onComplete: Delegate.create(this, unlockFile, _loc2_)});
      }
   }
}
function unlockFile(file)
{
   file.lock = false;
}
var gFiles = [Carrot, Trade, Steam, Shrink, West];
var gFolder = folder;
var gLso = SharedObject.getLocal("Char", "/");
var gFound = gLso.data.ghostPromo_found;
prepareFiles();
