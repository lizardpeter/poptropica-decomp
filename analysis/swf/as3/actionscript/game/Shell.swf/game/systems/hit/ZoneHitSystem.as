package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Spatial;
   import game.components.hit.Zone;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.collider.ZoneCollisionNode;
   import game.nodes.hit.ZoneHitNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   
   public class ZoneHitSystem extends GameSystem
   {
      
      private var _hits:NodeList;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function ZoneHitSystem()
      {
         super(ZoneCollisionNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _hits = param1.getNodeList(ZoneHitNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(ZoneCollisionNode);
         param1.releaseNodeList(ZoneHitNode);
         _hits = null;
         super.removeFromEngine(param1);
      }
      
      private function updateNode(param1:ZoneCollisionNode, param2:Number) : void
      {
         var _loc3_:Display = null;
         var _loc5_:ZoneHitNode = null;
         var _loc4_:Boolean = false;
         var _loc6_:Spatial = param1.spatial;
         _loc5_ = _hits.head;
         while(_loc5_)
         {
            if(!EntityUtils.sleeping(_loc5_.entity))
            {
               _loc3_ = _loc5_.display;
               _loc4_ = false;
               if(_loc5_.zone.pointHit)
               {
                  if(_loc3_.displayObject.hitTestPoint(_shellApi.offsetX(param1.spatial.x),_shellApi.offsetY(param1.spatial.y),_loc5_.zone.shapeHit))
                  {
                     enter(_loc5_,param1);
                     _loc4_ = true;
                  }
               }
               else if(_loc3_.displayObject.hitTestObject(param1.display.displayObject))
               {
                  enter(_loc5_,param1);
                  _loc4_ = true;
               }
               if(!_loc4_)
               {
                  exit(_loc5_,param1);
               }
            }
            _loc5_ = _loc5_.next;
         }
      }
      
      private function exit(param1:ZoneHitNode, param2:ZoneCollisionNode) : void
      {
         var _loc3_:Zone = null;
         if(param2.collider.zones != null)
         {
            _loc3_ = param2.collider.zones[param1.id.id];
            if(_loc3_ != null)
            {
               _loc3_.exitted.dispatch(param1.id.id,param2.id.id);
               param2.collider.zones[param1.id.id] = null;
            }
         }
      }
      
      private function enter(param1:ZoneHitNode, param2:ZoneCollisionNode) : void
      {
         var _loc3_:Zone = null;
         if(param2.collider.zones != null)
         {
            _loc3_ = param2.collider.zones[param1.id.id];
            if(_loc3_ == null)
            {
               _loc3_ = param1.zone;
               _loc3_.entered.dispatch(param1.id.id,param2.id.id);
               param2.collider.zones[param1.id.id] = _loc3_;
            }
            _loc3_.inside.dispatch(param1.id.id,param2.id.id);
         }
      }
   }
}

