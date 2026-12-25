class UserStroke extends Stroke
{
   var _alpha;
   var _xmouse;
   var _ymouse;
   var clear;
   var curveTo;
   var lastx;
   var lasty;
   var lineStyle;
   var moveTo;
   var onEnterFrame;
   var pts;
   var removeMovieClip;
   var segLengths;
   var totLength;
   var lineColor = 4928564;
   var lineWidth = 10;
   var lineAlpha = 100;
   function UserStroke()
   {
      super();
   }
   function doUpdate()
   {
      var _loc3_ = this._xmouse - this.lastx;
      var _loc2_ = this._ymouse - this.lasty;
      if(_loc3_ == 0 && _loc2_ == 0)
      {
         return undefined;
      }
      this.totLength += Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
      this.segLengths.push(this.totLength);
      this.lastx = this._xmouse;
      this.lasty = this._ymouse;
      this.pts.push({_x:this.lastx,_y:this.lasty});
      this.doDraw();
   }
   function doDraw()
   {
      var _loc5_ = this.pts.length;
      var _loc4_;
      var _loc2_ = this.pts[0];
      this.clear();
      this.lineStyle(this.lineWidth,this.lineColor,this.lineAlpha);
      this.moveTo(_loc4_._x,_loc4_._y);
      var _loc3_ = 1;
      while(_loc3_ < _loc5_)
      {
         _loc4_ = this.pts[_loc3_];
         this.curveTo(_loc2_._x,_loc2_._y,(_loc4_._x + _loc2_._x) / 2,(_loc4_._y + _loc2_._y) / 2);
         _loc2_ = _loc4_;
         _loc3_ = _loc3_ + 1;
      }
   }
   function doStart()
   {
      this.lastx = this._xmouse;
      this.lasty = this._ymouse;
      this.pts[0] = {_x:this.lastx,_y:this.lasty};
      this.segLengths[0] = this.totLength = 0;
      this.onEnterFrame = this.doUpdate;
   }
   function doEnd()
   {
      delete this.onEnterFrame;
   }
   function doClear()
   {
      this.clear();
      this.pts.length = 0;
      this.segLengths.length = 0;
      this.totLength = 0;
   }
   function fadeOut()
   {
      this.lineColor = 11141120;
      this.doDraw();
      this.onEnterFrame = function()
      {
         this._alpha -= 6;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      };
   }
}
