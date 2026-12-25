package game.systems.entity.character
{
   import ash.core.Engine;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.components.entity.character.CharacterWander;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.Walk;
   import game.nodes.entity.character.CharacterWanderNode;
   import game.systems.GameSystem;
   import game.util.CharUtils;
   import game.util.MotionUtils;
   import game.util.Utils;
   
   public class CharacterWanderSystem extends GameSystem
   {
      
      public function CharacterWanderSystem()
      {
         super(CharacterWanderNode,updateNode,nodeAdded);
      }
      
      private function updateNode(param1:CharacterWanderNode, param2:Number) : void
      {
         var _loc3_:CharacterWander = param1.characterWander;
         if(_loc3_.pause)
         {
            if(_loc3_.state != "paused")
            {
               halt(param1,"paused");
            }
         }
         else if(_loc3_.state == "paused")
         {
            _loc3_.state = "wait";
         }
         if(_loc3_.state != "paused")
         {
            switch(_loc3_.state)
            {
               case "wait":
                  wait(param1,param2);
                  break;
               case "startMove":
                  startMove(param1);
                  break;
               case "move":
                  move(param1);
            }
         }
      }
      
      private function wait(param1:CharacterWanderNode, param2:Number) : void
      {
         var _loc3_:CharacterWander = param1.characterWander;
         if(_loc3_.remainingWaitTime > 0)
         {
            _loc3_.remainingWaitTime -= param2;
         }
         else
         {
            _loc3_.remainingWaitTime = 0;
            _loc3_.state = "startMove";
         }
      }
      
      private function startMove(param1:CharacterWanderNode) : void
      {
         var _loc4_:Motion = param1.motion;
         var _loc6_:Spatial = param1.spatial;
         var _loc5_:CharacterWander = param1.characterWander;
         var _loc3_:Number = 0;
         var _loc2_:Number = 0;
         if(_loc5_.rangeX > 0)
         {
            _loc5_._targetX = _loc5_._initX + Utils.randNumInRange(-_loc5_.rangeX,_loc5_.rangeX);
            if(_loc5_._targetX > _loc6_.x)
            {
               _loc3_ = _loc5_.acceleration;
               _loc6_.scaleX = -_loc6_.scale;
            }
            else if(_loc5_._targetX < _loc6_.x)
            {
               _loc3_ = -_loc5_.acceleration;
               _loc6_.scaleX = _loc6_.scale;
            }
         }
         if(_loc5_.rangeY > 0)
         {
            _loc5_._targetY = _loc5_._initY + Utils.randNumInRange(-_loc5_.rangeY,_loc5_.rangeY);
            if(_loc5_._targetY > _loc6_.y)
            {
               _loc2_ = _loc5_.acceleration;
            }
            else if(_loc5_._targetY < _loc6_.y)
            {
               _loc2_ = -_loc5_.acceleration;
            }
         }
         _loc4_.acceleration.x = _loc3_;
         _loc4_.acceleration.y = _loc2_;
         _loc5_.state = "move";
         CharUtils.setAnim(param1.entity,Walk,false);
      }
      
      private function move(param1:CharacterWanderNode) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:CharacterWander = param1.characterWander;
         if(_loc2_.rangeX > 0)
         {
            if(param1.motion.velocity.x > 0 && param1.spatial.x > _loc2_._targetX || param1.motion.velocity.x < 0 && param1.spatial.x < _loc2_._targetX)
            {
               _loc3_ = true;
            }
         }
         if(_loc2_.rangeY > 0)
         {
            if(param1.motion.velocity.y > 0 && param1.spatial.y > _loc2_._targetY || param1.motion.velocity.y < 0 && param1.spatial.y < _loc2_._targetY)
            {
               _loc3_ = true;
            }
         }
         if(_loc3_)
         {
            halt(param1,"wait");
         }
      }
      
      private function halt(param1:CharacterWanderNode, param2:String) : void
      {
         var _loc3_:CharacterWander = param1.characterWander;
         MotionUtils.zeroMotion(param1.entity);
         _loc3_.state = param2;
         if(param2 == "wait")
         {
            _loc3_.remainingWaitTime = Utils.randNumInRange(_loc3_.minTimeToWait,_loc3_.maxTimeToWait);
         }
         CharUtils.setAnim(param1.entity,Stand,false);
      }
      
      private function nodeAdded(param1:CharacterWanderNode) : void
      {
         var _loc2_:CharacterWander = param1.characterWander;
         _loc2_._initX = param1.spatial.x;
         _loc2_._initY = param1.spatial.y;
         _loc2_.state = "wait";
         _loc2_.remainingWaitTime = Utils.randNumInRange(_loc2_.minTimeToWait,_loc2_.maxTimeToWait);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(CharacterWanderNode);
         super.removeFromEngine(param1);
      }
   }
}

