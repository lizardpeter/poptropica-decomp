package game.scenes.time.everest3.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.geom.Point;
   
   public class FallingIcicle extends Component
   {
      
      public var hit:Entity;
      
      public var state:String;
      
      public var velocity:Number;
      
      public var range:Point;
      
      public var waitTime:Number;
      
      public var snowballs:Array;
      
      public function FallingIcicle()
      {
         super();
      }
   }
}

