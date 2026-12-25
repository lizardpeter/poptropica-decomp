class PointsBubble extends VelocityModifier
{
   var MAX_USES;
   var mAsset;
   var mFireCooldown;
   var mPoints;
   var mUseCount;
   var mPeriod = 0;
   function PointsBubble(asset, points, maxUses)
   {
      super(asset,0,new flash.geom.Point(0,0));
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
      this.mAsset.pointsLabel.text = Number(this.mPoints * super.pointMultiplier);
      this.mPeriod = utils.Utils.getRandomNumber(0,100);
   }
   function set pointMultiplier(multiplier)
   {
      super.pointMultiplier = multiplier;
      this.mAsset.pointsLabel.text = Number(this.mPoints * multiplier);
   }
   function checkPlayerHit()
   {
      super.active = super.checkPlayerHit();
      if(super.active && this.mFireCooldown <= 0)
      {
         this.mFireCooldown = 5;
         this.mUseCount = this.mUseCount + 1;
         super.addPoints();
         this.mAsset.points.text = this.mPoints;
      }
      return Boolean(super.active);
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
