package game.scenes.lands.shared.components
{
   import ash.core.Component;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   
   public class LightningStrike extends Component
   {
      
      public var sectionLength:int = 20;
      
      public var effectParent:DisplayObjectContainer;
      
      public var effectClip:Shape;
      
      public var sourceOffsetX:Number = 0;
      
      public var sourceOffsetY:Number = 0;
      
      public var outerLineWidth:Number = 8;
      
      public var outerLineAlpha:Number = 0.2;
      
      public var innerLineWidth:Number = 2;
      
      public var innerLineAlpha:Number = 1;
      
      public var lineColor:uint = 12576511;
      
      public var maxOffset:Number = this.sectionLength / 2;
      
      public var targetX:Number;
      
      public var targetY:Number;
      
      public var strike_dx:Number = 0;
      
      public var strike_dy:Number = 0;
      
      public var active:Boolean = false;
      
      public var paused:Boolean;
      
      public var sourceDisplay:Display;
      
      public function LightningStrike(source:Display, parent:DisplayObjectContainer)
      {
         super();
         this.sourceDisplay = source;
         this.effectClip = new Shape();
         this.effectClip.visible = false;
         this.effectParent = parent;
         parent.addChild(this.effectClip);
      }
      
      public function pause() : void
      {
         this.paused = true;
         this.effectClip.visible = false;
      }
      
      public function unpause() : void
      {
         this.paused = false;
      }
      
      public function start() : void
      {
         if(!this.paused)
         {
            this.effectClip.visible = true;
            this.active = true;
         }
      }
      
      public function stop() : void
      {
         this.effectClip.visible = false;
         this.effectClip.graphics.clear();
         this.active = false;
      }
      
      public function setTarget(tx:Number, ty:Number) : void
      {
         this.targetX = tx;
         this.targetY = ty;
      }
      
      public function removeClip() : void
      {
         if(this.effectClip.parent)
         {
            this.effectClip.parent.removeChild(this.effectClip);
         }
      }
   }
}

