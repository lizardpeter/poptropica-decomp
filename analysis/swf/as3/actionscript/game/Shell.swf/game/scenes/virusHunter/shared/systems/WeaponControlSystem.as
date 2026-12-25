package game.scenes.virusHunter.shared.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Audio;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   import game.components.hit.MovieClipHit;
   import game.components.input.Input;
   import game.components.timeline.Timeline;
   import game.data.sound.SoundData;
   import game.scenes.virusHunter.shared.components.Melee;
   import game.scenes.virusHunter.shared.components.Weapon;
   import game.scenes.virusHunter.shared.creators.ProjectileCreator;
   import game.scenes.virusHunter.shared.nodes.ShipMotionNode;
   import game.scenes.virusHunter.shared.nodes.WeaponControlNode;
   import game.systems.GameSystem;
   
   public class WeaponControlSystem extends GameSystem
   {
      
      private var _input:Input;
      
      private var _creator:ProjectileCreator;
      
      private var _projectileContainer:DisplayObjectContainer;
      
      private var _shipMotionNode:NodeList;
      
      public function WeaponControlSystem(creator:ProjectileCreator, projectileContainer:DisplayObjectContainer, input:Input)
      {
         super(WeaponControlNode,updateNode);
         _input = input;
         _creator = creator;
         _projectileContainer = projectileContainer;
      }
      
      public function updateNode(node:WeaponControlNode, time:Number) : void
      {
         var timelineEntity:* = null;
         var parentMotion:Motion = null;
         var parentSpatial:Spatial = null;
         var parentClipHit:MovieClipHit = null;
         var gunBarrelX:Number = NaN;
         var gunBarrelRotation:Number = NaN;
         var n:uint = 0;
         var timeline:Timeline = null;
         if(this._input.lockInput)
         {
            return;
         }
         var weapon:Weapon = node.weapon;
         var melee:Melee = node.entity.get(Melee);
         var shipNode:ShipMotionNode = _shipMotionNode.head;
         weapon.timeSinceLastShot += time;
         if(node.weaponControl.lockWhenInputInactive)
         {
            if(!_input.inputActive)
            {
               if(!node.rotateControl.lock)
               {
                  node.rotateControl.lock = true;
               }
            }
            else if(node.rotateControl.lock)
            {
               node.rotateControl.lock = false;
            }
         }
         if(node.weaponControl.fire)
         {
            if(!shipNode.ship.locked && node.weapon.state == "active")
            {
               if(weapon.timeSinceLastShot > weapon.minimumShotInterval)
               {
                  if(weapon.projectileLifespan > 0)
                  {
                     parentMotion = node.parent.parent.get(Motion);
                     parentSpatial = node.parent.parent.get(Spatial);
                     parentClipHit = node.parent.parent.get(MovieClipHit);
                     gunBarrelX = 0;
                     gunBarrelRotation = node.spatial.rotation;
                     for(n = 0; n < weapon.gunBarrels; )
                     {
                        _creator.create(weapon,parentSpatial,gunBarrelRotation,_projectileContainer,parentMotion,parentClipHit,gunBarrelX);
                        gunBarrelX += weapon.gunBarrelSeparation;
                        gunBarrelRotation += weapon.gunBarrelAngleSeparation;
                        n++;
                     }
                     playAudio(node.entity);
                  }
                  timeline = node.entity.get(Timeline);
                  if(timeline)
                  {
                     timeline.gotoAndPlay("begin");
                  }
                  if(melee)
                  {
                     if(!melee.alwaysOn)
                     {
                        melee.active = true;
                        playAudio(node.entity);
                     }
                  }
                  weapon.timeSinceLastShot = 0;
               }
            }
         }
         else if(melee)
         {
            if(!melee.alwaysOn)
            {
               melee.active = false;
            }
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         super.addToEngine(systemManager);
         _shipMotionNode = systemManager.getNodeList(ShipMotionNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(WeaponControlNode);
         systemManager.releaseNodeList(ShipMotionNode);
         _shipMotionNode = null;
         super.removeFromEngine(systemManager);
      }
      
      private function playAudio(entity:Entity) : void
      {
         var actions:Dictionary = null;
         var soundData:SoundData = null;
         var currentAsset:* = undefined;
         var asset:String = null;
         var weapon:Weapon = null;
         var audio:Audio = entity.get(Audio);
         if(audio)
         {
            actions = audio.currentActions;
            soundData = actions["weaponFire"];
            if(soundData != null)
            {
               currentAsset = soundData.asset;
               if(typeof currentAsset == "object")
               {
                  weapon = entity.get(Weapon);
                  asset = currentAsset[weapon.level];
               }
               else
               {
                  asset = currentAsset;
               }
               if(!soundData.allowOverlap)
               {
                  if(audio.isPlaying(asset))
                  {
                     return;
                  }
               }
               audio.play(asset,false,["effects","position","base"]);
               audio.setVolume(0.4,"base",asset);
            }
         }
      }
   }
}

