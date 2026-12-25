package game.scenes.virusHunter.intestineBattle.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Audio;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.systems.CameraSystem;
   import engine.systems.CameraZoomSystem;
   import game.components.entity.Sleep;
   import game.components.hit.MovieClipHit;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.intestineBattle.components.IntestineBoss;
   import game.scenes.virusHunter.intestineBattle.nodes.IntestineBossNode;
   import game.scenes.virusHunter.shared.ShipGroup;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.util.SceneUtil;
   
   public class IntestineBossSystem extends System
   {
      
      private var _scene:ShipScene;
      
      private var _events:VirusHunterEvents;
      
      private var _bossNodes:NodeList;
      
      private var _stateSetup:Boolean = false;
      
      private var _stateTime:Number = 0;
      
      public function IntestineBossSystem(scene:ShipScene, events:VirusHunterEvents)
      {
         super();
         _scene = scene;
         _events = events;
      }
      
      override public function update(time:Number) : void
      {
         var hurtTimeline:Entity = null;
         var spatial:Spatial = null;
         var yTarget:Number = NaN;
         var tween:Tween = null;
         var sleep:Sleep = null;
         var deltaX:Number = NaN;
         var followTime:Number = NaN;
         var bossNode:IntestineBossNode = _bossNodes.head as IntestineBossNode;
         var boss:IntestineBoss = bossNode.intestineBoss;
         var tentacle:Entity = _scene.getEntityById("tentacle",bossNode.entity);
         var damageTarget:DamageTarget = tentacle.get(DamageTarget) as DamageTarget;
         if(damageTarget)
         {
            if(damageTarget.damage < damageTarget.maxDamage && (boss.state == "follow" || boss.state == "strike"))
            {
               if(damageTarget.isHit)
               {
                  damageTarget.isHit = false;
                  tentacle.get(Audio).play("effects/squish_09.mp3");
                  hurtTimeline = _scene.getEntityById("boss_hurt",bossNode.entity);
                  if(hurtTimeline.get(Sleep).sleeping)
                  {
                     switchAnimation("boss_idle","boss_hurt");
                     addFrameHandler("end","boss_hurt",resumeIdle);
                  }
                  Timeline(tentacle.get(Timeline)).gotoAndPlay("hurt");
               }
            }
         }
         switch(boss.state)
         {
            case "boss_intro":
               if(!_stateSetup)
               {
                  _stateSetup = true;
                  addFrameHandler("emerge",boss.state,handleEmerged);
               }
               break;
            case "begin":
               _stateSetup = false;
               boss.state = "boss_idle";
               switchAnimation("boss_intro","boss_idle");
               SceneUtil.addTimedEvent(_scene,new TimedEvent(1,1,unlockPlayer));
               break;
            case "boss_idle":
               if(!_stateSetup)
               {
                  _stateSetup = true;
               }
               _stateTime += time;
               if(_stateTime > 2)
               {
                  _stateTime = 0;
                  _stateSetup = false;
                  boss.state = "follow";
               }
               break;
            case "follow":
               spatial = tentacle.get(Spatial);
               if(!_stateSetup)
               {
                  sleep = tentacle.get(Sleep);
                  sleep.sleeping = false;
                  if(Math.random() > 0.5)
                  {
                     spatial.scaleY = 1;
                     spatial.y = _scene.sceneData.bounds.height;
                     yTarget = _scene.sceneData.bounds.height - 160;
                  }
                  else
                  {
                     spatial.scaleY = -1;
                     spatial.y = 440;
                     yTarget = 540;
                  }
                  spatial.x = bossNode.intestineBoss.target.x;
                  tween = tentacle.get(Tween);
                  tween.to(spatial,1,{"y":yTarget});
                  _stateSetup = true;
               }
               else
               {
                  deltaX = bossNode.intestineBoss.target.x - spatial.x;
                  spatial.x += deltaX * 0.035;
               }
               _stateTime += time;
               followTime = 2;
               if(damageTarget.damage > damageTarget.maxDamage * 0.5)
               {
                  followTime = 1;
               }
               if(_stateTime > followTime)
               {
                  _stateTime = 0;
                  _stateSetup = false;
                  boss.state = "strike";
               }
               break;
            case "strike":
               if(!_stateSetup)
               {
                  strike();
                  _stateSetup = true;
               }
               if(damageTarget.damage > damageTarget.maxDamage)
               {
                  _stateSetup = false;
                  _stateTime = 0;
                  tentacle.remove(MovieClipHit);
                  tentacle.remove(DamageTarget);
                  boss.vulnerableToTarget = true;
                  boss.state = "boss_weakened";
                  hurtTimeline = _scene.getEntityById("boss_hurt",bossNode.entity);
                  if(hurtTimeline.get(Sleep).sleeping)
                  {
                     switchAnimation("boss_idle","boss_weakened");
                     addFrameHandler("end","boss_weakened",switchIdle);
                  }
                  else
                  {
                     switchAnimation("boss_hurt","boss_weakened");
                     addFrameHandler("end","boss_weakened",switchIdle);
                  }
               }
               break;
            case "boss_idleWeakened":
               if(!_stateSetup)
               {
                  _stateSetup = true;
               }
               _stateTime += time;
               if(_stateTime > 3)
               {
                  boss.state = "boss_die";
                  showWBCSwarm();
                  switchAnimation("boss_idleWeakened","boss_die");
                  addFrameHandler("end","boss_die",bossDead);
               }
               break;
            case "boss_hurt":
            case "boss_revive":
            case "boss_weakened":
            case "boss_die":
         }
      }
      
      private function showWBCSwarm() : void
      {
         var shipGroup:ShipGroup = super.group.getGroupById("shipGroup") as ShipGroup;
         shipGroup.createWhiteBloodCellSwarm(new Spatial(1540,450));
      }
      
      private function bossDead() : void
      {
         this._scene.shellApi.completeEvent("intestine_boss_defeated");
         this._scene.shellApi.triggerEvent("boss_battle_ended");
         var shipGroup:ShipGroup = super.group.getGroupById("shipGroup") as ShipGroup;
         shipGroup.whiteBloodCellExit();
         var bossNode:IntestineBossNode = _bossNodes.head as IntestineBossNode;
         var dieTimeline:Entity = _scene.getEntityById("boss_die",bossNode.entity);
         dieTimeline.get(Sleep).sleeping = true;
         var sceneExit:Entity = _scene.getEntityById("doorBloodStream");
         Sleep(sceneExit.get(Sleep)).sleeping = false;
         _scene.addSceneItem("scalpel",1500,580);
      }
      
      private function resumeIdle() : void
      {
         var bossNode:IntestineBossNode = _bossNodes.head as IntestineBossNode;
         var tentacle:Entity = _scene.getEntityById("tentacle",bossNode.entity);
         var damageTarget:DamageTarget = tentacle.get(DamageTarget) as DamageTarget;
         if(damageTarget != null)
         {
            if(damageTarget.damage < damageTarget.maxDamage)
            {
               switchAnimation("boss_hurt","boss_idle");
            }
         }
      }
      
      private function switchIdle() : void
      {
         var bossNode:IntestineBossNode = _bossNodes.head as IntestineBossNode;
         bossNode.intestineBoss.state = "boss_idleWeakened";
         switchAnimation("boss_weakened","boss_idleWeakened");
      }
      
      private function unlockPlayer() : void
      {
         _scene.lockControls(false);
         var cameraSystem:CameraSystem = _scene.getSystem(CameraSystem) as CameraSystem;
         cameraSystem.target = _scene.shellApi.player.get(Spatial);
         cameraSystem.rate = 0.2;
      }
      
      private function retract() : void
      {
         var bossNode:IntestineBossNode = _bossNodes.head as IntestineBossNode;
         var tentacle:Entity = _scene.getEntityById("tentacle",bossNode.entity);
         var spatial:Spatial = tentacle.get(Spatial);
         var sleep:Sleep = tentacle.get(Sleep);
         var tween:Tween = tentacle.get(Tween);
         if(spatial.scaleY == -1)
         {
            tween.to(spatial,0.5,{
               "delay":1,
               "y":spatial.y - 400,
               "onComplete":hidden
            });
         }
         else
         {
            tween.to(spatial,0.5,{
               "delay":1,
               "y":spatial.y + 400,
               "onComplete":hidden
            });
         }
      }
      
      private function strike() : void
      {
         var bossNode:IntestineBossNode = _bossNodes.head as IntestineBossNode;
         var tentacle:Entity = _scene.getEntityById("tentacle",bossNode.entity);
         var spatial:Spatial = tentacle.get(Spatial);
         var sleep:Sleep = tentacle.get(Sleep);
         var tween:Tween = tentacle.get(Tween);
         if(spatial.scaleY == -1)
         {
            tween.to(spatial,0.5,{
               "y":spatial.y + spatial.height * 0.65,
               "onComplete":retract
            });
         }
         else
         {
            tween.to(spatial,0.5,{
               "y":spatial.y - spatial.height * 0.65,
               "onComplete":retract
            });
         }
      }
      
      private function hidden() : void
      {
         var bossNode:IntestineBossNode = _bossNodes.head as IntestineBossNode;
         var tentacle:Entity = _scene.getEntityById("tentacle",bossNode.entity);
         var spatial:Spatial = tentacle.get(Spatial);
         var sleep:Sleep = tentacle.get(Sleep);
         var damageTarget:DamageTarget = tentacle.get(DamageTarget) as DamageTarget;
         if(!bossNode.intestineBoss.vulnerableToTarget)
         {
            bossNode.intestineBoss.state = "boss_idle";
         }
         sleep.sleeping = true;
      }
      
      private function handleEmerged() : void
      {
         var bossNode:IntestineBossNode = _bossNodes.head as IntestineBossNode;
         var boss:IntestineBoss = bossNode.intestineBoss;
         var cameraZoom:CameraZoomSystem = _scene.getSystem(CameraZoomSystem) as CameraZoomSystem;
         cameraZoom.scaleTarget = 1;
         cameraZoom.scaleRate = 0.008;
         addFrameHandler("end","boss_intro",begin);
      }
      
      private function begin() : void
      {
         var bossNode:IntestineBossNode = _bossNodes.head as IntestineBossNode;
         var boss:IntestineBoss = bossNode.intestineBoss;
         boss.state = "begin";
      }
      
      private function addFrameHandler(label:String, state:String, handler:Function) : void
      {
         var bossNode:IntestineBossNode = _bossNodes.head as IntestineBossNode;
         var timelineEntity:Entity = _scene.getEntityById(state,bossNode.entity);
         var timeline:Timeline = timelineEntity.get(Timeline);
         timeline.handleLabel(label,handler);
      }
      
      private function switchAnimation(current:String, next:String) : void
      {
         var bossNode:IntestineBossNode = _bossNodes.head as IntestineBossNode;
         var timelineEntity:Entity = _scene.getEntityById(current);
         var sleep:Sleep = timelineEntity.get(Sleep);
         sleep.sleeping = true;
         timelineEntity = _scene.getEntityById(next,bossNode.entity);
         sleep = timelineEntity.get(Sleep);
         sleep.sleeping = false;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _bossNodes = systemManager.getNodeList(IntestineBossNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(IntestineBossNode);
         super.removeFromEngine(systemManager);
      }
   }
}

