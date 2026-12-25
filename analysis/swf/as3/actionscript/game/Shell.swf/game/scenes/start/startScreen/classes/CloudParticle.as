package game.scenes.start.startScreen.classes
{
   import flash.display.Shape;
   
   public class CloudParticle
   {
      
      public var shape:Shape;
      
      public var lifetime:Number;
      
      public var lifetimeStart:Number;
      
      public var velocityY:Number;
      
      public function CloudParticle(shape:Shape, lifetime:Number, velocityY:Number)
      {
         super();
         this.shape = shape;
         this.lifetime = lifetime;
         this.lifetimeStart = lifetime;
         this.velocityY = velocityY;
      }
   }
}

