class Sinker
{
   var char;
   var charMask;
   var endFunc;
   var masked;
   var npc;
   function Sinker(theNpc, mClip)
   {
      this.npc = theNpc;
      this.char = this.npc.getClip();
      this.masked = mClip;
      this.makeMask();
   }
   function sink(func)
   {
      this.drawMask();
      this.masked._x = this.charMask._x - this.masked._width / 2;
      this.masked._y = this.charMask._y - this.masked._height;
      this.endFunc = func;
      this.charMask.onEnterFrame = mx.utils.Delegate.create(this,this.doSink);
   }
   function rise(func)
   {
      this.drawMask();
      this.endFunc = func;
      this.charMask.onEnterFrame = mx.utils.Delegate.create(this,this.doRise);
      this.masked._x = this.charMask._x - this.masked._width / 2;
      this.masked._y = this.charMask._y;
   }
   function doSink()
   {
      var _loc2_ = this.charMask._y - this.masked._y;
      if(Math.abs(_loc2_) < 8)
      {
         delete this.charMask.onEnterFrame;
         this.sinkDone();
      }
      else
      {
         this.masked._y += _loc2_ / 12;
      }
   }
   function doRise()
   {
      var _loc2_ = this.charMask._y - this.masked._height - this.masked._y;
      if(Math.abs(_loc2_) < 8)
      {
         this.masked._y = this.charMask._y - this.masked._height;
         delete this.charMask.onEnterFrame;
         this.riseDone();
      }
      else
      {
         this.masked._y += _loc2_ / 12;
      }
   }
   function sinkDone()
   {
      this.masked.setMask(null);
      this.charMask._visible = false;
      this.endFunc(this.npc);
   }
   function riseDone()
   {
      this.masked.setMask(null);
      this.charMask._visible = false;
      this.endFunc(this.npc);
   }
   function doDelete()
   {
      this.masked.setMask(null);
      this.charMask.removeMovieClip();
      delete this.endFunc;
   }
   function drawMask()
   {
      var _loc2_ = this.charMask;
      _loc2_.clear();
      _loc2_._x = this.char._x;
      _loc2_._y = this.char._y;
      var _loc3_ = 1.1 * this.masked._width / 2;
      var _loc4_ = 1.1 * this.masked._height;
      var _loc5_ = new flash.geom.Matrix();
      _loc5_.createGradientBox(2 * _loc3_,_loc4_,1.5707963267948966,- _loc3_,- _loc4_);
      _loc2_.beginGradientFill("linear",[0,0],[100,0],[0,200],_loc5_);
      _loc2_.moveTo(- _loc3_,- _loc4_);
      _loc2_.lineTo(_loc3_,- _loc4_);
      _loc2_.lineTo(_loc3_,0);
      _loc2_.lineTo(- _loc3_,0);
      _loc2_.endFill();
      this.charMask = _loc2_;
      this.masked.setMask(_loc2_);
   }
   function makeMask()
   {
      this.charMask = this.masked._parent.createEmptyMovieClip(this.masked._name + "msk",this.masked._parent.getNextHighestDepth());
   }
}
