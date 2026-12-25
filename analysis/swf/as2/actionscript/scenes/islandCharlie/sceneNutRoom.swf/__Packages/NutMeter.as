class NutMeter extends MovieClip
{
   var depthMgr;
   var nutList;
   var onEnterFrame;
   var sign;
   var vector;
   function NutMeter()
   {
      super();
      this.sign.stop();
      this.doBitmap(this.vector);
   }
   function init(dMgr)
   {
      this.nutList = [];
   }
   function checkObj(obj)
   {
      if(Math.abs(obj._x - this._x) > 50)
      {
         return undefined;
      }
      var _loc2_ = obj._y - this._y;
      if(_loc2_ <= 0 || _loc2_ > 60)
      {
         return undefined;
      }
      if(obj.isPlayer == true)
      {
      }
   }
   function showGood()
   {
      this.sign.gotoAndStop(1);
   }
   function showBad()
   {
      this.sign.gotoAndStop(2);
   }
   function suckNut(nut)
   {
      nut.swapDepths(this.depthMgr.getBackDepth());
      this.nutList.push(nut);
      if(this.onEnterFrame == null)
      {
         this.onEnterFrame = this.doSuck;
      }
   }
   function doSuck()
   {
      var _loc2_ = this.nutList.length - 1;
      while(_loc2_ >= 0)
      {
         _loc2_ = _loc2_ - 1;
      }
   }
   function doBitmap(vector)
   {
      var _loc4_ = new flash.display.BitmapData(vector._width,vector._height,true,0);
      _loc4_.draw(vector);
      var _loc2_ = this.createEmptyMovieClip("bm",this.getNextHighestDepth());
      _loc2_.attachBitmap(_loc4_,1,null,true);
      _loc2_.swapDepths(vector);
      _loc2_._x = vector._x;
      _loc2_._y = vector._y;
      vector.removeMovieClip();
      _loc2_._name = "vector";
   }
}
