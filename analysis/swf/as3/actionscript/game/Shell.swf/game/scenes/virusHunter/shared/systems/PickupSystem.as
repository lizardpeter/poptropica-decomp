package game.scenes.virusHunter.shared.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.tools.ListIteratingSystem;
   import engine.components.Audio;
   import engine.group.Scene;
   import flash.utils.Dictionary;
   import game.data.sound.SoundData;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.scenes.virusHunter.shared.creators.ShipCreator;
   import game.scenes.virusHunter.shared.nodes.HazardNode;
   import game.scenes.virusHunter.shared.nodes.PickupNode;
   import game.scenes.virusHunter.shipDemo.nodes.ShooterEnemyNode;
   import game.util.ScreenEffects;
   
   public class PickupSystem extends ListIteratingSystem
   {
      
      private var _scene:Scene;
      
      private var _shipCreator:ShipCreator;
      
      private var _hazardNodes:NodeList;
      
      private var _screenEffects:ScreenEffects;
      
      public function PickupSystem(scene:Scene, shipCreator:ShipCreator)
      {
         super(PickupNode,updateNode);
         _scene = scene;
         _shipCreator = shipCreator;
         _screenEffects = new ScreenEffects();
      }
      
      private function updateNode(node:PickupNode, time:Number) : void
      {
         var hitEntity:Entity = null;
         var damageTarget:DamageTarget = null;
         var hazardNode:HazardNode = null;
         var enemyEntity:Entity = null;
         if(node.sleep.sleeping && node.pickup.lifetime <= 0)
         {
            _scene.removeEntity(node.entity,true);
         }
         node.pickup.lifetime -= time;
         if(node.spatial.x > _scene.sceneData.bounds.width)
         {
            node.motion.velocity.x = -Math.abs(node.motion.velocity.x);
         }
         else if(node.spatial.x < _scene.sceneData.bounds.x)
         {
            node.motion.velocity.x = Math.abs(node.motion.velocity.x);
         }
         if(node.spatial.y > _scene.sceneData.bounds.height)
         {
            node.motion.velocity.y = -Math.abs(node.motion.velocity.y);
         }
         else if(node.spatial.y < _scene.sceneData.bounds.y)
         {
            node.motion.velocity.y = Math.abs(node.motion.velocity.y);
         }
         if(node.hit.isHit)
         {
            hitEntity = _scene.getEntityById(node.hit._colliderId);
            switch(node.type.type)
            {
               case "health":
                  damageTarget = hitEntity.get(DamageTarget);
                  damageTarget.damage = 0;
                  break;
               case "upgrade":
                  _shipCreator.changeGunLevel(hitEntity,1);
                  break;
               case "bomb":
                  hazardNode = _hazardNodes.head;
                  while(hazardNode)
                  {
                     enemyEntity = hazardNode.entity;
                     damageTarget = enemyEntity.get(DamageTarget);
                     damageTarget.damage += 4;
                     hazardNode = hazardNode.next;
                  }
                  _screenEffects.screenFlash(_scene.overlayContainer,_scene.shellApi.viewportWidth,_scene.shellApi.viewportHeight);
            }
            playAudio(hitEntity);
            super.group.removeEntity(node.entity,true);
         }
      }
      
      private function playAudio(entity:Entity) : void
      {
         var actions:Dictionary = null;
         var soundData:SoundData = null;
         var audio:Audio = entity.get(Audio);
         if(audio)
         {
            actions = audio.currentActions;
            soundData = actions["pickup"];
            if(soundData != null)
            {
               audio.play(soundData.asset,false,["effects","position"]);
            }
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(ShooterEnemyNode);
         super.removeFromEngine(systemManager);
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _hazardNodes = systemManager.getNodeList(HazardNode);
         super.addToEngine(systemManager);
      }
   }
}

