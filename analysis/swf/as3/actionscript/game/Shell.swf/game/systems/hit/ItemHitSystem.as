package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.collider.ItemCollisionNode;
   import game.nodes.hit.ItemHitNode;
   import game.util.EntityUtils;
   import org.osflash.signals.Signal;
   
   public class ItemHitSystem extends System
   {
      
      private var _motionNodes:NodeList;
      
      private var _hits:NodeList;
      
      public var gotItem:Signal;
      
      public function ItemHitSystem()
      {
         super();
         gotItem = new Signal(Entity);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 12;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _motionNodes = param1.getNodeList(ItemCollisionNode);
         _hits = param1.getNodeList(ItemHitNode);
      }
      
      override public function update(param1:Number) : void
      {
         var _loc5_:ItemCollisionNode = null;
         var _loc4_:ItemHitNode = null;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc5_ = _motionNodes.head;
         while(_loc5_)
         {
            _loc4_ = _hits.head;
            while(_loc4_)
            {
               if(!(EntityUtils.sleeping(_loc4_.entity) || _loc4_.hit.isHit))
               {
                  _loc2_ = Math.abs(_loc4_.spatial.x - _loc5_.spatial.x);
                  _loc3_ = Math.abs(_loc4_.spatial.y - _loc5_.spatial.y);
                  if(_loc2_ < _loc4_.hit.minRangeX && _loc3_ < _loc4_.hit.minRangeY)
                  {
                     setHit(_loc4_);
                     return;
                  }
               }
               _loc4_ = _loc4_.next;
            }
            _loc5_ = _loc5_.next;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         gotItem.removeAll();
         param1.releaseNodeList(ItemCollisionNode);
         param1.releaseNodeList(ItemHitNode);
         _motionNodes = null;
         _hits = null;
      }
      
      private function setHit(param1:ItemHitNode) : void
      {
         param1.hit.isHit = true;
         gotItem.dispatch(param1.entity);
         param1.entity.group.removeEntity(param1.entity);
      }
   }
}

