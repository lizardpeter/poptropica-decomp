package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.Entity;
   import flash.utils.Dictionary;
   import game.components.hit.Platform;
   import game.creators.scene.HitCreator;
   import game.data.motion.time.FixedTimestep;
   import game.data.scene.hit.HitAudioData;
   import game.data.scene.hit.HitData;
   import game.data.scene.hit.MoverHitData;
   import game.nodes.entity.collider.BoundsCollisionNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   
   public class BaseGroundHitSystem extends GameSystem
   {
      
      private var _hitEntity:Entity;
      
      private var _hitAudioData:HitAudioData;
      
      private var _stickToPlatforms:Boolean;
      
      public function BaseGroundHitSystem()
      {
         super(BoundsCollisionNode,updateNode,null,null);
         super._defaultPriority = 14;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      private function updateNode(param1:BoundsCollisionNode, param2:Number) : void
      {
         if(!param1.collider.isHit && param1.bounds.bottom)
         {
            param1.collider.isHit = true;
            param1.collider.baseGround = true;
            param1.currentHit.hit = _hitEntity;
            if(_stickToPlatforms || param1.motion.velocity.y > 0)
            {
               if(param1.motion.acceleration.y > 0)
               {
                  EntityUtils.playAudioAction(param1.hitAudio,_hitAudioData);
               }
               param1.motion.acceleration.y = 0;
               param1.motion.velocity.y = 0;
            }
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(BoundsCollisionNode);
         super.removeFromEngine(param1);
      }
      
      public function setBaseGroundHitData(param1:HitData, param2:Dictionary) : void
      {
         var _loc3_:Platform = null;
         if(_hitEntity == null)
         {
            _hitEntity = new Entity();
         }
         if(param1.components["platform"])
         {
            _loc3_ = new Platform();
            _loc3_.friction = MoverHitData(param1.components["platform"]).friction;
            _stickToPlatforms = MoverHitData(param1.components["platform"]).stickToPlatforms;
            _hitEntity.add(_loc3_);
         }
         _hitEntity.add(param1);
         var _loc4_:HitCreator = new HitCreator();
         _loc4_.addAudioToHit(_hitEntity,param2,null,super.group.shellApi);
         _hitAudioData = _hitEntity.get(HitAudioData);
      }
   }
}

