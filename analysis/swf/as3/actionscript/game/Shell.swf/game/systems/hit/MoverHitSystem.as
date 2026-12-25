package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Motion;
   import game.components.entity.collider.BitmapCollider;
   import game.components.hit.EntityIdList;
   import game.components.hit.Mover;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.collider.SceneCollisionNode;
   import game.nodes.hit.MoverBitmapHitNode;
   import game.nodes.hit.MoverHitNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   
   public class MoverHitSystem extends GameSystem
   {
      
      [Inject]
      public var _shellApi:ShellApi;
      
      private var _hits:NodeList;
      
      private var _bitmapHits:NodeList;
      
      public function MoverHitSystem()
      {
         super(SceneCollisionNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 13;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _hits = param1.getNodeList(MoverHitNode);
         _bitmapHits = param1.getNodeList(MoverBitmapHitNode);
      }
      
      private function updateNode(param1:SceneCollisionNode, param2:Number) : void
      {
         var _loc4_:Motion = null;
         var _loc3_:Display = null;
         var _loc6_:MoverHitNode = null;
         var _loc5_:MoverBitmapHitNode = null;
         _loc4_ = param1.motion;
         var _loc7_:BitmapCollider = param1.bitmapCollider;
         if(_loc7_.centerColor != 0 || _loc7_.platformColor != 0)
         {
            _loc5_ = _bitmapHits.head;
            while(_loc5_)
            {
               if(_loc7_.centerColor == _loc5_.bitmapHit.color || _loc7_.platformColor == _loc5_.bitmapHit.color)
               {
                  applyMotion(_loc5_.hit,_loc4_);
                  updateHitList(param1,_loc5_);
                  return;
               }
               _loc5_ = _loc5_.next;
            }
         }
         _loc6_ = _hits.head;
         while(_loc6_)
         {
            if(!EntityUtils.sleeping(_loc6_.entity))
            {
               _loc3_ = _loc6_.display;
               if(_loc3_.displayObject.hitTestPoint(_shellApi.offsetX(param1.motion.x),_shellApi.offsetY(param1.motion.y),true))
               {
                  applyMotion(_loc6_.hit,_loc4_);
                  updateHitList(param1,_loc6_);
                  return;
               }
            }
            _loc6_ = _loc6_.next;
         }
      }
      
      private function applyMotion(param1:Mover, param2:Motion) : void
      {
         if(param1.velocity != null)
         {
            if(param1.overrideVelocity)
            {
               param2.velocity.x = param1.velocity.x;
               param2.velocity.y = param1.velocity.y;
            }
            else
            {
               param2.parentVelocity = param1.velocity;
            }
         }
         if(param1.acceleration != null)
         {
            param2.parentAcceleration = param1.acceleration;
         }
         if(!isNaN(param1.rotationVelocity))
         {
            param2.parentRotationVelocity = param1.rotationVelocity;
         }
         if(param1.friction != null)
         {
            param2.parentFriction = param1.friction;
         }
      }
      
      private function updateHitList(param1:SceneCollisionNode, param2:*) : void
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
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(SceneCollisionNode);
         param1.releaseNodeList(MoverHitNode);
         param1.releaseNodeList(MoverBitmapHitNode);
         _hits = null;
         _bitmapHits = null;
         super.removeFromEngine(param1);
      }
   }
}

