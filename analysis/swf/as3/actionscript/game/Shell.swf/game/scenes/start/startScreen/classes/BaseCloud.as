package game.scenes.start.startScreen.classes
{
   import flash.display.Shape;
   
   public class BaseCloud
   {
      
      public var shape:Shape;
      
      public var centerY:Number;
      
      public var time:Number;
      
      public function BaseCloud(shape:Shape, centerY:Number = 0, time:Number = 0)
      {
         super();
         this.shape = shape;
         this.centerY = centerY;
         this.time = time;
      }
   }
}

