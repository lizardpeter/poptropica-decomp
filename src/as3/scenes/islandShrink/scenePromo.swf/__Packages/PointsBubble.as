class PointsBubble extends VelocityModifier
{
   var mPeriod = 0;
   function PointsBubble(asset, points, maxUses) /*: 6 5 4 3 */
   {
      super(asset, 0, new flash.geom.Point(0, 0));
      if(maxUses != undefined)
      {
         this.MAX_USES = maxUses;
      }
      else
      {
         this.MAX_USES = 1;
      }
      if(points != undefined)
      {
         this.mPoints = points;
      }
      this.mAsset.pointsLabel.text = Number(this.mPoints * super.__get__pointMultiplier());
      this.mPeriod = utils.Utils.getRandomNumber(0, 100);
   }
   function set pointMultiplier(multiplier)
   {
      super.__set__pointMultiplier(multiplier);
      this.mAsset.pointsLabel.text = Number(this.mPoints * multiplier);
   }
   function checkPlayerHit()
   {
      super.__set__active(super.checkPlayerHit());
      if(super.__get__active() && this.mFireCooldown <= 0)
      {
         this.mFireCooldown = 5;
         this.mUseCount++;
         super.addPoints();
         this.mAsset.points.text = this.mPoints;
      }
      return Boolean(super.__get__active());
   }
   function update()
   {
      if(super.update())
      {
         this.mAsset._y += Math.sin(this.mPeriod) / 2;
         this.mPeriod += 0.2;
      }
   }
   function hideTransition()
   {
      this.mAsset.pointsLabel.text = "";
      super.hideTransition();
   }
}
