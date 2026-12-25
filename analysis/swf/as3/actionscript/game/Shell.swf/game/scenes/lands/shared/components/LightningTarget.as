package game.scenes.lands.shared.components
{
   import ash.core.Component;
   import flash.display.DisplayObjectContainer;
   
   public class LightningTarget extends Component
   {
      
      public var targetClip:DisplayObjectContainer;
      
      public var strikeTime:Number;
      
      public var _timer:Number;
      
      public var enabled:Boolean = true;
      
      public var strikeFunc:Function;
      
      public function LightningTarget(hitTarget:DisplayObjectContainer, strikeTime:Number = 0.5)
      {
         super();
         this.strikeTime = strikeTime;
         this.targetClip = hitTarget;
      }
      
      final public function resetStrikeTimer() : void
      {
         this._timer = 0;
      }
   }
}

