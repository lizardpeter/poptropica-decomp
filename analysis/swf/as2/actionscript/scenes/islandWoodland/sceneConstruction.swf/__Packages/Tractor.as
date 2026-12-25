class Tractor extends MovieClip
{
   var curState;
   var lever;
   var onEnterFrame;
   var scoop;
   static var DEG_PER_RAD = 57.29577951308232;
   static var RAD_PER_DEG = 0.017453292519943295;
   static var RAISED = 1;
   static var LOWERED = 2;
   function Tractor()
   {
      super();
      var _loc4_ = new flash.display.BitmapData(this.scoop._width,this.scoop._height,true,0);
      _loc4_.draw(this.scoop);
      var _loc3_ = this.createEmptyMovieClip("bm_hold",1);
      _loc3_._x = (- _loc4_.width) / 2;
      _loc3_._y = (- _loc4_.height) / 2;
      _loc3_.attachBitmap(_loc4_,1,null,true);
      _loc3_._x = this.scoop._x;
      _loc3_._y = this.scoop._y;
      _loc3_.swapDepths(this.scoop);
      this.scoop.removeMovieClip();
      _loc3_._name = "scoop";
      this.curState = 1;
   }
   function init(myLever)
   {
      this.lever = myLever;
      myLever._xscale = -100;
      myLever.init(-30,30,this);
   }
   function startTurn()
   {
      delete this.onEnterFrame;
   }
   function turnDone()
   {
      if(this.lever.isDown == true)
      {
         this.onEnterFrame = this.doRaise;
      }
      else
      {
         this.onEnterFrame = this.doLower;
      }
   }
   function doRaise()
   {
      this._rotation += 1;
      if(this._rotation >= 30)
      {
         delete this.onEnterFrame;
         this.curState = RAISED;
      }
   }
   function doLower()
   {
      this._rotation -= 1;
      if(this._rotation <= 0)
      {
         delete this.onEnterFrame;
         this.curState = LOWERED;
      }
   }
}
