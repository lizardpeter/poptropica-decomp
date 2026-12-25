class LanternHole extends HoleBase
{
   var _arrow;
   var _arrowOrigLoc;
   var _lantern;
   var _state;
   var _wickHit;
   var hole;
   var _arrowDx = 0;
   var _arrowDy = 0;
   function LanternHole(a)
   {
      super(a);
   }
   function init()
   {
      this._arrow = this.asset.mcArrow;
      this._arrow.hole = this;
      this._wickHit = this.asset.mcWickHit;
      this._lantern = this.asset.mcLantern;
      this.asset.btnFire.hole = this;
      this.asset.btnFire._visible = false;
      this.asset.btnFire.onRelease = function()
      {
         this.hole.fire();
      };
      this._state = "idle";
      this._arrowOrigLoc = new flash.geom.Point(this._arrow._x,this._arrow._y);
   }
   function light()
   {
      trace("[LanternHole] light");
      this._arrow.play();
      this.asset.onEnterFrame = function()
      {
         this.hole.step();
      };
   }
   function step()
   {
      var _loc5_;
      var _loc4_;
      var _loc3_;
      var _loc7_;
      var _loc6_;
      var _loc9_;
      var _loc8_;
      switch(this._state)
      {
         case "aim":
            _loc5_ = new flash.geom.Point(_root._xmouse,_root._ymouse);
            _loc4_ = new flash.geom.Point(this._arrow._x,this._arrow._y);
            if(flash.geom.Point.distance(_loc5_,_loc4_) < this.asset.btnFire._width / 2)
            {
               _loc3_ = geometry.Geometry.getDegrees(_loc5_,_loc4_);
               _loc3_ = Math.min(90,Math.max(_loc3_,-90));
               this._arrow._rotation = _loc3_;
               this._arrow.mcFlame._rotation = - _loc3_;
            }
            break;
         case "firing":
            _loc7_ = this._arrow._x + this._arrowDx;
            _loc6_ = this._arrow._y + this._arrowDy;
            this._arrow._rotation = geometry.Geometry.getDegrees(new flash.geom.Point(_loc7_,_loc6_),new flash.geom.Point(this._arrow._x,this._arrow._y));
            this._arrowDy += 1.3;
            this._arrow._x = _loc7_;
            this._arrow._y = _loc6_;
            if(!this.blocked)
            {
               _loc9_ = flash.geom.Point.distance(new flash.geom.Point(this._arrow._x,this._arrow._y),new flash.geom.Point(this._wickHit._x,this._wickHit._y));
               if(this._arrow.mcFlame.hitTest(this._wickHit))
               {
                  this._lantern.gotoAndPlay("light");
                  this.blocked = true;
               }
            }
            _loc8_ = !(this._arrow._x < -60 || this._arrow._y < 0 || this._arrow._y > 480);
            if(!_loc8_)
            {
               if(!this.blocked)
               {
                  this._state = "aim";
                  this._arrow._x = this._arrowOrigLoc.x;
                  this._arrow._y = this._arrowOrigLoc.y;
               }
               else
               {
                  this._state = "complete";
               }
            }
         default:
            return;
      }
   }
   function fire()
   {
      trace("[LanternHole] fire");
      var _loc2_;
      var _loc3_;
      if(!this.blocked)
      {
         this._state = "firing";
         _loc2_ = new flash.geom.Point(-50,0);
         this._arrow.localToGlobal(_loc2_);
         this.asset.globalToLocal(_loc2_);
         this._arrow._x = _loc2_.x;
         this._arrow._y = _loc2_.y;
         _loc3_ = new flash.geom.Point(445 - this._arrow._x,311 - this._arrow._y);
         _loc3_.normalize(30);
         this._arrowDx = _loc3_.x;
         this._arrowDy = _loc3_.y;
      }
   }
   function rattle()
   {
      this._lantern.gotoAndPlay("rattle");
   }
}
