package game.scenes.virusHunter.shared.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Audio;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.components.Emitter;
   import game.components.entity.Sleep;
   import game.creators.entity.EmitterCreator;
   import game.data.sound.SoundData;
   import game.particles.emitter.Burst;
   import game.scenes.virusHunter.shared.creators.ProjectileCreator;
   import game.scenes.virusHunter.shared.nodes.DamageTargetNode;
   import game.scenes.virusHunter.shared.nodes.HazardNode;
   import game.scenes.virusHunter.shared.nodes.MeleeCollisionNode;
   import game.scenes.virusHunter.shared.nodes.ProjectileCollisionNode;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   
   public class WeaponCollisionSystem extends System
   {
      
      private var _creator:ProjectileCreator;
      
      private var _hits:NodeList;
      
      private var _projectileNodes:NodeList;
      
      private var _meleeNodes:NodeList;
      
      private var _hazardNodes:NodeList;
      
      public function WeaponCollisionSystem(creator:ProjectileCreator)
      {
         super();
         _creator = creator;
      }
      
      override public function update(time:Number) : void
      {
         var hitNode:DamageTargetNode = null;
         var projectileNode:ProjectileCollisionNode = null;
         var meleeNode:MeleeCollisionNode = null;
         var hazardNode:HazardNode = null;
         var offsetPosition:Point = null;
         projectileNode = _projectileNodes.head;
         while(projectileNode)
         {
            if(projectileNode.hit.isHit)
            {
               hitNode = _hits.head;
               while(hitNode)
               {
                  if(!EntityUtils.sleeping(hitNode.entity))
                  {
                     if(projectileNode.hit.collider == hitNode.entity)
                     {
                        if(hitNode.damageTarget.damageFactor == null || hitNode.damageTarget.damageFactor[projectileNode.type.type])
                        {
                           hitNode.damageTarget.isHit = true;
                           hitNode.damageTarget.damage += projectileNode.projectile.damage;
                           createBurst(projectileNode.spatial.x,projectileNode.spatial.y,projectileNode.display.container,projectileNode.type.type,hitNode.damageTarget.hitParticleColor1,hitNode.damageTarget.hitParticleColor2);
                           playAudio(hitNode.entity,"projectileImpact");
                           _creator.releaseEntity(projectileNode.entity);
                           break;
                        }
                        if(hitNode.damageTarget.reactToInvulnerableWeapons)
                        {
                           createBurst(projectileNode.spatial.x,projectileNode.spatial.y,projectileNode.display.displayObject.parent,"noEffect");
                           playAudio(hitNode.entity,"projectileImpact");
                           _creator.releaseEntity(projectileNode.entity);
                           break;
                        }
                     }
                  }
                  hitNode = hitNode.next;
               }
            }
            projectileNode = projectileNode.next;
         }
         meleeNode = _meleeNodes.head;
         while(meleeNode)
         {
            if(!EntityUtils.sleeping(meleeNode.entity))
            {
               meleeNode.melee.timeSinceLastDamageEffect += time;
               if(meleeNode.hit.isHit && meleeNode.melee.active)
               {
                  hitNode = _hits.head;
                  while(hitNode)
                  {
                     if(!EntityUtils.sleeping(hitNode.entity))
                     {
                        if(meleeNode.hit.collider == hitNode.entity)
                        {
                           if(hitNode.damageTarget.damageFactor == null || hitNode.damageTarget.damageFactor[meleeNode.type.type])
                           {
                              hitNode.damageTarget.isHit = true;
                              hitNode.damageTarget.damage += meleeNode.weapon.damage * time;
                              if(meleeNode.melee.timeSinceLastDamageEffect >= meleeNode.melee.minimumDamageEffectInterval)
                              {
                                 offsetPosition = GeomUtils.getPointOffsetFromRotation(meleeNode.parent.parent.get(Spatial).x,meleeNode.parent.parent.get(Spatial).y,meleeNode.spatial.rotation,meleeNode.melee.range + Math.random() * -40,0);
                                 meleeNode.melee.timeSinceLastDamageEffect = 0;
                                 createBurst(offsetPosition.x,offsetPosition.y,hitNode.display.container,meleeNode.type.type,hitNode.damageTarget.hitParticleColor1,hitNode.damageTarget.hitParticleColor2);
                              }
                           }
                           else if(meleeNode.melee.timeSinceLastDamageEffect >= meleeNode.melee.minimumDamageEffectInterval && hitNode.damageTarget.reactToInvulnerableWeapons)
                           {
                              offsetPosition = GeomUtils.getPointOffsetFromRotation(meleeNode.parent.parent.get(Spatial).x,meleeNode.parent.parent.get(Spatial).y,meleeNode.spatial.rotation,meleeNode.melee.range + Math.random() * -40,0);
                              meleeNode.melee.timeSinceLastDamageEffect = 0;
                              createBurst(offsetPosition.x,offsetPosition.y,hitNode.display.container,"noEffect");
                           }
                           break;
                        }
                     }
                     hitNode = hitNode.next;
                  }
               }
            }
            meleeNode = meleeNode.next;
         }
         hazardNode = _hazardNodes.head;
         while(hazardNode)
         {
            if(!EntityUtils.sleeping(hazardNode.entity))
            {
               hitNode = _hits.head;
               while(hitNode)
               {
                  if(hitNode.damageTarget.cooldownWait > 0)
                  {
                     hitNode.damageTarget.cooldownWait -= time;
                  }
                  if(hazardNode.hit.isHit && hazardNode.hazard.damage > 0)
                  {
                     if(!(EntityUtils.sleeping(hitNode.entity) || hazardNode.entity == hitNode.entity))
                     {
                        if(hazardNode.hit.collider == hitNode.entity)
                        {
                           if((hitNode.damageTarget.damageFactor == null || hitNode.damageTarget.damageFactor[hazardNode.hit.type]) && hitNode.damageTarget.cooldownWait <= 0)
                           {
                              hitNode.damageTarget.isHit = true;
                              hitNode.damageTarget.damage += hazardNode.hazard.damage;
                              hitNode.damageTarget.lastPointOfImpact = hazardNode.spatial;
                              playAudio(hitNode.entity,"enemyImpact");
                              createBurst(hitNode.spatial.x,hitNode.spatial.y,hitNode.display.container,"impact");
                              if(!isNaN(hitNode.damageTarget.cooldown))
                              {
                                 hitNode.damageTarget.cooldownWait = hazardNode.hazard.coolDown;
                              }
                           }
                           break;
                        }
                     }
                  }
                  hitNode = hitNode.next;
               }
            }
            hazardNode = hazardNode.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _hits = systemManager.getNodeList(DamageTargetNode);
         _projectileNodes = systemManager.getNodeList(ProjectileCollisionNode);
         _meleeNodes = systemManager.getNodeList(MeleeCollisionNode);
         _hazardNodes = systemManager.getNodeList(HazardNode);
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(DamageTargetNode);
         systemManager.releaseNodeList(ProjectileCollisionNode);
         systemManager.releaseNodeList(MeleeCollisionNode);
         systemManager.releaseNodeList(HazardNode);
         super.removeFromEngine(systemManager);
      }
      
      private function createBurst(x:Number, y:Number, container:DisplayObjectContainer, type:String, color1:uint = 0, color2:uint = 0, velocity:* = 1) : void
      {
         var emitter:Burst = new Burst();
         if(color1 != 0 && color2 != 0)
         {
            emitter.init(velocity,color1,color2);
         }
         else
         {
            switch(type)
            {
               case "basicGun":
                  emitter.init(1.25,867155715,4293586710);
                  break;
               case "goo":
                  emitter.init(1.25,855651072,4278255360);
                  break;
               case "scalpel":
                  emitter.init(1.25,867155715,4293586710);
                  break;
               case "shock":
                  emitter.init(1,869396479,4294967295);
                  break;
               case "impact":
                  emitter.init(2,872401920,4294927872);
                  break;
               case "enemyGun":
                  emitter.init(2,872401920,4294927872);
                  break;
               default:
                  emitter.init(1,4294967295);
            }
         }
         var entity:Entity = EmitterCreator.create(super.group,container,emitter);
         entity.get(Spatial).x = x;
         entity.get(Spatial).y = y;
         var sleep:Sleep = new Sleep();
         sleep.ignoreOffscreenSleep = true;
         entity.add(sleep);
         Emitter(entity.get(Emitter)).remove = true;
      }
      
      private function playAudio(entity:Entity, action:String) : void
      {
         var actions:Dictionary = null;
         var soundData:SoundData = null;
         var audio:Audio = entity.get(Audio);
         if(audio)
         {
            actions = audio.currentActions;
            soundData = actions[action];
            if(soundData != null)
            {
               audio.play(soundData.asset,false,["effects","position"]);
            }
         }
      }
   }
}

