package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.geom.Point;
   import game.data.motion.time.FixedTimestep;
   import game.data.scene.hit.MovingHitData;
   import game.nodes.hit.MovingHitNode;
   
   public class MovingHitSystem extends System
   {
      
      private var _platforms:NodeList;
      
      public function MovingHitSystem()
      {
         super();
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 10;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _platforms = param1.getNodeList(MovingHitNode);
      }
      
      override public function update(param1:Number) : void
      {
         var _loc7_:MovingHitNode = null;
         var _loc6_:* = null;
         var _loc8_:Point = null;
         var _loc2_:MovingHitData = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         _loc7_ = _platforms.head;
         while(_loc7_)
         {
            _loc2_ = _loc7_.data;
            if(_loc2_ != null)
            {
               if(_loc2_.points != null)
               {
                  if(_loc2_.points.length > 0 && !_loc2_.pause)
                  {
                     _loc8_ = _loc2_.points[_loc2_.pointIndex];
                     if(_loc7_.motion.velocity.x > 0 && _loc7_.motion.x >= _loc8_.x || _loc7_.motion.velocity.x < 0 && _loc7_.motion.x < _loc8_.x)
                     {
                        _loc7_.motion.velocity.x = 0;
                        _loc7_.motion.x = _loc8_.x;
                     }
                     if(_loc7_.motion.velocity.y > 0 && _loc7_.motion.y >= _loc8_.y || _loc7_.motion.velocity.y < 0 && _loc7_.motion.y < _loc8_.y)
                     {
                        _loc7_.motion.velocity.y = 0;
                        _loc7_.motion.y = _loc8_.y;
                     }
                     if(_loc7_.motion.velocity.length < 0.1)
                     {
                        if(_loc2_.pointIndex < _loc2_.points.length - 1)
                        {
                           _loc2_.pointIndex++;
                           _loc2_.reachedPoint.dispatch();
                        }
                        else
                        {
                           if(!_loc2_.loop)
                           {
                              _loc2_.reachedFinalPoint.dispatch();
                              break;
                           }
                           _loc2_.pointIndex = 0;
                        }
                        _loc8_ = _loc2_.points[_loc2_.pointIndex];
                        _loc3_ = _loc8_.x - _loc7_.motion.x;
                        _loc4_ = _loc8_.y - _loc7_.motion.y;
                        _loc5_ = Math.atan2(_loc4_,_loc3_);
                        _loc7_.motion.velocity.x = Math.cos(_loc5_) * _loc2_.velocity;
                        _loc7_.motion.velocity.y = Math.sin(_loc5_) * _loc2_.velocity;
                     }
                  }
               }
            }
            _loc7_ = _loc7_.next;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         var _loc2_:MovingHitNode = null;
         _loc2_ = _platforms.head;
         while(_loc2_)
         {
            _loc2_.data.reachedFinalPoint.removeAll();
            _loc2_.data.reachedPoint.removeAll();
            _loc2_ = _loc2_.next;
         }
         param1.releaseNodeList(MovingHitNode);
         _platforms = null;
      }
   }
}

