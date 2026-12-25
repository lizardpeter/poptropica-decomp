package game.systems.motion
{
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import game.components.motion.MaintainRotation;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.motion.MaintainRotationNode;
   import game.systems.GameSystem;
   
   public class MaintainRotationSystem extends GameSystem
   {
      
      public function MaintainRotationSystem()
      {
         super(MaintainRotationNode,updateNode,addNode);
         super._defaultPriority = 81;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
      }
      
      public function updateNode(param1:MaintainRotationNode, param2:Number) : void
      {
         var _loc3_:DisplayObjectContainer = null;
         var _loc4_:MaintainRotation = param1.maintainRotation;
         var _loc6_:Spatial = param1.spatial;
         var _loc7_:Number = 0;
         var _loc8_:Number = 1;
         var _loc5_:Number = 1;
         if(_loc4_.parentSpatial)
         {
            _loc7_ = -_loc4_.parentSpatial.rotation;
            _loc8_ = _loc4_.parentSpatial.scaleX;
            _loc5_ = _loc4_.parentSpatial.scaleY;
         }
         else if(param1.display.container)
         {
            _loc3_ = param1.display.container;
            _loc8_ = _loc3_.scaleX;
            _loc5_ = _loc3_.scaleY;
            while(_loc3_.parent)
            {
               _loc7_ -= _loc3_.rotation;
               _loc3_ = _loc3_.parent;
               if(_loc3_.scaleX > 0)
               {
                  _loc8_ *= -1;
               }
               else if(_loc3_.scaleX < 0)
               {
                  _loc8_ *= -1;
               }
               if(_loc3_.scaleY > 0)
               {
                  _loc5_ *= -1;
               }
               else if(_loc3_.scaleY < 0)
               {
                  _loc5_ *= -1;
               }
            }
         }
         _loc7_ += param1.maintainRotation.startingRotation;
         updateLockedRotation(param1,_loc7_);
         updateFlipX(param1,_loc7_,_loc8_);
         updateFlipY(param1,_loc7_,_loc5_);
      }
      
      private function updateFlipX(param1:MaintainRotationNode, param2:Number, param3:Number) : void
      {
         var _loc4_:DisplayObjectContainer = null;
         var _loc5_:Number = NaN;
         if(param1.maintainRotation.flipX)
         {
            _loc4_ = param1.display.container;
            _loc5_ = param3;
            if(_loc5_ > 0)
            {
               param1.spatial.scaleX = -param1.maintainRotation.startingScaleX;
               if(param1.maintainRotation.lockRotation)
               {
                  param1.spatial.rotation = -param2;
               }
               param1.maintainRotation.flippedX = true;
               param1.maintainRotation.flippedX = true;
            }
            else if(_loc5_ < 0)
            {
               param1.spatial.scaleX = param1.maintainRotation.startingScaleX;
               if(param1.maintainRotation.lockRotation)
               {
                  param1.spatial.rotation = param2;
               }
               param1.maintainRotation.flippedX = false;
               param1.maintainRotation.flippedX = false;
            }
         }
      }
      
      private function updateFlipY(param1:MaintainRotationNode, param2:Number, param3:Number) : void
      {
         var _loc4_:DisplayObjectContainer = null;
         var _loc5_:Number = NaN;
         if(param1.maintainRotation.flipY)
         {
            _loc4_ = param1.display.container;
            _loc5_ = param3;
            if(_loc5_ > 0)
            {
               param1.spatial.scaleY = -param1.maintainRotation.startingScaleY;
               if(param1.maintainRotation.flippedX && param1.maintainRotation.lockRotation)
               {
                  param1.spatial.rotation = param2;
               }
               else if(param1.maintainRotation.lockRotation)
               {
                  param1.spatial.rotation = -param2;
               }
            }
            else if(_loc5_ < 0)
            {
               param1.spatial.scaleY = param1.maintainRotation.startingScaleY;
               if(param1.maintainRotation.flippedX && param1.maintainRotation.lockRotation)
               {
                  param1.spatial.rotation = -param2;
               }
               else if(param1.maintainRotation.lockRotation)
               {
                  param1.spatial.rotation = param2;
               }
            }
         }
      }
      
      private function updateLockedRotation(param1:MaintainRotationNode, param2:Number) : void
      {
         if(param1.maintainRotation.lockRotation)
         {
            param1.spatial.rotation = param2;
            if(param1.maintainRotation.limitRotation)
            {
               if(param1.spatial.rotation > param1.maintainRotation.maxAngle)
               {
                  param1.spatial.rotation = param1.maintainRotation.maxAngle;
               }
               else if(param1.spatial.rotation < param1.maintainRotation.minAngle)
               {
                  param1.spatial.rotation = param1.maintainRotation.minAngle;
               }
            }
         }
      }
      
      public function addNode(param1:MaintainRotationNode) : void
      {
      }
   }
}

