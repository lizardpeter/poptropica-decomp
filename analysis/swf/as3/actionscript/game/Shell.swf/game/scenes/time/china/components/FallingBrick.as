package game.scenes.time.china.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Scene;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class FallingBrick extends Component
   {
      
      public var scene:Scene;
      
      public var hit:Entity;
      
      public var hitMotion:Motion;
      
      public var hitSpatial:Spatial;
      
      public var state:String;
      
      public var velocity:Number;
      
      public var spinSpeed:Point;
      
      public var startPos:Point;
      
      public var range:Rectangle;
      
      public var waitTime:Number;
      
      public function FallingBrick()
      {
         super();
      }
   }
}

