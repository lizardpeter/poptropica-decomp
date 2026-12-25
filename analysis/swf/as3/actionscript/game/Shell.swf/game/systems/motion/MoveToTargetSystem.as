package game.systems.motion
{
   import ash.core.NodeList;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.components.motion.MotionControlBase;
   import game.nodes.motion.MoveToTargetNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   
   public class MoveToTargetSystem extends GameSystem
   {
      
      public function MoveToTargetSystem(param1:Number, param2:Number)
      {
         super(MoveToTargetNode,updateNode,nodeAdded);
         super._defaultPriority = 7;
      }
      
      private function updateNode(param1:MoveToTargetNode, param2:Number) : void
      {
         var _loc14_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc8_:Motion = param1.motion;
         var _loc17_:Spatial = param1.spatial;
         var _loc11_:Number = param1.motionTarget.targetDeltaX;
         var _loc13_:Number = param1.motionTarget.targetDeltaY;
         if(param1.motionControlBase.accelerate && !isNaN(_loc11_) && !isNaN(_loc13_))
         {
            if(param1.motionControlBase.freeMovement)
            {
               _loc14_ = Math.sqrt(_loc11_ * _loc11_ + _loc13_ * _loc13_);
               if(_loc14_ > param1.motionControlBase.minDistance)
               {
                  _loc18_ = _loc14_ / param1.motionControlBase.moveFactor;
                  _loc18_ = Math.min(_loc18_,1);
                  if(param1.motionControlBase.rotationDeterminesAcceleration && !isNaN(param1.motion.rotation))
                  {
                     _loc15_ = GeomUtils.degreeToRadian(param1.motion.rotation);
                  }
                  else
                  {
                     _loc15_ = Math.atan2(_loc13_,_loc11_);
                  }
                  _loc3_ = Math.cos(_loc15_);
                  _loc12_ = Math.sin(_loc15_);
                  _loc8_.acceleration.x = _loc3_ * param1.motionControlBase.acceleration * _loc18_;
                  _loc8_.acceleration.y = _loc12_ * param1.motionControlBase.acceleration * _loc18_;
                  if(param1.motionControlBase.maxVelocityByTargetDistance != 0)
                  {
                     if(_loc18_ != 1)
                     {
                        _loc16_ = param1.motionControlBase.maxVelocityByTargetDistance * Math.abs(_loc18_);
                        if(param1.motion.velocity.length > _loc16_)
                        {
                           _loc8_.velocity.x = _loc3_ * _loc16_;
                           _loc8_.velocity.y = _loc12_ * _loc16_;
                        }
                     }
                  }
               }
               else
               {
                  moveX(param1,0);
                  moveY(param1,0);
               }
            }
            else
            {
               _loc6_ = 0;
               _loc5_ = 0;
               _loc4_ = param1.motionControlBase.minDistanceX;
               _loc7_ = param1.motionControlBase.minDistanceY;
               _loc10_ = param1.motionControlBase.moveFactorX;
               _loc9_ = param1.motionControlBase.moveFactorY;
               if(param1.motionControlBase.lockAxis != "X")
               {
                  if(_loc11_ > _loc4_)
                  {
                     _loc6_ = Math.min(_loc11_ / _loc10_,1);
                  }
                  else if(_loc11_ < -_loc4_)
                  {
                     _loc6_ = Math.max(_loc11_ / _loc10_,-1);
                  }
               }
               if(param1.motionControlBase.lockAxis != "Y")
               {
                  if(_loc13_ > _loc7_)
                  {
                     _loc5_ = Math.min(_loc13_ / _loc9_,1);
                  }
                  else if(_loc13_ < -_loc7_)
                  {
                     _loc5_ = Math.max(_loc13_ / _loc9_,-1);
                  }
               }
               moveX(param1,_loc6_);
               moveY(param1,_loc5_);
            }
         }
         else
         {
            moveX(param1,0);
            moveY(param1,0);
         }
      }
      
      private function moveX(param1:MoveToTargetNode, param2:Number) : void
      {
         param1.motion.acceleration.x = param2 * param1.motionControlBase.acceleration;
      }
      
      private function moveY(param1:MoveToTargetNode, param2:Number) : void
      {
         param1.motion.acceleration.y = param2 * param1.motionControlBase.acceleration;
      }
      
      private function nodeAdded(param1:MoveToTargetNode) : void
      {
         var _loc2_:Number = super.group.shellApi.viewportHeight;
         if(super.group.shellApi.viewportWidth < _loc2_)
         {
            _loc2_ = super.group.shellApi.viewportWidth;
         }
         var _loc3_:MotionControlBase = param1.motionControlBase;
         _loc3_.minDistance = _loc2_ * _loc3_.minDistanceMultiplier;
         _loc3_.minDistanceX = _loc2_ * _loc3_.minDistanceMultiplier;
         _loc3_.minDistanceY = _loc2_ * _loc3_.minDistanceMultiplier;
         _loc3_.moveFactor = _loc2_ * _loc3_.moveFactorMultiplier;
         _loc3_.moveFactorX = _loc2_ * _loc3_.moveFactorMultiplier;
         _loc3_.moveFactorY = _loc2_ * _loc3_.moveFactorMultiplier;
      }
      
      public function updateViewport(param1:Number, param2:Number) : void
      {
         var _loc3_:MoveToTargetNode = null;
         var _loc4_:NodeList = super.systemManager.getNodeList(MoveToTargetNode);
         _loc3_ = _loc4_.head;
         while(_loc3_)
         {
            nodeAdded(_loc3_);
            _loc3_ = _loc3_.next;
         }
      }
   }
}

