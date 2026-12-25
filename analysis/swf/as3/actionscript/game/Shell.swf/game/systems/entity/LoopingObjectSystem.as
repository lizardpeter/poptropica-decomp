package game.systems.entity
{
   import ash.core.Engine;
   import ash.core.Entity;
   import engine.components.Camera;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.components.entity.MotionMaster;
   import game.components.motion.Looper;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.hit.LooperHitNode;
   import game.systems.GameSystem;
   import org.osflash.signals.Signal;
   
   public class LoopingObjectSystem extends GameSystem
   {
      
      public var wakeSignal:Signal;
      
      private var _camera:Camera;
      
      private var _head:LooperHitNode;
      
      private var _motionMaster:MotionMaster;
      
      public function LoopingObjectSystem()
      {
         super(LooperHitNode,updateNode,nodeAdded);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 7;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _camera = group.shellApi.camera.camera;
         _head = param1.getNodeList(LooperHitNode).head as LooperHitNode;
         var _loc2_:Entity = group.shellApi.player;
         _motionMaster = _loc2_.get(MotionMaster);
         wakeSignal = new Signal(LooperHitNode);
         super.addToEngine(param1);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      private function nodeAdded(param1:LooperHitNode) : void
      {
         param1.looperHit.startMotion(param1.motion);
      }
      
      public function updateNode(param1:LooperHitNode, param2:Number) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Spatial = param1.spatial;
         var _loc4_:Looper = param1.looperHit;
         var _loc3_:Motion = param1.motion;
         if(_loc4_.linkedToTiles || _loc4_.firstLinkCheck)
         {
            if(_loc3_.velocity.x != 0)
            {
               _loc5_ = _loc4_.visualWidth ? _loc4_.visualWidth : _loc6_.width;
               if(_motionMaster)
               {
                  if(_loc3_.velocity.x != _motionMaster.velocity.x)
                  {
                     _loc3_.velocity.x = _motionMaster.velocity.x;
                  }
               }
               if(!_loc4_.isSegment)
               {
                  if(_loc3_.velocity.x > 0)
                  {
                     if(_loc3_.x > _camera.areaWidth + _loc5_)
                     {
                        wakeNext(param1);
                     }
                  }
                  else if(_loc3_.x < -_loc5_)
                  {
                     wakeNext(param1);
                  }
               }
            }
            else
            {
               _loc5_ = _loc4_.visualHeight ? _loc4_.visualHeight : _loc6_.height;
               if(_motionMaster)
               {
                  if(_loc3_.velocity.y != _motionMaster.velocity.y)
                  {
                     _loc3_.velocity.y = _motionMaster.velocity.y;
                  }
               }
               if(!_loc4_.isSegment)
               {
                  if(_loc3_.y > 0)
                  {
                     if(_loc3_.y > _camera.areaHeight + _loc5_)
                     {
                        wakeNext(param1);
                     }
                  }
                  else if(_loc3_.y < -_loc5_)
                  {
                     wakeNext(param1);
                  }
               }
            }
            if(!_loc4_.linkedToTiles)
            {
               _loc4_.firstLinkCheck = false;
            }
         }
      }
      
      private function wakeNext(param1:LooperHitNode) : void
      {
         var _loc5_:Point = null;
         var _loc4_:Number = NaN;
         var _loc3_:Looper = param1.looperHit;
         var _loc2_:LooperHitNode = param1.next;
         do
         {
            if(!_loc2_)
            {
               _loc2_ = _head;
            }
            if(_loc2_.looperHit.inactive)
            {
               _loc2_ = _loc2_.next;
            }
         }
         while(!_loc2_ || _loc2_.looperHit.inactive);
         if(_motionMaster)
         {
            _loc5_ = _motionMaster.velocity;
         }
         if(_loc2_.motion.velocity.x != 0)
         {
            _loc4_ = _loc2_.looperHit.visualWidth ? _loc2_.looperHit.visualWidth : _loc2_.spatial.width;
            if(_loc2_.motion.velocity.x > 0)
            {
               _loc2_.spatial.x = -_loc4_;
            }
            else
            {
               _loc2_.spatial.x = _camera.areaWidth + _loc4_;
            }
            if(!_loc5_)
            {
               _loc5_ = new Point(param1.motion.velocity.x,0);
            }
            _loc2_.motion.velocity.x = _loc5_.x;
         }
         else
         {
            _loc4_ = _loc2_.looperHit.visualHeight ? _loc2_.looperHit.visualHeight : _loc2_.spatial.height;
            if(_loc2_.motion.velocity.y > 0)
            {
               _loc2_.spatial.y = -_loc4_;
            }
            else
            {
               _loc2_.spatial.y = _camera.areaHeight + _loc4_;
            }
            if(!_loc5_)
            {
               _loc5_ = new Point(0,param1.motion.velocity.y);
            }
            _loc2_.motion.velocity.y = param1.motion.velocity.y;
         }
         param1.sleep.sleeping = true;
         _loc2_.sleep.sleeping = false;
         wakeSignal.dispatch(_loc2_);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(LooperHitNode);
         _head = null;
         super.removeFromEngine(param1);
      }
   }
}

