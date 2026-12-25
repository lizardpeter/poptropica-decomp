package game.systems.specialAbility.character
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import game.components.specialAbility.character.Follower;
   import game.nodes.specialAbility.character.FollowerNode;
   
   public class FollowerSystem extends System
   {
      
      private var _nodes:NodeList;
      
      public function FollowerSystem()
      {
         super();
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _nodes = param1.getNodeList(FollowerNode);
         super._defaultPriority = 2;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc3_:FollowerNode = null;
         var _loc4_:Follower = null;
         var _loc8_:Spatial = null;
         var _loc5_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         _loc3_ = _nodes.head;
         while(_loc3_)
         {
            _loc4_ = _loc3_.follower;
            _loc8_ = _loc3_.targetSpatial.target;
            _loc4_.t += _loc4_.speed;
            _loc5_ = _loc8_.x + _loc4_.offsetX + 50 * Math.abs(_loc8_.scaleX) / _loc8_.scaleX - _loc3_.spatial.x;
            _loc2_ = _loc8_.y + _loc4_.offsetY - 70 - _loc3_.spatial.y;
            _loc4_.accelX = _loc5_ / 80;
            _loc4_.accelY = _loc2_ / 80;
            _loc4_.velX += _loc4_.accelX;
            _loc4_.velY += _loc4_.accelY;
            _loc4_.velX *= _loc4_.damp;
            _loc4_.velY *= _loc4_.damp;
            _loc3_.spatial.x += _loc4_.velX;
            _loc3_.spatial.y += _loc4_.velY;
            _loc3_.spatial.rotation = _loc4_.velX * 3;
            _loc4_.speed = Math.sqrt(_loc4_.velX * _loc4_.velX + _loc4_.velY * _loc4_.velY) / 20 + 0.5;
            _loc6_ = Math.sqrt(_loc5_ * _loc5_ + _loc2_ * _loc2_);
            if(_loc6_ < 5)
            {
               pickTarget(_loc3_);
            }
            _loc7_ = _loc3_.spatial.x - _loc8_.x;
            if(_loc4_.flipDisabled)
            {
               return;
            }
            if(_loc7_ > 0 && _loc3_.spatial.scaleX < 0)
            {
               _loc3_.spatial.scaleX *= -1;
               if(_loc4_.flipClip != null)
               {
                  _loc4_.flipClip.scaleX = 1;
               }
               if(_loc4_.swapTimeline)
               {
                  _loc4_.swapTimeline.gotoAndStop(0);
               }
            }
            else if(_loc7_ < 0 && _loc3_.spatial.scaleX > 0)
            {
               _loc3_.spatial.scaleX *= -1;
               if(_loc4_.flipClip != null)
               {
                  _loc4_.flipClip.scaleX = -1;
               }
               if(_loc4_.swapTimeline)
               {
                  _loc4_.swapTimeline.gotoAndStop(1);
               }
            }
            _loc3_ = _loc3_.next;
         }
      }
      
      private function pickTarget(param1:FollowerNode) : void
      {
         param1.follower.offsetX = Math.random() * 40 - 20;
         param1.follower.offsetY = Math.random() * 40 - 20;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(FollowerNode);
         _nodes = null;
      }
   }
}

