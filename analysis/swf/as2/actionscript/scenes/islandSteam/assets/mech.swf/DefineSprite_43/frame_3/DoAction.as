function rotateArm()
{
   var _loc3_;
   if(_parent._parent.inMech)
   {
      dx = _parent._xmouse - this._x;
      dy = _parent._ymouse - this._y;
      if(dx < 0)
      {
         _loc3_ = Math.atan(dy / dx);
         tr = 180 * _loc3_ / 3.141592653589793;
         if(tr > 60)
         {
            tr = 60;
         }
         else if(tr < -60)
         {
            tr = -60;
         }
      }
      this._rotation += (tr - this._rotation) / 4;
   }
}
function fireToxin()
{
   cannon._x = -43;
   cannon.onEnterFrame = function()
   {
      this._x += (this.bx - 2 - this._x) / 6;
      if(this._x <= this.bx)
      {
         delete this.onEnterFrame;
         this._x = this.bx;
      }
   };
   depth++;
   toxin = scene.toxin.attachMovie("Toxin","toxin" + depth,depth);
   var _loc2_ = 3.141592653589793 * this._rotation / 180;
   toxin._x = scene.mech._x - scene.mech.dir * gunRadius * Math.cos(_loc2_);
   toxin._y = scene.mech._y - 170 - gunRadius * Math.sin(_loc2_);
   toxin._xscale = 100 * scene.mech.dir;
   toxin._rotation = this._rotation * scene.mech.dir;
   toxin.vx = (- scene.mech.dir) * (40 * Math.cos(_loc2_));
   toxin.vy = -40 * Math.sin(_loc2_);
   toxin.life = 0;
   toxin.onEnterFrame = moveToxin;
}
function moveToxin()
{
   this._x += this.vx;
   this._y += this.vy;
   this.life++;
   if(this.life > maxLife)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
   var _loc3_;
   for(var _loc4_ in scene.enemies)
   {
      _loc3_ = scene[_loc4_];
      if(!this.dead && this.hitTest(_loc3_.hit))
      {
         if(_loc3_ == _root.camera.scene.boss && _loc3_.head._currentframe != 4)
         {
            this.vx *= -1;
            if(this._rotation >= 0)
            {
               this._rotation += (90 - this._rotation) * 2;
            }
            else
            {
               this._rotation += (-90 - this._rotation) * 2;
            }
            this.life = 0;
            this.dead = true;
         }
         else
         {
            splashToxin(_loc3_._x,_loc3_._y,5);
            _loc3_.toxinFunction();
            delete this.onEnterFrame;
            this.removeMovieClip();
         }
      }
   }
}
stop();
cannon.bx = cannon._x;
depth = 0;
tr = 0;
gunRadius = 140;
maxLife = 15;
cannon.onKeyUp = function()
{
   var _loc3_ = Key.getCode();
   if(!_root.camera.scene.char.hurting && _parent._parent.inMech && _loc3_ == 32)
   {
      fireToxin();
   }
};
Key.addListener(cannon);
onEnterFrame = rotateArm;
