package game.components.motion
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Motion;
   import flash.geom.Point;
   import game.components.Emitter;
   import game.nodes.hit.LooperHitNode;
   
   public class Looper extends Component
   {
      
      private var _event:String;
      
      public var linkedToTiles:Boolean = true;
      
      public var firstLinkCheck:Boolean = true;
      
      public var visualEntity:Entity;
      
      public var inactive:Boolean = false;
      
      public var isFirst:Boolean = false;
      
      public var colliders:Vector.<Entity> = new Vector.<Entity>();
      
      public var visualWidth:Number = NaN;
      
      public var visualHeight:Number = NaN;
      
      public var velocity:Point = new Point(0,0);
      
      public var minVelocity:Point = new Point(0,0);
      
      public var maxVelocity:Point = new Point(0,0);
      
      public var acceleration:Point = new Point(0,0);
      
      public var boostAcceleration:Point = new Point(0,0);
      
      public var boostMaxVelocity:Point = new Point(0,0);
      
      public var emitters:Vector.<Emitter>;
      
      public var type:String;
      
      public var isSegment:Boolean = false;
      
      public var startX:Number;
      
      public var startY:Number;
      
      public var alwaysOn:Boolean = false;
      
      public function Looper(param1:Number = NaN, param2:Number = NaN, param3:Boolean = false, param4:Boolean = false, param5:String = null)
      {
         super();
         this.visualWidth = param2;
         this.visualHeight = visualHeight;
         this.isSegment = param3;
         this.alwaysOn = param4;
         this.type = param5;
      }
      
      public function startMotion(param1:Motion) : void
      {
         param1.velocity = this.velocity;
         param1.minVelocity = this.minVelocity;
         param1.maxVelocity = this.maxVelocity;
         param1.acceleration = this.acceleration;
      }
      
      public function toggleEvent(param1:String) : void
      {
         if(this.event == param1)
         {
            this.inactive = false;
         }
         else
         {
            this.inactive = true;
         }
      }
      
      public function stopMotion(param1:LooperHitNode) : void
      {
         var _loc2_:Motion = param1.motion;
         _loc2_.maxVelocity = new Point(0,0);
         _loc2_.acceleration = new Point(0,0);
      }
      
      public function get event() : String
      {
         return _event;
      }
      
      public function set event(param1:String) : void
      {
         if(param1)
         {
            _event = param1;
            inactive = true;
         }
      }
   }
}

