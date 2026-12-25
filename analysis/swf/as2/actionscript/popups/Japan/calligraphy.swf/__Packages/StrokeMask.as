class StrokeMask extends MovieClip
{
   var curStroke;
   var incRate;
   var nextIndex;
   var nxtPt;
   var onEnterFrame;
   var pts;
   var t;
   var user;
   static var STROKE_COLOR = 4928564;
   static var DRAW_SPEED = 6;
   function StrokeMask()
   {
      super();
   }
   function setUser(u)
   {
      this.user = u;
   }
   function showStroke(s)
   {
      this.curStroke = s;
      this.pts = this.curStroke.getPoints();
      this.nextIndex = 1;
      this.nextPoint();
      this._x = s._x;
      this._y = s._y;
      this.setMask(s);
      this.onEnterFrame = this.doUpdate;
   }
   function nextPoint()
   {
      var _loc4_ = this.pts[this.nextIndex - 1];
      this.nxtPt = this.pts[this.nextIndex];
      var _loc3_ = this.nxtPt._x - _loc4_._x;
      var _loc2_ = this.nxtPt._y - _loc4_._y;
      this.t = 0;
      this.incRate = DRAW_SPEED / Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
   }
   function doUpdate()
   {
      this.t += this.incRate;
      if(this.t >= 1)
      {
         this.nextIndex++;
         if(this.nextIndex >= this.pts.length)
         {
            this.endStroke();
            return undefined;
         }
         this.nextPoint();
      }
      this.drawMask();
   }
   function drawMask()
   {
      var _loc3_ = this.pts[0];
      this.clear();
      this.lineStyle(18,STROKE_COLOR,100);
      this.moveTo(_loc3_._x,_loc3_._y);
      var _loc2_ = 1;
      while(_loc2_ < this.nextIndex)
      {
         _loc3_ = this.pts[_loc2_];
         this.lineTo(_loc3_._x,_loc3_._y);
         _loc2_ = _loc2_ + 1;
      }
      this.lineTo((1 - this.t) * _loc3_._x + this.t * this.nxtPt._x,(1 - this.t) * _loc3_._y + this.t * this.nxtPt._y);
   }
   function hideStroke()
   {
      this.setMask(null);
      this.curStroke._visible = true;
      this.curStroke = null;
      this.clear();
   }
   function endStroke()
   {
      this.user.maskDone();
      delete this.onEnterFrame;
   }
}
