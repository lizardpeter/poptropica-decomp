package game.scenes.virusHunter.foreArm.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Audio;
   import engine.components.EntityType;
   import engine.components.Tween;
   import engine.util.Command;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.hit.Mover;
   import game.components.hit.Radial;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.foreArm.components.BossSpawn;
   import game.scenes.virusHunter.foreArm.components.Cut;
   import game.scenes.virusHunter.foreArm.components.ForeArmState;
   import game.scenes.virusHunter.foreArm.nodes.CutNode;
   import game.scenes.virusHunter.foreArm.nodes.ForeArmStateNode;
   import game.scenes.virusHunter.shared.ShipGroup;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.scenes.virusHunter.shared.components.EnemySpawn;
   import game.scenes.virusHunter.shared.components.JoesHealth;
   import game.scenes.virusHunter.shared.components.KillCount;
   import game.scenes.virusHunter.shared.nodes.JoesHealthNode;
   import game.scenes.virusHunter.shared.nodes.KillCountNode;
   import game.scenes.virusHunter.shared.nodes.SceneWeaponTargetNode;
   import game.systems.GameSystem;
   import game.util.ClassUtils;
   import game.util.SceneUtil;
   import org.osflash.signals.Signal;
   
   public class ForeArmTargetSystem extends GameSystem
   {
      
      private static const CALCIFICATION:String = "calc";
      
      private static const CALC_HIT:String = "stone_impact_01.mp3";
      
      private static const BOSS_SPAWN:String = "enemySpawn";
      
      private static const NERVE:String = "nerve";
      
      private static const BLOOD_FLOW:String = "bloodFlow";
      
      private static const BLOOD_LOSE_DAMAGE:uint = 5;
      
      private static const BOSS_HIT:String = "squish_09.mp3";
      
      private static const BOSS_DEAD:String = "squish_10.mp3";
      
      private static const CUT_HEALED:String = "squish_07.mp3";
      
      private static const CUT_HIT:String = "squish_08.mp3";
      
      public var _triggerVictoryPopup:Signal;
      
      public var _triggerShockSpawn:Signal;
      
      private var _events:VirusHunterEvents;
      
      private var _scene:ShipScene;
      
      private var _shipGroup:ShipGroup;
      
      private var _cutNodes:NodeList;
      
      private var _joesHealthNode:NodeList;
      
      private var _foreArmStateNodes:NodeList;
      
      private var _killCountNodes:NodeList;
      
      private var _cutsHealed:int = 0;
      
      public function ForeArmTargetSystem(scene:ShipScene, shipGroup:ShipGroup)
      {
         super(SceneWeaponTargetNode,updateNode);
         _scene = scene;
         _shipGroup = shipGroup;
         _triggerVictoryPopup = new Signal();
         _triggerShockSpawn = new Signal();
      }
      
      private function updateNode(node:SceneWeaponTargetNode, time:Number) : void
      {
         var cutNode:CutNode = null;
         var tween:Tween = null;
         var hitId:String = null;
         var art:Entity = null;
         var entity:Entity = null;
         var state:String = null;
         var timeline:Timeline = null;
         var damageTarget:DamageTarget = null;
         var joesHealth:JoesHealth = null;
         var barDisplay:MovieClip = null;
         var dmg:Number = NaN;
         var mover:Mover = null;
         var target:Entity = null;
         var bossSpawn:BossSpawn = null;
         var sound:String = null;
         var audio:Audio = null;
         var id:String = null;
         var cut:Cut = null;
         var number:int = 0;
         var locked:Entity = null;
         var joesHealthNode:JoesHealthNode = _joesHealthNode.head;
         var foreArmStateNode:ForeArmStateNode = _foreArmStateNodes.head as ForeArmStateNode;
         var foreArmState:ForeArmState = foreArmStateNode.foreArmState;
         var killCount:KillCount = _killCountNodes.head.killCount;
         if(joesHealthNode)
         {
            joesHealth = joesHealthNode.joesHealth;
            barDisplay = MovieClip(joesHealthNode.display.displayObject).bar;
            joesHealth.timer++;
            if(joesHealth.timer >= joesHealth.timerWait)
            {
               joesHealth.damageTick = true;
               joesHealth.timer = 0;
            }
            cutNode = _cutNodes.head;
            while(cutNode)
            {
               if(cutNode.cut.state == "sealed" && cutNode.cut.health < cutNode.cut.maxHealth)
               {
                  hitId = removeTarget(cutNode.id.id);
                  dmg = Math.ceil(cutNode.cut.health);
                  art = _scene.getEntityById(hitId + "Art");
                  switch(dmg)
                  {
                     case 3:
                        state = "firstDamage";
                        break;
                     case 2:
                        state = "secondDamage";
                        break;
                     case 1:
                        state = "thirdDamage";
                        break;
                     case 0:
                        state = "fullyOpen";
                  }
                  timeline = art.get(Timeline);
                  timeline.gotoAndStop(state);
                  if(cutNode.cut.health < 0)
                  {
                     entity = _scene.getEntityById(hitId);
                     cutNode.cut.health = 0;
                     cutNode.damageTarget.damage = 0;
                     _cutsHealed--;
                     cutNode.cut.state = "open";
                     cutNode.damageTarget.isTriggered = false;
                     _shipGroup.addSpawn(cutNode.entity,"redBloodCell",3,new Point(80,40),new Point(-30,-40),new Point(40,30),0.5);
                     mover = new Mover();
                     mover.acceleration = new Point(-400,150);
                     entity.add(mover);
                  }
               }
               else if(joesHealth.damageTick && cutNode.cut.state == "open")
               {
                  joesHealth.currentHealth -= 5;
                  joesHealth.percent = joesHealth.currentHealth / joesHealth.range;
                  barDisplay.scaleX = joesHealth.percent;
               }
               cutNode = cutNode.next;
            }
            if(joesHealth.currentHealth <= 0)
            {
               damageTarget = this.group.shellApi.player.get(DamageTarget);
               damageTarget.damage = damageTarget.maxDamage;
            }
            joesHealth.damageTick = false;
            if(foreArmState.state == "spawnsKilled" && _cutsHealed == 3)
            {
               _scene.removeEntity(joesHealthNode.entity);
               _triggerShockSpawn.dispatch();
               foreArmState.state = "battleWon";
            }
         }
         if(node.collider.isHit && !node.damageTarget.isTriggered)
         {
            hitId = removeTarget(node.id.id);
            entity = _scene.getEntityById(hitId);
            art = _scene.getEntityById(hitId + "Art");
            target = _scene.getEntityById(hitId + "Target");
            if(hitId.indexOf("enemySpawn") > -1)
            {
               if(node.collider.collider.get(EntityType).type == "scalpel" || node.collider.collider.get(EntityType).type == "basicGun")
               {
                  bossSpawn = art.get(BossSpawn);
                  if(bossSpawn)
                  {
                     if(bossSpawn.bossState != "dead" && bossSpawn.bossState != "wounded" && bossSpawn.bossState != "spawn" && bossSpawn.bossState != "hit")
                     {
                        if(node.damageTarget.damage >= node.damageTarget.maxDamage)
                        {
                           bossSpawn.bossState = "wounded";
                           timeline = art.get(Timeline);
                           timeline.gotoAndPlay("defeat");
                           sound = "squish_10.mp3";
                           audio = entity.get(Audio);
                           if(audio == null)
                           {
                              audio = new Audio();
                              entity.add(audio);
                           }
                           audio.play("effects/" + sound,false,"position");
                           SceneUtil.addTimedEvent(_shipGroup,new TimedEvent(2,1,Command.create(_scene.removeEntity,entity)));
                        }
                        else
                        {
                           bossSpawn.bossState = "hit";
                           timeline = art.get(Timeline);
                           timeline.gotoAndPlay("hit");
                           sound = "squish_09.mp3";
                           audio = entity.get(Audio);
                           if(audio == null)
                           {
                              audio = new Audio();
                              entity.add(audio);
                           }
                           audio.play("effects/" + sound,false,"position");
                        }
                     }
                  }
               }
            }
            else if(hitId.indexOf("bloodFlow") > -1 && node.collider.collider.get(EntityType).type == "goo")
            {
               if(node.damageTarget.damage >= node.damageTarget.maxDamage)
               {
                  art = _scene.getEntityById(hitId + "Art");
                  id = hitId.slice(9,10);
                  timeline = art.get(Timeline);
                  timeline.gotoAndPlay("startFill");
                  entity.remove(Mover);
                  node.damageTarget.isTriggered = true;
                  cut = target.get(Cut);
                  cut.state = "sealed";
                  cut.health = cut.maxHealth;
                  _cutsHealed++;
                  target.remove(EnemySpawn);
                  audio = entity.get(Audio);
                  sound = "squish_07.mp3";
                  if(audio == null)
                  {
                     audio = new Audio();
                     entity.add(audio);
                  }
                  audio.play("effects/" + sound,false,"position");
               }
               else
               {
                  sound = "squish_08.mp3";
                  if(audio == null)
                  {
                     audio = new Audio();
                     entity.add(audio);
                  }
                  audio.play("effects/" + sound,false,"position");
               }
            }
            if(hitId.indexOf("calc") > -1 && node.collider.collider.get(EntityType).type == "scalpel")
            {
               if(node.damageTarget.damage >= node.damageTarget.maxDamage)
               {
                  entity.remove(Radial);
                  node.damageTarget.isTriggered = true;
                  tween = new Tween();
                  node.entity.add(tween);
                  removeEntity(node.entity);
                  timeline = art.get(Timeline);
                  timeline.gotoAndPlay("break");
                  killCount.count["calcium"]++;
                  if(killCount.count["calcium"] == 6)
                  {
                     _scene.shellApi.completeEvent("calcification_removed");
                     _scene.playMessage("arm_resolved",false,"arm_resolved");
                  }
               }
               sound = "stone_impact_01.mp3";
               audio = entity.get(Audio);
               if(audio == null)
               {
                  audio = new Audio();
                  entity.add(audio);
               }
               if(!audio.isPlaying("effects/" + sound))
               {
                  audio.play("effects/" + sound,false,"position");
               }
            }
            if(foreArmState.state == "battleWon")
            {
               if(hitId.indexOf("nerve") > -1 && node.collider.collider.get(EntityType).type == "shock")
               {
                  for(number = 1; number < 3; )
                  {
                     entity = _scene.getEntityById("muscle" + number + "Art");
                     timeline = entity.get(Timeline);
                     timeline.paused = false;
                     entity = _scene.getEntityById("nerve" + number + "Target");
                     _scene.removeEntity(entity);
                     _scene.shellApi.triggerEvent("muscle_contract");
                     number++;
                  }
                  node.damageTarget.isTriggered = true;
                  locked = _scene.getEntityById("musclesLocked");
                  locked.remove(Radial);
                  _triggerVictoryPopup.dispatch();
               }
            }
         }
      }
      
      private function reloadScene() : void
      {
         _scene.shellApi.setUserField("damage",0,_scene.shellApi.island);
         _scene.shellApi.loadScene(ClassUtils.getClassByObject(_scene),_scene.shellApi.profileManager.active.lastX,_scene.shellApi.profileManager.active.lastY);
      }
      
      private function removeEntity(entity:Entity) : void
      {
         _scene.removeEntity(entity);
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _cutNodes = systemManager.getNodeList(CutNode);
         _joesHealthNode = systemManager.getNodeList(JoesHealthNode);
         _foreArmStateNodes = systemManager.getNodeList(ForeArmStateNode);
         _killCountNodes = systemManager.getNodeList(KillCountNode);
         _events = group.shellApi.islandEvents as VirusHunterEvents;
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(SceneWeaponTargetNode);
         systemManager.releaseNodeList(CutNode);
         systemManager.releaseNodeList(JoesHealthNode);
         systemManager.releaseNodeList(ForeArmStateNode);
         super.removeFromEngine(systemManager);
      }
      
      private function removeTarget(id:String) : String
      {
         var index:Number = id.indexOf("Target");
         return id.slice(0,index);
      }
   }
}

