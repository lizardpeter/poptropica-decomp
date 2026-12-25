class Blimp extends MovingObject
{
   function Blimp(asset, friction, points, velocity, power) /*: 8 7 5 6 4 3 */
   {
      super(asset, friction, points, velocity, power);
      this.mPoints = 1000;
   }
   function get hit()
   {
      return this.mAsset.hit;
   }
}
