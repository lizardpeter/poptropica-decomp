class SnowClump extends Obstacle
{
   function SnowClump()
   {
      super();
      this.maxHits = 3;
   }
   function doDrop()
   {
      Obstacle.ObjMgr.addObject(this);
      this.vy = 0;
      this.onEnterFrame = this.doFall;
   }
   function testHit(char)
   {
      if(char.hitTest(this))
      {
         if(this.onEnterFrame == this.doFall)
         {
            return ChaseNpc.DAZED;
         }
         else
         {
            return ChaseNpc.SLOWED;
         }
      }
      else
      {
         return 0;
      }
   }
   function doFall()
   {
      this._y += this.vy;
      this.vy += 1.5;
      if(this._y - this._height / 2 >= this._parent.baseGround)
      {
         delete this.onEnterFrame;
         this._y = this._parent.baseGround + this._height / 2;
      }
   }
}
