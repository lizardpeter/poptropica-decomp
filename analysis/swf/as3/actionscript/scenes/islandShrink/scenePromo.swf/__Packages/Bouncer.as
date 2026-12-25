class Bouncer extends VelocityModifier
{
   var mFireCooldown;
   var mPosition;
   function Bouncer(asset, power, effect)
   {
      super(asset,power,effect);
   }
   function checkPlayerHit()
   {
      super.active = super.checkPlayerHit();
      if(super.active && this.mFireCooldown <= 0)
      {
         super.player.position = this.mPosition;
         super.fire();
         super.addPoints();
      }
      return Boolean(super.active);
   }
}
