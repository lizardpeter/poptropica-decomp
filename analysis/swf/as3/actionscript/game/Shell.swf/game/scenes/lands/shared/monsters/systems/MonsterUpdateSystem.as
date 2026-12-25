package game.scenes.lands.shared.monsters.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.creators.scene.HitCreator;
   import game.data.scene.hit.HazardHitData;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.components.Life;
   import game.scenes.lands.shared.components.LightningStrike;
   import game.scenes.lands.shared.components.LightningTarget;
   import game.scenes.lands.shared.monsters.MonsterFollow;
   import game.scenes.lands.shared.monsters.MonsterWander;
   import game.scenes.lands.shared.monsters.components.LandMonster;
   import game.scenes.lands.shared.monsters.nodes.MonsterNode;
   import game.scenes.virusHunter.heart.components.ColorBlink;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.SkinUtils;
   
   public class MonsterUpdateSystem extends System
   {
      
      private const ATTACK_RANGE:int = 90000;
      
      private const FOLLOW_RANGE:int = 40000;
      
      private const MAX_SIGHT_RANGE:int = 360000;
      
      private var monsterList:NodeList;
      
      private var landData:LandGameData;
      
      private var player:Entity;
      
      private var curStrikeTarget:Entity;
      
      private var curStrikeTime:Number;
      
      private var hungerTimer:Number;
      
      public function MonsterUpdateSystem(landGroup:LandGroup)
      {
         super();
         landGroup.onLeaveScene.add(this.destroyMonsters);
         this.landData = landGroup.gameData;
         this.player = landGroup.curScene.player;
         this.hungerTimer = 0;
      }
      
      override public function update(time:Number) : void
      {
         var mood:int = 0;
         var node:MonsterNode = null;
         hungerTimer += time;
         if(hungerTimer >= 1)
         {
            hungerTimer = 0;
         }
         node = this.monsterList.head;
         for(; node; node = node.next)
         {
            if(node.entity.sleeping)
            {
               continue;
            }
            if(hungerTimer == 0)
            {
               node.monster.hunger++;
               if(node.monster.hunger > 1000)
               {
                  if(Math.random() < 0.1)
                  {
                     node.monster.mood--;
                  }
               }
            }
            if(node.monster.action == 4)
            {
               node.monster.actionTime += time;
               if(node.monster.actionTime > 5)
               {
                  this.resetState(node);
               }
               continue;
            }
            switch(node.monster.hostility - 1)
            {
               case 0:
                  this.doMonsterMean(node);
                  break;
               case 1:
                  this.doMonsterNeutral(node);
                  break;
               case 2:
                  this.doMonsterNice(node);
                  break;
               default:
                  this.resetState(node);
            }
         }
      }
      
      private function doMonsterMean(node:MonsterNode) : void
      {
         var pSpatial:Spatial = null;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var follow:MonsterFollow = null;
         var monster:LandMonster = node.monster;
         if(monster.mood > 25)
         {
            this.resetState(node);
         }
         switch(monster.action - 1)
         {
            case 0:
               pSpatial = this.player.get(Spatial);
               dx = pSpatial.x - node.spatial.x;
               dy = pSpatial.y - node.spatial.y;
               if(dx * dx + dy * dy < 90000)
               {
                  node.entity.remove(MonsterWander);
                  monster.action = 2;
                  follow = node.entity.get(MonsterFollow) as MonsterFollow;
                  if(follow)
                  {
                     follow.target = this.player;
                  }
                  else
                  {
                     node.entity.add(new MonsterFollow(this.player),MonsterFollow);
                  }
                  SkinUtils.setSkinPart(node.entity,"mouth","hyde");
               }
               break;
            case 1:
               break;
            default:
               monster.action = 1;
               node.entity.add(new MonsterWander(),MonsterWander);
         }
      }
      
      private function doMonsterNeutral(node:MonsterNode) : void
      {
         var monster:LandMonster = node.monster;
         if(monster.mood < 25)
         {
            monster.hostility = 1;
            return;
         }
         if(monster.mood > 40)
         {
            monster.hostility = 3;
            return;
         }
         switch(monster.action - 1)
         {
            case 0:
               break;
            default:
               monster.action = 1;
               node.entity.add(new MonsterWander(),MonsterWander);
         }
      }
      
      private function doMonsterNice(node:MonsterNode) : void
      {
         var pSpatial:Spatial = null;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var follow:MonsterFollow = null;
         var monster:LandMonster;
         switch((monster = node.monster).action - 1)
         {
            case 0:
               pSpatial = player.get(Spatial);
               dx = pSpatial.x - node.spatial.x;
               dy = pSpatial.y - node.spatial.y;
               if(dx * dx + dy * dy < 40000 && 54 * Math.random() < monster.mood)
               {
                  node.entity.remove(MonsterWander);
                  follow = node.entity.get(MonsterFollow) as MonsterFollow;
                  if(follow)
                  {
                     follow.target = this.player;
                  }
                  else
                  {
                     node.entity.add(new MonsterFollow(this.player),MonsterFollow);
                  }
                  monster.action = 3;
               }
               break;
            case 2:
               if(42 * Math.random() > monster.mood)
               {
                  follow = node.entity.get(MonsterFollow);
                  if(follow)
                  {
                     follow._target = null;
                  }
                  monster.action = 1;
                  node.entity.add(new MonsterWander(),MonsterWander);
               }
               break;
            default:
               monster.action = 1;
               node.entity.add(new MonsterWander(),MonsterWander);
         }
      }
      
      private function doStrikeMonster(monster:Entity, strike:LightningStrike) : void
      {
         var life:Life = monster.get(Life);
         if(life == null)
         {
            return;
         }
         CharUtils.setState(monster,"hurt");
         var monsterData:LandMonster = monster.get(LandMonster) as LandMonster;
         if(monsterData != null)
         {
            monsterData.mood -= 10;
            if(monsterData.mood < 0)
            {
               monsterData.mood = 0;
            }
         }
         if(life.hittable)
         {
            life.hit(10);
            AudioUtils.play(this.group,"effects/electric_zap_03.mp3",1,false,"effects");
         }
         var blink:ColorBlink = monster.get(ColorBlink);
         if(blink)
         {
            blink.start();
            blink.repeat = false;
         }
         var motion:Motion = monster.get(Motion);
         motion.velocity.x = strike.strike_dx * 800;
         motion.velocity.y = strike.strike_dy * 800;
         motion.acceleration.x = 0;
         motion.acceleration.y = 0;
      }
      
      private function startMean(entity:Entity) : void
      {
         var hitCreator:HitCreator = new HitCreator();
         var hitData:HazardHitData = new HazardHitData();
         hitData.type = "guardHit";
         hitData.knockBackCoolDown = 0.75;
         hitData.knockBackVelocity = new Point(1800,500);
         hitData.velocityByHitAngle = false;
         entity = hitCreator.makeHit(entity,"hazard",hitData,this.group);
         SkinUtils.setSkinPart(entity,"eyes","monster");
      }
      
      private function resetState(node:MonsterNode) : void
      {
         var mood:int = node.monster.mood;
         if(mood < 25)
         {
            if(node.monster.hostility != 1)
            {
               node.monster.hostility = 1;
               this.startMean(node.entity);
            }
         }
         else if(mood < 40)
         {
            if(node.monster.hostility != 2)
            {
               node.monster.hostility = 2;
            }
         }
         else if(node.monster.hostility != 3)
         {
            node.monster.hostility = 3;
         }
         node.monster.action = 0;
      }
      
      public function destroyMonsters() : void
      {
         var node:MonsterNode = null;
         node = this.monsterList.head;
         while(node)
         {
            node.entity.sleeping = true;
            if(!node.monster.multiScene)
            {
               this.group.removeEntity(node.entity,true);
            }
            node = node.next;
         }
      }
      
      private function monsterAdded(node:MonsterNode) : void
      {
         var display:DisplayObjectContainer = (node.entity.get(Display) as Display).displayObject as DisplayObjectContainer;
         var target:LightningTarget = new LightningTarget(display,0.05);
         target.strikeFunc = this.doStrikeMonster;
         node.entity.add(target,LightningTarget);
      }
      
      private function monsterRemoved(node:MonsterNode) : void
      {
         var target:LightningTarget = node.entity.get(LightningTarget) as LightningTarget;
         target.enabled = false;
         target.strikeFunc = null;
         node.entity.remove(LightningTarget);
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var node:MonsterNode = null;
         this.monsterList = systemManager.getNodeList(MonsterNode);
         node = this.monsterList.head;
         while(node)
         {
            this.monsterAdded(node);
            node = node.next;
         }
         this.monsterList.nodeAdded.add(this.monsterAdded);
         this.monsterList.nodeRemoved.add(this.monsterRemoved);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.monsterList.nodeAdded.remove(this.monsterAdded);
         this.monsterList.nodeRemoved.remove(this.monsterRemoved);
      }
   }
}

