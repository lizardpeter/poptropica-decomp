package game.components.motion
{
   import ash.core.Component;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import game.nodes.motion.MotionWrapNode;
   
   public class MotionWrap extends Component
   {
      
      public var x:Number = 0;
      
      public var y:Number = 0;
      
      public var autoStart:Boolean = false;
      
      public var motionRate:Number = 1;
      
      public var subGroup:String = null;
      
      public var active:Boolean = false;
      
      public var isFirst:Boolean = false;
      
      public var isLast:Boolean = false;
      
      public var align:Boolean = true;
      
      public var reposition:Boolean = false;
      
      public var previousLayerOffsetX:Number = 0;
      
      public var previousLayerOffsetY:Number = 0;
      
      public var previousMotion:Motion;
      
      public var previousSpatial:Spatial;
      
      public var nextLayerOffsetX:Number = 0;
      
      public var nextLayerOffsetY:Number = 0;
      
      public var nextMotion:Motion;
      
      public var nextSpatial:Spatial;
      
      public var velocity:Point = new Point(0,0);
      
      public var minVelocity:Point = new Point(0,0);
      
      public var maxVelocity:Point = new Point(Infinity,Infinity);
      
      public var acceleration:Point = new Point(0,0);
      
      public var axis:String;
      
      public const X_AXIS:String = "x";
      
      public const Y_AXIS:String = "y";
      
      public function MotionWrap(param1:DisplayObject, param2:Boolean, param3:String, param4:Number = 1, param5:Boolean = false)
      {
         super();
         this.x = param1.x;
         this.y = param1.y;
         this.align = param2;
         this.subGroup = param3;
         this.motionRate = param4;
         this.autoStart = param5;
      }
      
      public function createMotion(param1:MotionWrapNode) : void
      {
         var _loc2_:Motion = param1.motion;
         var _loc3_:MotionWrap = param1.motionWrap;
         if(!_loc3_.autoStart)
         {
            _loc2_.pause = true;
         }
         _loc2_.velocity = _loc3_.velocity;
         _loc2_.minVelocity = _loc3_.minVelocity;
         _loc2_.maxVelocity = _loc3_.maxVelocity;
         _loc2_.acceleration = _loc3_.acceleration;
         if(_loc2_.velocity.x != 0)
         {
            this.axis = "x";
         }
         else
         {
            this.axis = "y";
         }
      }
      
      public function startMotion(param1:MotionWrapNode) : void
      {
         var _loc2_:Motion = param1.motion;
         _loc2_.pause = false;
         var _loc3_:MotionWrap = param1.motionWrap;
         _loc2_.velocity = _loc3_.velocity;
         _loc2_.minVelocity = _loc3_.minVelocity;
         _loc2_.maxVelocity = _loc3_.maxVelocity;
         _loc2_.acceleration = _loc3_.acceleration;
      }
      
      public function stopMotion(param1:MotionWrapNode) : void
      {
         var _loc2_:Motion = param1.motion;
         _loc2_.velocity = new Point(0,0);
         _loc2_.minVelocity = new Point(0,0);
         _loc2_.maxVelocity = new Point(0,0);
         _loc2_.acceleration = new Point(0,0);
      }
   }
}

