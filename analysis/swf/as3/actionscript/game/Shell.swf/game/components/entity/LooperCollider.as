package game.components.entity
{
   import ash.core.Component;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.components.motion.Edge;
   
   public class LooperCollider extends Component
   {
      
      public var isHit:Boolean = false;
      
      public var collisionType:String;
      
      public var hitDisplay:Display;
      
      public var hitEdge:Edge;
      
      public var hitMotion:Motion;
      
      public var hitSpatial:Spatial;
      
      public var triggerFunction:Function;
      
      public function LooperCollider(param1:Function = null)
      {
         super();
         triggerFunction = param1;
      }
   }
}

