class MovingObject extends SceneObject
{
   function MovingObject(asset, friction, points, velocity, power) /*: 8 3 6 7 5 4 */
   {
      super(asset, friction);
      this.mRail = new Rail(asset, points, velocity, power);
      this.mRail.__set__updatePlayer(false);
      this.mRail.__set__cycle(true);
      this.mRail.moveToNextPoint();
   }
   function update()
   {
      super.update();
      this.mRail.update();
   }
}
