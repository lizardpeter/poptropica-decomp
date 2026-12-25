function fnInit()
{
   var _loc4_ = 0;
   var _loc2_;
   while(_loc4_ != vNumPieces)
   {
      _loc2_ = this["part" + _loc4_];
      if(!vInit)
      {
         _loc2_.onPress = fnClick;
         _loc2_.onRelease = fnRelease;
         _loc2_.startX = _loc2_._x;
         _loc2_.startY = _loc2_._y;
         _loc2_.depth = _loc2_.getDepth() + vNumPieces;
         _loc2_.swapDepths(_loc2_.depth);
      }
      else
      {
         _loc2_._x = _loc2_.startX;
         _loc2_._y = _loc2_.startY;
         _loc2_.swapDepths(_loc2_.depth);
      }
      _loc2_.snap = false;
      _loc2_.filters = [vFilter];
      _loc4_ = _loc4_ + 1;
   }
   var _loc3_;
   if(vInit)
   {
      _loc4_ = 0;
      while(_loc4_ != vHeight)
      {
         _loc3_ = 0;
         while(_loc3_ != vWidth)
         {
            vTrainMatch[_loc4_][_loc3_] = 0;
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   vInit = true;
   vAnimate = false;
}
function fnClick()
{
   var _loc5_;
   var _loc4_;
   var _loc3_;
   var _loc2_;
   if(!vDrag && !vAnimate)
   {
      vDrag = true;
      this.startDrag(false,0,0,640 - this.grid[0].length * vSpacing,480 - this.grid.length * vSpacing);
      this.swapDepths(this._parent.getNextHighestDepth());
      _loc5_ = Math.round((this._x - vLeftX) / vSpacing);
      _loc4_ = Math.round((this._y - vTopY) / vSpacing);
      if(_loc5_ > -1 && _loc5_ + this.grid[0].length <= vWidth && _loc4_ > -1 && _loc4_ + this.grid.length <= vHeight)
      {
         _loc3_ = 0;
         while(_loc3_ != this.grid.length)
         {
            _loc2_ = 0;
            while(_loc2_ != this.grid[_loc3_].length)
            {
               vTrainMatch[_loc4_ + _loc3_][_loc5_ + _loc2_] -= this.grid[_loc3_][_loc2_];
               _loc2_ = _loc2_ + 1;
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      this.filters = [vFilter];
      this.snap = false;
   }
}
function fnRelease()
{
   var _loc8_ = Math.round((this._x - vLeftX) / vSpacing);
   var _loc7_ = Math.round((this._y - vTopY) / vSpacing);
   var _loc4_;
   var _loc3_;
   var _loc9_;
   var _loc6_;
   var _loc5_;
   if(_loc8_ > -1 && _loc8_ + this.grid[0].length <= vWidth && _loc7_ > -1 && _loc7_ + this.grid.length <= vHeight)
   {
      _loc4_ = 0;
      while(_loc4_ != this.grid.length)
      {
         _loc3_ = 0;
         while(_loc3_ != this.grid[_loc4_].length)
         {
            if(this.grid[_loc4_][_loc3_] == 1 && vTrainMatch[_loc7_ + _loc4_][_loc8_ + _loc3_] == 1)
            {
               return undefined;
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      this.snap = true;
      this._x = _loc8_ * vSpacing + vLeftX;
      this._y = _loc7_ * vSpacing + vTopY;
      _loc4_ = 0;
      while(_loc4_ != this.grid.length)
      {
         _loc3_ = 0;
         while(_loc3_ != this.grid[_loc4_].length)
         {
            vTrainMatch[_loc7_ + _loc4_][_loc8_ + _loc3_] += this.grid[_loc4_][_loc3_];
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc9_ = 0;
      _loc4_ = 0;
      while(_loc4_ != vHeight)
      {
         _loc3_ = 0;
         while(_loc3_ != vWidth)
         {
            if(vTrainMatch[_loc4_][_loc3_] == vCurrentGrid[_loc4_][_loc3_])
            {
               _loc9_ = _loc9_ + 1;
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      if(_loc9_ == vTotal)
      {
         vPuzzleCount++;
         if(vPuzzleCount == 4)
         {
            trace("WIN");
            _root.camera.scene.gScene.fnAssembleProp();
            _root.closePopup();
         }
         else
         {
            if(vPuzzleCount == 2)
            {
               vWidth -= 3;
               vHeight--;
               vTotal = vWidth * vHeight;
               vLeftX += vSpacing * 2;
               vTopY += vSpacing;
               vTrainMatch.pop();
               _loc6_ = 0;
               while(_loc6_ != vHeight)
               {
                  _loc5_ = 0;
                  while(_loc5_ != 3)
                  {
                     vTrainMatch[_loc6_].pop();
                     _loc5_ = _loc5_ + 1;
                  }
                  _loc6_ = _loc6_ + 1;
               }
               vCurrentGrid = vTrainGrid2;
            }
            fnDoAnimate();
         }
      }
      this.filters = [];
      this.swapDepths(this.getDepth() - vNumPieces);
   }
   this.stopDrag();
   vDrag = false;
}
function fnDoAnimate()
{
   vAnimate = true;
   vCurrPrint = this["print" + (vPuzzleCount - 1)];
   vNextPrint = this["print" + vPuzzleCount];
   vCurrPrint.onEnterFrame = Delegate.create(this,fnAnimateOff);
   vNextPrint.onEnterFrame = Delegate.create(this,fnAnimateOn);
   vCurrPrint.accel = 2;
   vNextPrint.accel = 40;
}
function fnAnimateOff()
{
   vCurrPrint.accel += 1;
   vCurrPrint._y += vCurrPrint.accel;
   var _loc2_ = 0;
   while(_loc2_ != vNumPieces)
   {
      vPart = this["part" + _loc2_];
      if(vPart.snap)
      {
         vPart._y += vCurrPrint.accel;
      }
      _loc2_ = _loc2_ + 1;
   }
   if(vCurrPrint._y >= 480)
   {
      _loc2_ = 0;
      while(_loc2_ != vNumPieces)
      {
         vPart = this["part" + _loc2_];
         if(vPart.snap)
         {
            vPart._x = (- vPart.grid.length) * vSpacing;
            vPart._y = 240;
         }
         vPart.swapDepths(vPart.depth);
         vPart.snap = false;
         vPart.distX = vPart._x - vPart.startX;
         vPart.distY = vPart._y - vPart.startY;
         vPart.filters = [vFilter];
         _loc2_ = _loc2_ + 1;
      }
      vCurrPrint.onEnterFrame = null;
      delete vCurrPrint.onEnterFrame;
      vCounter = 0;
      bagtop.onEnterFrame = Delegate.create(this,fnAnimatePieces);
   }
}
function fnAnimateOn()
{
   vNextPrint.accel *= 0.93;
   vNextPrint._y += vNextPrint.accel;
   if(vNextPrint._y >= 0)
   {
      vNextPrint.onEnterFrame = null;
      delete vNextPrint.onEnterFrame;
   }
}
function fnAnimatePieces()
{
   vCounter++;
   var _loc3_ = (vNumFrames - vCounter) / vNumFrames;
   var _loc2_ = 0;
   while(_loc2_ != vNumPieces)
   {
      vPart = this["part" + _loc2_];
      vPart._x = vPart.startX + vPart.distX * _loc3_;
      vPart._y = vPart.startY + vPart.distY * _loc3_;
      _loc2_ = _loc2_ + 1;
   }
   if(vCounter == vNumFrames)
   {
      bagtop.onEnterFrame = null;
      delete bagtop.onEnterFrame;
      fnInit();
   }
}
var vNumPieces = 23;
var vLeftX = 214;
var vTopY = 139;
var vSpacing = 27;
var vWidth = 12;
var vHeight = 6;
var vTotal = vWidth * vHeight;
var vPuzzleCount = 1;
var vInit = false;
var vDrag = false;
var vAnimate = false;
var vFilter = new flash.filters.DropShadowFilter(5,135,0,0.25,0,0);
var vTrainMatch = [[],[],[],[],[],[]];
var vTrainGrid1 = [[0,0,1,1,1,1,0,0,1,1,1,1],[0,0,0,1,1,0,0,0,1,1,1,1],[0,0,1,1,1,1,1,1,1,1,1,1],[0,0,1,1,1,1,1,1,1,1,1,1],[0,1,1,1,1,1,1,1,1,1,1,1],[1,1,0,1,1,0,0,0,1,1,1,0]];
var vTrainGrid2 = [[1,1,1,1,1,1,1,1,1],[1,1,1,1,1,1,1,1,1],[1,1,1,1,1,1,1,1,1],[1,1,1,1,1,1,1,1,1],[0,1,1,0,0,0,1,1,0]];
var vCurrentGrid = vTrainGrid1;
var vCurrPrint;
var vNextPrint;
var vNumFrames = 31;
var vCounter = 0;
var i = 0;
while(i != vHeight)
{
   var j = 0;
   while(j != vWidth)
   {
      vTrainMatch[i].push(0);
      j++;
   }
   i++;
}
print2._y = -480;
print3._y = -480;
bagtop.swapDepths(this.getNextHighestDepth());
fnInit();
bagtop.btnClose.onRelease = function()
{
   _root.closePopup();
};
btnRestart.onRelease = function()
{
   fnInit();
};
