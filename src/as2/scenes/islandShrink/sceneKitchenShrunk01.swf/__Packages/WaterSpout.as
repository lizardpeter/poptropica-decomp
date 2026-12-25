class WaterSpout extends MovieClip
{
   static var THICKNESS = 20;
   static var COLOR = 52223;
   static var ALPHA = 20;
   static var MAX_Y = 200;
   function WaterSpout()
   {
      super();
      this.onCount = 0;
      this.spouts = [];
   }
   function turnOn()
   {
      if(this.onCount++ == 0)
      {
         this.curSpout = new PointCurve(WaterSpout.MAX_Y);
         this.onEnterFrame = this.doUpdate;
      }
   }
   function turnOff()
   {
      if(--this.onCount == 0)
      {
         this.spouts.push(this.curSpout);
         this.curSpout = null;
      }
   }
   function doUpdate() /*: 7 */
   {
      for(var _loc2_ = this.spouts.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.spouts[_loc2_].doUpdate(this) == false)
         {
            this.spouts.splice(_loc2_, 1);
         }
      }
      if(this.curSpout != null)
      {
         this.curSpout.addPoint({x: -8 + 16 * Math.random(), y: 0, vx: 0, vy: 2});
         this.curSpout.doUpdate(this);
      }
      else if(this.spouts.length == 0)
      {
         delete this.onEnterFrame;
         return;
      }
      this.doDraw();
   }
   function doDraw()
   {
      this.clear();
      this.lineStyle(WaterSpout.THICKNESS, WaterSpout.COLOR, WaterSpout.ALPHA);
      this.curSpout.doDraw(this);
      for(var _loc2_ = this.spouts.length - 1; _loc2_ >= 0; _loc2_--)
      {
         this.spouts[_loc2_].doDraw(this);
      }
   }
}
