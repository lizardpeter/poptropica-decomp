package game.data.animation.procedural
{
   import flash.display.DisplayObjectContainer;
   
   public class PerspectiveAnimationLayerData
   {
      
      public var displayObject:DisplayObjectContainer;
      
      public var property:String;
      
      public var offset:Number = 0;
      
      public var multiplier:Number = 1;
      
      public var operation:Function;
      
      public var operationAbs:Boolean = false;
      
      public var id:String;
      
      public function PerspectiveAnimationLayerData()
      {
         super();
      }
   }
}

