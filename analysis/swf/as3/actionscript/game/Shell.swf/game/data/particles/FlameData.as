package game.data.particles
{
   import flash.display.Sprite;
   
   public class FlameData
   {
      
      public var sprite:Sprite;
      
      public var isShrinking:Boolean;
      
      public var targetScale:Number;
      
      public var velocityY:Number;
      
      public function FlameData(param1:Sprite)
      {
         super();
         this.sprite = param1;
         this.reset();
      }
      
      public function reset() : void
      {
         this.isShrinking = false;
         this.targetScale = Math.random() * 0.5 + 1.5;
         this.velocityY = 0;
      }
      
      public function destroy() : void
      {
      }
   }
}

