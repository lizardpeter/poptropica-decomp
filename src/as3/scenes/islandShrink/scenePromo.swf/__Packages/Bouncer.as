class Bouncer extends VelocityModifier
{
   function Bouncer(asset, power, effect) /*: 5 4 2 3 */
   {
      super(asset, power, effect);
   }
   function checkPlayerHit()
   {
      super.__set__active(super.checkPlayerHit());
      if(super.__get__active() && this.mFireCooldown <= 0)
      {
         super.__get__player().__set__position(this.mPosition);
         super.fire();
         super.addPoints();
      }
      return Boolean(super.__get__active());
   }
}
