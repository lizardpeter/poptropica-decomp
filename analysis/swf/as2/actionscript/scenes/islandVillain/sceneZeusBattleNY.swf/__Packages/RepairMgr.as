class RepairMgr
{
   var curState;
   var scene;
   var timer;
   var totem;
   var zeus;
   function RepairMgr(u, s, totems)
   {
      this.zeus = u;
      this.scene = s;
      var _loc4_ = totems.length;
      var _loc5_ = Math.floor(Math.random() * _loc4_);
      var _loc2_ = _loc5_;
      do
      {
         if(totems[_loc2_].life < 100)
         {
            this.totem = totems[_loc2_];
            break;
         }
         _loc2_ = (_loc2_ + 1) % _loc4_;
      }
      while(_loc2_ != _loc5_);
      this.timer = 0;
      this.curState = 1;
      if(this.totem._x > this.zeus._x)
      {
         this.zeus.moveTo(this.totem._x - this.totem._width / 2,this.totem._y + this.zeus._height / 2,mx.utils.Delegate.create(this,this.moveDone));
      }
      else
      {
         this.zeus.moveTo(this.totem._x + this.totem._width / 2,this.totem._y + this.zeus._height / 2,mx.utils.Delegate.create(this,this.moveDone));
      }
   }
   function doUpdate()
   {
      if(this.curState == 1)
      {
         return undefined;
      }
      if(++this.timer > 94)
      {
         this.zeus.powerDone(true);
         return undefined;
      }
      if(this.curState == 2)
      {
         if(this.zeus.isHittable())
         {
            if(this.timer % 6 == 0)
            {
               this.totem.doRepair(1.5);
               if(this.totem.life >= 100)
               {
                  this.zeus.powerDone(true);
               }
            }
         }
         else
         {
            this.curState = 3;
         }
      }
      else
      {
         this.curState = 2;
         this.zeus.myChar.avatar.gotoAndPlay("hammer");
      }
   }
   function moveDone()
   {
      this.zeus.doWait(-1);
      if(this.totem._x > this.zeus._x)
      {
         this.zeus.setFacing(1);
      }
      else
      {
         this.zeus.setFacing(-1);
      }
      this.curState = 2;
      this.zeus.myChar.avatar.gotoAndPlay("hammer");
   }
}
