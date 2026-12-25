class mapElement.Booty extends mapElement.MapElement
{
   var isVisible;
   var mAssetLoaded;
   var mContainer;
   var mDistanceCheckTimer;
   var mValue = 0;
   var mAssetFrame = 1;
   var mTemporary = false;
   var mLifespanTimer = 0;
   var FADE_TIME = 0.2;
   var FADE_TRANSITION = "linear";
   var LIFESPAN = 310;
   var MINIMUM_PLAYER_DISTANCE = 2;
   function Booty(scope, gridPosition, asset, value, assetFrame, temporary)
   {
      super(scope,gridPosition,asset);
      if(!temporary)
      {
         MapGrid.updateNode(this,false);
      }
      else
      {
         this.display(scope);
      }
      this.mValue = value;
      this.mAssetFrame = assetFrame;
      this.mTemporary = temporary;
   }
   function destroy()
   {
      this.mContainer.onEnterFrame = null;
      super.destroy();
   }
   function display(scope)
   {
      var _loc2_ = super.displayExternalAsset(scope);
      return _loc2_;
   }
   function hide()
   {
      _global.clearTimeout(this.mDistanceCheckTimer);
      var _loc4_ = function()
      {
         super.hide();
      };
      caurina.transitions.Tweener.addTween(this.mContainer,{_alpha:0,time:this.FADE_TIME,transition:this.FADE_TRANSITION,onComplete:mx.utils.Delegate.create(this,_loc4_)});
   }
   function checkPlayerDistance()
   {
      if(!BattleMap.checkTutorialEventComplete(BattleMap.TUTORIAL_EVENT_BOOTY))
      {
         if(ShipManager.elementDistanceFromPlayer(this,this.MINIMUM_PLAYER_DISTANCE))
         {
            BattleMap.checkTutorialEvent(BattleMap.TUTORIAL_EVENT_BOOTY);
         }
         else if(this.isVisible())
         {
            this.mDistanceCheckTimer = _global.setTimeout(mx.utils.Delegate.create(this,this.checkPlayerDistance),250);
         }
      }
   }
   function update()
   {
      this.mLifespanTimer = this.mLifespanTimer + 1;
      if(this.mLifespanTimer > this.LIFESPAN)
      {
         this.mContainer.onEnterFrame = null;
         this.hide();
      }
   }
   function assetLoadComplete(clip)
   {
      clip._alpha = 0;
      clip.gotoAndStop(this.mAssetFrame);
      caurina.transitions.Tweener.addTween(clip,{_alpha:100,time:this.FADE_TIME,transition:this.FADE_TRANSITION});
      this.mAssetLoaded = true;
      if(this.mTemporary)
      {
         this.mContainer.onEnterFrame = mx.utils.Delegate.create(this,this.update);
      }
      else if(!BattleMap.checkTutorialEventComplete(BattleMap.TUTORIAL_EVENT_BOOTY))
      {
         this.mDistanceCheckTimer = _global.setTimeout(mx.utils.Delegate.create(this,this.checkPlayerDistance),250);
      }
   }
   function getValue()
   {
      return this.mValue;
   }
   function getHitClip()
   {
      return this.mContainer;
   }
   function isCollectable()
   {
      return true;
   }
   function getCollisionType()
   {
      return "nonsolid";
   }
}
