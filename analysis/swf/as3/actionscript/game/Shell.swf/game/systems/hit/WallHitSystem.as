package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.BitmapData;
   import game.components.entity.collider.BitmapCollider;
   import game.components.hit.EntityIdList;
   import game.components.motion.Edge;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.collider.WallCollisionNode;
   import game.nodes.hit.BitmapHitAreaNode;
   import game.nodes.hit.WallBitmapHitNode;
   import game.nodes.hit.WallHitNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   
   public class WallHitSystem extends GameSystem
   {
      
      private var _bitmapHits:NodeList;
      
      private var _hits:NodeList;
      
      private var _hitAreaNode:BitmapHitAreaNode;
      
      private var _hitAreaNodes:NodeList;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function WallHitSystem()
      {
         super(WallCollisionNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 12;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _hits = param1.getNodeList(WallHitNode);
         _bitmapHits = param1.getNodeList(WallBitmapHitNode);
         _hitAreaNodes = param1.getNodeList(BitmapHitAreaNode);
         _hitAreaNode = _hitAreaNodes.head;
         super.addToEngine(param1);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(WallCollisionNode);
         param1.releaseNodeList(WallHitNode);
         param1.releaseNodeList(WallBitmapHitNode);
         param1.releaseNodeList(BitmapHitAreaNode);
         _hitAreaNode = null;
         _hitAreaNodes = null;
         _hits = null;
         _bitmapHits = null;
         super.removeFromEngine(param1);
      }
      
      override public function update(param1:Number) : void
      {
         if(_hitAreaNode == null)
         {
            _hitAreaNode = _hitAreaNodes.head;
         }
         else
         {
            super.update(param1);
         }
      }
      
      private function updateNode(param1:WallCollisionNode, param2:Number) : void
      {
         var _loc3_:Display = null;
         var _loc6_:WallHitNode = null;
         var _loc5_:WallBitmapHitNode = null;
         var _loc4_:Motion = param1.motion;
         var _loc7_:BitmapCollider = param1.bitmapCollider;
         param1.collider.isHit = false;
         if(_loc7_.centerColor != 0 || _loc7_.color != 0)
         {
            _loc5_ = _bitmapHits.head;
            while(_loc5_)
            {
               if(_loc7_.color == _loc5_.bitmapHit.color)
               {
                  param1.collider.isHit = true;
                  if(param1.currentHit != null)
                  {
                     param1.currentHit.hit = _loc5_.entity;
                  }
                  bitmapHit(param1);
                  setMotion(param1);
                  updateHitList(param1,_loc5_);
                  return;
               }
               _loc5_ = _loc5_.next;
            }
         }
         _loc6_ = _hits.head;
         for(; _loc6_; _loc6_ = _loc6_.next)
         {
            if(!EntityUtils.sleeping(_loc6_.entity))
            {
               if(param1.validHit != null)
               {
                  if(_loc6_.id != null)
                  {
                     if(!param1.validHit.hitIds[_loc6_.id.id] && !param1.validHit.inverse || param1.validHit.hitIds[_loc6_.id.id] && param1.validHit.inverse)
                     {
                        continue;
                     }
                  }
               }
               _loc3_ = _loc6_.display;
               if(_loc3_.displayObject.hitTestPoint(_shellApi.offsetX(param1.motion.x),_shellApi.offsetY(param1.motion.y),true))
               {
                  if(param1.currentHit != null)
                  {
                     param1.currentHit.hit = _loc6_.entity;
                  }
                  hit(_loc3_.displayObject.x,_loc3_.displayObject.width,_loc4_,param1.edge);
                  setMotion(param1);
                  updateHitList(param1,_loc6_);
                  return;
               }
            }
         }
      }
      
      private function setMotion(param1:WallCollisionNode) : void
      {
         param1.collider.isHit = true;
         if(param1.motion.acceleration.x > 0)
         {
            param1.collider.direction = 1;
         }
         else if(param1.motion.acceleration.x < 0)
         {
            param1.collider.direction = -1;
         }
         param1.motion.zeroMotion("x");
      }
      
      private function bitmapHit(param1:WallCollisionNode) : void
      {
         var _loc6_:Number = 0;
         var _loc4_:Motion = param1.motion;
         var _loc2_:BitmapCollider = param1.bitmapCollider;
         var _loc3_:Edge = param1.edge;
         var _loc5_:BitmapData = _hitAreaNode.bitmapHitArea.bitmapData;
         var _loc7_:Spatial = _hitAreaNode.spatial;
         while(_loc4_.velocity.x != 0)
         {
            if(!(Math.abs(_loc6_) < 20 && _loc5_.getPixel((_loc2_.hitX + _loc6_) * _loc7_.scale + _loc7_.x,_loc4_.y * _loc7_.scale + _loc7_.y) == _loc2_.color))
            {
               if(_loc3_)
               {
                  if(_loc6_ > 0)
                  {
                     _loc4_.x = _loc2_.hitX + _loc6_ + _loc3_.rectangle.right;
                  }
                  else
                  {
                     _loc4_.x = _loc2_.hitX + _loc6_ + _loc3_.rectangle.left;
                  }
               }
               else
               {
                  _loc4_.x = _loc2_.hitX + _loc6_;
               }
               return;
            }
            if(_loc4_.velocity.x < 0)
            {
               _loc6_++;
            }
            else
            {
               _loc6_--;
            }
         }
      }
      
      private function updateHitList(param1:WallCollisionNode, param2:*) : void
      {
         var _loc4_:String = null;
         var _loc3_:EntityIdList = param2.hits;
         if(_loc3_ != null)
         {
            if(param1.id)
            {
               _loc4_ = param1.id.id;
            }
            else
            {
               _loc4_ = param1.entity.name;
            }
            if(_loc3_.entities.indexOf(_loc4_) < 0)
            {
               _loc3_.entities.push(_loc4_);
            }
         }
      }
      
      private function hit(param1:Number, param2:Number, param3:Motion, param4:Edge = null) : void
      {
         var _loc5_:Number = 0;
         if(param3.x >= param1 && param3.velocity.x <= 0)
         {
            if(param4 != null)
            {
               _loc5_ = param4.rectangle.right;
            }
            setHit(param1,param2,param3,1,_loc5_);
         }
         else if(param3.x <= param1 && param3.velocity.x >= 0)
         {
            if(param4 != null)
            {
               _loc5_ = -param4.rectangle.right;
            }
            setHit(param1,param2,param3,-1,_loc5_);
         }
      }
      
      private function setHit(param1:Number, param2:Number, param3:Motion, param4:Number, param5:Number = 0) : void
      {
         param3.x = param1 + param5 + (param2 * 0.5 - 1) * param4;
      }
      
      private function switchedDirection(param1:WallCollisionNode) : Boolean
      {
         return param1.motion.acceleration.x > 0 && param1.collider.direction < 0 || param1.motion.acceleration.x < 0 && param1.collider.direction > 0;
      }
   }
}

