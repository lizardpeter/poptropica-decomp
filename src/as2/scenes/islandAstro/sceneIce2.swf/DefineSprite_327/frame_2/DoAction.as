stop();
ground = _parent.baseGround;
this._xscale = this._yscale = Math.random() * 60 + 70;
this.onEnterFrame = function()
{
   movement();
   if(this._y < 1923)
   {
      hitTests();
   }
   if(_parent.pausedGame == false)
   {
      if(this.currentHit == _parent.topHit)
      {
         this.speed += -0.2;
      }
      else if(this.currentHit != null)
      {
         this.speed += this.currentHit.startAngle / 30;
      }
   }
   if(this._y > _parent.baseGround - 10)
   {
      this.speed = 0;
      this.vSpeed = 0;
      if(_parent.char._y > 550)
      {
         this._x = Math.random() * (_parent.rightLimit - 400) + 200;
         this._y = -50;
         ground = _parent.baseGround;
         this._xscale = this._yscale = Math.random() * 60 + 70;
      }
   }
   shape._rotation += this.speed;
};
