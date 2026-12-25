package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.components.Display;
   import engine.components.Motion;
   import game.components.entity.collider.BitmapCollider;
   import game.components.hit.Bounce;
   import game.components.timeline.Timeline;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.collider.SceneCollisionNode;
   import game.nodes.hit.BounceBitmapHitNode;
   import game.nodes.hit.BounceHitNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   
   public class BounceHitSystem extends GameSystem
   {
      
      private var _bitmapHits:NodeList;
      
      private var _hits:NodeList;
      
      private const MINIMUM_BOUNCE_VELOCITY:uint = 100;
      
      public function BounceHitSystem()
      {
         super(SceneCollisionNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _hits = param1.getNodeList(BounceHitNode);
         _bitmapHits = param1.getNodeList(BounceBitmapHitNode);
      }
      
      private function updateNode(param1:SceneCollisionNode, param2:Number) : void
      {
         var _loc4_:BounceBitmapHitNode = null;
         var _loc6_:BounceHitNode = null;
         var _loc5_:Motion = null;
         var _loc3_:Display = null;
         var _loc7_:BitmapCollider = param1.bitmapCollider;
         _loc5_ = param1.motion;
         if(_loc5_.velocity.y > 100)
         {
            if(_loc7_.platformColor != 0)
            {
               _loc4_ = _bitmapHits.head;
               for(; _loc4_; _loc4_ = _loc4_.next)
               {
                  if(param1.validHit != null)
                  {
                     if(_loc4_.id != null)
                     {
                        if(!param1.validHit.hitIds[_loc4_.id.id] && !param1.validHit.inverse || param1.validHit.hitIds[_loc4_.id.id] && param1.validHit.inverse)
                        {
                           continue;
                        }
                     }
                  }
                  if(_loc7_.platformColor == _loc4_.bitmapHit.color)
                  {
                     setHit(param1,_loc4_);
                     return;
                  }
               }
            }
            _loc6_ = _hits.head;
            for(; _loc6_; _loc6_ = _loc6_.next)
            {
               if(!EntityUtils.sleeping(_loc6_.entity))
               {
                  _loc3_ = _loc6_.display;
                  if(_loc5_.velocity.y > 0)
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
                     if(_loc3_.displayObject.hitTestObject(param1.display.displayObject))
                     {
                        setHit(param1,_loc6_);
                        break;
                     }
                  }
               }
            }
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(SceneCollisionNode);
         param1.releaseNodeList(BounceHitNode);
         param1.releaseNodeList(BounceBitmapHitNode);
         _hits = null;
         _bitmapHits = null;
         super.removeFromEngine(param1);
      }
      
      private function setHit(param1:SceneCollisionNode, param2:*) : void
      {
         var _loc3_:Bounce = param2.hit;
         param1.motion.velocity.x += _loc3_.velocity.x;
         param1.motion.velocity.y = _loc3_.velocity.y;
         param1.currentHit.hit = param2.entity;
         EntityUtils.playAudioAction(param1.hitAudio,param2.hitAudioData);
         if(_loc3_.animate && _loc3_.timeline)
         {
            _loc3_.timeline.get(Timeline).gotoAndPlay(2);
         }
      }
   }
}

