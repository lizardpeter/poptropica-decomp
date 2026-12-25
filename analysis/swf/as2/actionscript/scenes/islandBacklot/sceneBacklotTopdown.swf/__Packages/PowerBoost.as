class PowerBoost
{
   var cart;
   var glow;
   var onBonusEnd;
   var timer;
   var type = 3;
   function PowerBoost()
   {
      this.timer = 310;
   }
   function reset()
   {
      this.timer = 310;
   }
   function update()
   {
      if(this.timer-- > 0)
      {
         if(this.glow.blurX < 8)
         {
            this.glow.blurX = this.glow.blurY += 0.2;
            this.glow.alpha += 0.01;
            this.cart.getClip().filters = [this.glow];
         }
      }
      else
      {
         this.glow.blurX = this.glow.blurY -= 0.2;
         this.glow.alpha -= 0.01;
         if(this.glow.blurX <= 0)
         {
            delete this.glow;
            this.cart.getClip().filters = [];
            return true;
         }
         this.cart.getClip().filters = [this.glow];
      }
      return false;
   }
   function applyPower(g)
   {
      this.cart = g;
      var _loc2_ = g.getClip();
      this.glow = new flash.filters.GlowFilter(4055598,0.1,1,1,3,3,false,false);
      _loc2_.filters = [this.glow];
   }
   function undoPower(g)
   {
      this.onBonusEnd();
   }
}
