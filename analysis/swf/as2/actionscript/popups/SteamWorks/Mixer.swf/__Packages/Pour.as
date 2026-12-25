class Pour extends MovieClip
{
   var col;
   var hitTarget;
   var isOn;
   var lastPt;
   var myID;
   var onEnterFrame;
   var pts;
   var timer;
   static var Y_MAX = 500;
   function Pour()
   {
      super();
   }
   function init(id, mc, c)
   {
      this.pts = [{x:0,y:0,vy:0}];
      this.lastPt = this.pts[0];
      this.isOn = true;
      this.timer = 0;
      this.myID = id;
      this.hitTarget = mc;
      this.col = c;
      this.onEnterFrame = this.updatePts;
   }
   function testHit()
   {
      var _loc3_;
      var _loc2_ = this.pts.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.pts[_loc2_];
         if(this.hitTarget.hitTest(this._x + _loc3_.x + com.poptropica.models.PopModelConst.gameplayX,this._y + _loc3_.y + com.poptropica.models.PopModelConst.gameplayY,false) == true)
         {
            this.lastPt = _loc3_;
            this.pts.splice(_loc2_,this.pts.length - _loc2_);
            this._parent.doHit(this.myID);
         }
         _loc2_ = _loc2_ - 1;
      }
      if(this.hitTarget.hitTest(this.lastPt.x + com.poptropica.models.PopModelConst.gameplayX,this.lastPt.y + com.poptropica.models.PopModelConst.gameplayY,true) == true)
      {
         this._parent.doHit(this.myID);
      }
   }
   function updatePts()
   {
      if(this.isOn == true && ++this.timer % 2 == 0)
      {
         this.pts.unshift({x:-5 + 5 * Math.random(),y:0,vy:0});
      }
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < this.pts.length)
      {
         _loc3_ = this.pts[_loc2_];
         _loc3_.y += _loc3_.vy;
         _loc3_.vy += 0.5;
         _loc2_ = _loc2_ + 1;
      }
      _loc3_ = this.pts[this.pts.length - 1];
      if(_loc3_.y >= Y_MAX)
      {
         this.lastPt = _loc3_;
         this.pts.pop();
         if(this.pts.length == 0)
         {
            this.removeMovieClip();
            return undefined;
         }
      }
      this.testHit();
      this.doCurve();
   }
   function doCurve()
   {
      this.clear();
      this.lineStyle(10,this.col,80);
      var _loc2_ = this.pts[0];
      var _loc4_;
      this.moveTo(_loc2_.x,_loc2_.y);
      var _loc3_ = 1;
      while(_loc3_ < this.pts.length)
      {
         _loc4_ = this.pts[_loc3_];
         this.curveTo(_loc2_.x,_loc2_.y,(_loc4_.x + _loc2_.x) / 2,(_loc4_.y + _loc2_.y) / 2);
         _loc2_ = _loc4_;
         _loc3_ = _loc3_ + 1;
      }
      if(this.pts.length > 1)
      {
         this.curveTo(_loc2_.x,_loc2_.y,this.lastPt.x,this.lastPt.y);
      }
   }
   function turnOff()
   {
      this.isOn = false;
   }
}
