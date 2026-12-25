class Ring extends game3d.Entity
{
   var _currentframe;
   var _name;
   var _parent;
   var _rotation;
   var _visible;
   var _x;
   var _xscale;
   var _y;
   var bot;
   var innerR;
   var jar;
   var onEnterFrame;
   var pos;
   var top;
   var vel;
   function Ring()
   {
      super();
      this.spring = 0.5;
   }
   function doCatch(j)
   {
      this.jar = j;
      this._visible = false;
      this.onEnterFrame = this.constrain;
      var _loc3_ = this._parent;
      var _loc2_ = j.getDepth() - 50;
      while(_loc3_.getInstanceAtDepth(_loc2_) != null)
      {
         _loc2_ = _loc2_ + 1;
      }
      this.top = _loc3_.attachMovie("Hoop",this._name + "top",_loc2_);
      this.top.gotoAndStop(this._currentframe);
      this.makeMask(this.top,(- this.top._width) / 2,this.top._width / 2,(- this.top._height) / 2,0);
      _loc2_ = j.getDepth() + 50;
      while(_loc3_.getInstanceAtDepth(_loc2_) != null)
      {
         _loc2_ = _loc2_ + 1;
      }
      this.bot = _loc3_.attachMovie("Hoop",this._name + "bot",_loc2_);
      this.bot.gotoAndStop(this._currentframe);
      this.makeMask(this.bot,(- this.bot._width) / 2,this.bot._width / 2,0,this.bot._height / 2);
      this.bot._xscale = this.bot._yscale = this.top._xscale = this.top._yscale = this._xscale;
      this.bot._x = this.top._x = this._x;
      this.bot._y = this.top._y = this._y;
   }
   function makeMask(mc, x0, x1, y0, y1)
   {
      var _loc1_ = mc.createEmptyMovieClip("msk",mc.getNextHighestDepth());
      _loc1_.beginFill(0,100);
      _loc1_.moveTo(x0,y0);
      _loc1_.lineTo(x1,y0);
      _loc1_.lineTo(x1,y1);
      _loc1_.lineTo(x0,y1);
      _loc1_.endFill();
      mc.setMask(_loc1_);
   }
   function constrain()
   {
      var _loc4_ = this.jar.pos;
      this.bot._xscale = this.bot._yscale = this.top._xscale = this.top._yscale = this._xscale;
      this.bot._x = this.top._x = this._x;
      this.bot._y = this.top._y = this._y;
      this.bot._x = this.top._x = this._x;
      this.bot._y = this.top._y = this._y;
      var _loc6_ = this.pos.y - _loc4_.y;
      if(_loc6_ > this.jar.cur_max)
      {
         _loc6_ = this.jar.cur_max;
         this.pos.y = this.jar.y + _loc6_;
         this.vel.y = 0;
         this._parent.getView().showClip(this,this.pos);
         this.bot._xscale = this.bot._yscale = this.top._xscale = this.top._yscale = this._xscale;
         this.bot._x = this.top._x = this._x;
         this.bot._y = this.top._y = this._y;
         this.bot._x = this.top._x = this._x;
         this.bot._y = this.top._y = this._y;
         this.removeForce(this._parent.getGravity());
      }
      var _loc3_ = _loc4_.x - this.pos.x;
      var _loc2_ = _loc4_.z - this.pos.z;
      var _loc7_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
      var _loc5_ = this.jar.getRadius(_loc6_);
      if(_loc5_ > this.innerR)
      {
         _loc5_ = this.innerR;
      }
      if(_loc7_ < this.innerR - _loc5_)
      {
         return undefined;
      }
      if(this.vel.len() < 1)
      {
         delete this.onEnterFrame;
         this._parent.removeClip(this);
      }
      _loc3_ /= _loc7_;
      _loc2_ /= _loc7_;
      var _loc8_ = this.vel.x * _loc3_ + this.vel.z * _loc2_;
      if(_loc8_ < 0)
      {
         this.vel.x -= 1.5 * _loc8_ * _loc3_;
         this.vel.z -= 1.5 * _loc8_ * _loc2_;
      }
      this.pos.x = _loc4_.x - (this.innerR - _loc5_) * _loc3_;
      this.pos.z = _loc4_.z - (this.innerR - _loc5_) * _loc2_;
   }
   function doAlign()
   {
      this._rotation -= this._rotation / 4;
      if(Math.abs(this._rotation) <= 1)
      {
         this._rotation = 0;
         if(this.onEnterFrame == this.doAlign)
         {
            delete this.onEnterFrame;
         }
      }
   }
}
