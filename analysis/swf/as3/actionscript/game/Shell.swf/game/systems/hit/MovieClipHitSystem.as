package game.systems.hit
{
   import ash.core.Engine;
   import engine.ShellApi;
   import engine.components.Id;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.hit.MovieClipHitNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   
   public class MovieClipHitSystem extends GameSystem
   {
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function MovieClipHitSystem()
      {
         super(MovieClipHitNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         var _loc2_:MovieClipHitNode = null;
         _loc2_ = super.nodeList.head;
         while(_loc2_)
         {
            _loc2_.hit.collider = null;
            _loc2_ = _loc2_.next;
         }
         param1.releaseNodeList(MovieClipHitNode);
         super.removeFromEngine(param1);
      }
      
      private function updateNode(param1:MovieClipHitNode, param2:Number) : void
      {
         var _loc6_:DisplayObjectContainer = null;
         var _loc3_:DisplayObjectContainer = null;
         var _loc4_:MovieClipHitNode = null;
         var _loc5_:Spatial = param1.spatial;
         _loc4_ = super.nodeList.head;
         while(_loc4_)
         {
            if(!(EntityUtils.sleeping(_loc4_.entity) || param1 == _loc4_))
            {
               if(param1.hit.validHitTypes[_loc4_.hit.type])
               {
                  _loc3_ = param1.display.displayObject;
                  _loc6_ = _loc4_.display.displayObject;
                  if(_loc4_.hit.hitDisplay)
                  {
                     _loc6_ = _loc4_.hit.hitDisplay;
                  }
                  if(_loc4_.hit.pointHit)
                  {
                     if(_loc6_.hitTestPoint(_shellApi.offsetX(param1.spatial.x),_shellApi.offsetY(param1.spatial.y),_loc4_.hit.shapeHit))
                     {
                        hit(_loc4_,param1);
                        return;
                     }
                  }
                  else
                  {
                     if(param1.hit.hitDisplay)
                     {
                        _loc3_ = param1.hit.hitDisplay;
                     }
                     if(_loc6_.hitTestObject(_loc3_))
                     {
                        hit(_loc4_,param1);
                        return;
                     }
                  }
               }
            }
            _loc4_ = _loc4_.next;
         }
      }
      
      private function hit(param1:MovieClipHitNode, param2:MovieClipHitNode) : void
      {
         param2.hit.isHit = true;
         param1.hit.isHit = true;
         param2.hit.collider = param1.entity;
         param1.hit.collider = param2.entity;
         var _loc3_:Id = param1.entity.get(Id);
         var _loc4_:Id = param2.entity.get(Id);
         if(_loc3_)
         {
            param2.hit._colliderId = _loc3_.id;
         }
         if(_loc4_)
         {
            param1.hit._colliderId = _loc4_.id;
         }
      }
   }
}

