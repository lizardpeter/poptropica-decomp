class MovingObject extends SceneObject
{
   var mRail;
   function MovingObject(asset, friction, points, velocity, power)
   {
      super(asset,friction);
      this.mRail = new Rail(asset,points,velocity,power);
      this.mRail.updatePlayer = false;
      this.mRail.cycle = true;
      this.mRail.moveToNextPoint();
   }
   function update()
   {
      super.update();
      this.mRail.update();
   }
}
