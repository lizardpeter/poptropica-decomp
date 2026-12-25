package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.hit.ProximityHitNode;
   import game.util.EntityUtils;
   import game.util.Utils;
   
   public class ProximityHitSystem extends System
   {
      
      private var _nodes:NodeList;
      
      public function ProximityHitSystem()
      {
         super();
         super._defaultPriority = 14;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function update(param1:Number) : void
      {
         var _loc4_:ProximityHitNode = null;
         var _loc2_:ProximityHitNode = null;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc6_:Boolean = false;
         _loc4_ = _nodes.head;
         while(_loc4_)
         {
            _loc4_.hit.isHit = false;
            _loc4_.hit.colliderId = null;
            _loc4_ = _loc4_.next;
         }
         _loc4_ = _nodes.head;
         while(_loc4_)
         {
            if(!EntityUtils.sleeping(_loc4_.entity))
            {
               _loc2_ = _loc4_.next;
               while(_loc2_)
               {
                  if(!EntityUtils.sleeping(_loc2_.entity))
                  {
                     _loc6_ = false;
                     if(_loc4_.hit.hitRange > 0)
                     {
                        _loc5_ = Utils.distance(_loc4_.spatial.x,_loc4_.spatial.y,_loc2_.spatial.x,_loc2_.spatial.y);
                        if(_loc5_ < _loc4_.hit.hitRange)
                        {
                           _loc6_ = true;
                        }
                     }
                     else if(_loc4_.hit.hitWidth > 0)
                     {
                        _loc7_ = Math.abs(_loc4_.spatial.x - _loc2_.spatial.x);
                        _loc8_ = Math.abs(_loc4_.spatial.y - _loc2_.spatial.y);
                        _loc9_ = _loc4_.hit.hitWidth + _loc2_.hit.hitWidth;
                        _loc3_ = _loc4_.hit.hitHeight + _loc2_.hit.hitHeight;
                        if(_loc7_ <= _loc9_ && _loc8_ <= _loc3_)
                        {
                           _loc6_ = true;
                        }
                     }
                     if(_loc6_)
                     {
                        _loc4_.hit.isHit = _loc2_.hit.isHit = true;
                        _loc4_.hit.colliderX = _loc2_.spatial.x;
                        _loc4_.hit.colliderY = _loc2_.spatial.y;
                        _loc4_.hit.colliderId = _loc2_.id.id;
                        _loc4_.hit.colliderWidth = _loc2_.hit.hitWidth;
                        _loc4_.hit.colliderHeight = _loc2_.hit.hitHeight;
                        _loc4_.hit.colliderEntity = _loc2_.entity;
                        _loc2_.hit.colliderX = _loc4_.spatial.x;
                        _loc2_.hit.colliderY = _loc4_.spatial.y;
                        _loc2_.hit.colliderId = _loc4_.id.id;
                        _loc2_.hit.colliderWidth = _loc4_.hit.hitWidth;
                        _loc2_.hit.colliderHeight = _loc4_.hit.hitHeight;
                        _loc2_.hit.colliderEntity = _loc4_.entity;
                     }
                  }
                  _loc2_ = _loc2_.next;
               }
            }
            _loc4_ = _loc4_.next;
         }
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _nodes = systemManager.getNodeList(ProximityHitNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(ProximityHitNode);
         _nodes = null;
      }
   }
}

