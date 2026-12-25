package game.components.motion
{
   import ash.core.Component;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.data.motion.spring.SpringData;
   import org.osflash.signals.Signal;
   
   public class Spring extends Component
   {
      
      public var leader:Spatial;
      
      public var startPositioned:Boolean = true;
      
      public var spring:Number = 0;
      
      public var damp:Number = 0;
      
      public var offsetX:Number = 0;
      
      public var offsetY:Number = 0;
      
      public var offsetXOffset:Number = 0;
      
      public var offsetYOffset:Number = 0;
      
      public var rotateRatio:Number = 0.5;
      
      public var reachedLeader:Signal;
      
      public var threshold:int = 5;
      
      public var _velocity:Point;
      
      private var _rotateByVelocity:Boolean = false;
      
      private var _rotateByLeader:Boolean = false;
      
      public function Spring(param1:Spatial = null, param2:Number = 0.01, param3:Number = 0.95)
      {
         super();
         this.spring = param2;
         this.damp = param3;
         this.leader = param1;
         _velocity = new Point(0,0);
         reachedLeader = new Signal();
      }
      
      public function get rotateByVelocity() : Boolean
      {
         return _rotateByVelocity;
      }
      
      public function set rotateByVelocity(param1:Boolean) : void
      {
         _rotateByVelocity = param1;
         if(_rotateByVelocity)
         {
            _rotateByLeader = false;
         }
      }
      
      public function get rotateByLeader() : Boolean
      {
         return _rotateByLeader;
      }
      
      public function set rotateByLeader(param1:Boolean) : void
      {
         _rotateByLeader = param1;
         if(_rotateByLeader)
         {
            _rotateByVelocity = false;
         }
      }
      
      public function applyData(param1:SpringData) : void
      {
         this.rotateByVelocity = param1.rotateByVelocity;
         this.rotateByLeader = param1.rotateByLeader;
         this.offsetX = param1.offsetX;
         this.offsetY = param1.offsetY;
         if(param1.spring > 0)
         {
            this.spring = param1.spring;
         }
         if(param1.damp > 0)
         {
            this.damp = param1.damp;
         }
         if(param1.rotateRatio > 0)
         {
            this.rotateRatio = param1.rotateRatio;
         }
      }
   }
}

