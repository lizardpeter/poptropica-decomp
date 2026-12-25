class Blimp extends MovingObject
{
   var mAsset;
   var mPoints;
   function Blimp(asset, friction, points, velocity, power)
   {
      super(asset,friction,points,velocity,power);
      this.mPoints = 1000;
   }
   function get hit()
   {
      return this.mAsset.hit;
   }
}
