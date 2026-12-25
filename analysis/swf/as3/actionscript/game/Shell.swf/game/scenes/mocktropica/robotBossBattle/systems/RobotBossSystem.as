package game.scenes.mocktropica.robotBossBattle.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.Node;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.Scene;
   import engine.systems.CameraSystem;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   import game.components.entity.VariableTimeline;
   import game.data.TimedEvent;
   import game.scenes.mocktropica.robotBossBattle.classes.State;
   import game.scenes.mocktropica.robotBossBattle.components.Motion3D;
   import game.scenes.mocktropica.robotBossBattle.components.MoveTarget3D;
   import game.scenes.mocktropica.robotBossBattle.components.RobotBoss;
   import game.scenes.mocktropica.robotBossBattle.components.StateMachine;
   import game.scenes.mocktropica.robotBossBattle.components.Track3D;
   import game.scenes.mocktropica.robotBossBattle.components.ZDepthNumber;
   import game.scenes.mocktropica.robotBossBattle.nodes.CoinShotNode;
   import game.scenes.mocktropica.robotBossBattle.nodes.RobotBossNode;
   import game.scenes.mocktropica.robotBossBattle.nodes.RobotPlayerNode;
   import game.util.SceneUtil;
   
   public class RobotBossSystem extends System
   {
      
      public var onBossDestroyed:Function;
      
      private var bossList:NodeList;
      
      private var coinList:NodeList;
      
      private var playerList:NodeList;
      
      private var camera:CameraSystem;
      
      public function RobotBossSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var node:RobotBossNode = null;
         node = this.bossList.head;
         while(node)
         {
            node.spatial.rotation = node.motion.velocity.x * 30 / node.motion.maxSpeed;
            node.boss.timer -= time;
            if(node.zdepth.z > 800)
            {
               node.zdepth.z = 800;
            }
            else if(node.zdepth.z < 180)
            {
               node.zdepth.z = 180;
            }
            switch(node.machine.currentState.id)
            {
               case "idle":
                  node.boss.dodgeTimer -= time;
                  this.doIdle(node);
                  break;
               case "dodge":
                  if(node.life.alive == false)
                  {
                     this.bossDied(node);
                  }
                  break;
               case "boulder_idle":
                  this.doBoulderIdle(node);
                  break;
               case "boulder_throw":
                  this.checkBoulderFrame(node);
                  break;
               case "missile":
                  this.checkMissileFrame(node);
            }
            node = node.next;
         }
      }
      
      private function robotStateChanged(entity:Entity, newState:State) : void
      {
         var tl:VariableTimeline = null;
         var robot:RobotBoss = entity.get(RobotBoss);
         var newDisplay:MovieClip = robot.getStateDisplay(newState.id);
         if(newDisplay != null)
         {
            this.swapDisplay(entity.get(Display),newDisplay);
            tl = entity.get(VariableTimeline);
            tl.resetWith(newDisplay);
            tl.gotoAndPlay(1);
         }
         switch(newState.id)
         {
            case "idle":
               robot.timer = 3;
               break;
            case "boulder_idle":
               super.group.shellApi.triggerEvent("boss_has_rock");
               robot.timer = 5;
               break;
            case "dodge":
               super.group.shellApi.triggerEvent("boss_flying");
               break;
            case "missile":
               super.group.shellApi.triggerEvent("launch_fists");
               tl.onTimelineEnd.addOnce(this.fireMissileDone);
               break;
            case "boulder_throw":
               super.group.shellApi.triggerEvent("throw_rock");
               tl.onTimelineEnd.addOnce(this.throwBoulderDone);
               break;
            case "killed":
               SceneUtil.setCameraTarget(this.group as Scene,entity);
               SceneUtil.addTimedEvent(group,new TimedEvent(0.4,8,Command.create(group.shellApi.triggerEvent,"boss_explodes")));
               tl.onTimelineEnd.addOnce(this.robotKilledDone);
         }
      }
      
      private function checkBoulderFrame(node:RobotBossNode) : void
      {
         if((node.display.displayObject as MovieClip).currentFrameLabel != "throwBoulder")
         {
            return;
         }
         var robotClip:MovieClip = node.display.displayObject as MovieClip;
         var src:MovieClip = robotClip.boulder;
         var boulderEntity:Entity = node.boss.boulder;
         var spatial:Spatial = boulderEntity.get(Spatial) as Spatial;
         var p:Point = robotClip.parent.globalToLocal(src.localToGlobal(new Point()));
         spatial.x = p.x;
         spatial.y = p.y;
         spatial.rotation = robotClip.rotation + src.rotation;
         (boulderEntity.get(ZDepthNumber) as ZDepthNumber).z = node.zdepth.z - 2;
         (boulderEntity.get(Display) as Display).visible = true;
         (boulderEntity.get(Sleep) as Sleep).sleeping = false;
         (boulderEntity.get(Motion3D) as Motion3D).velocity.z = -1500;
      }
      
      private function checkMissileFrame(node:RobotBossNode) : void
      {
         if((node.display.displayObject as MovieClip).currentFrameLabel != "fireHands")
         {
            return;
         }
         node.tracking.active = false;
         node.target.continuous = false;
         this.fireHandMissiles(node.display.displayObject as MovieClip,node.boss.leftHand,node.boss.rightHand,node.zdepth.z - 2);
      }
      
      private function fireHandMissiles(robotClip:MovieClip, leftMissile:Entity, rightMissile:Entity, z:Number) : void
      {
         var src:MovieClip = robotClip.leftHand;
         var spatial:Spatial = leftMissile.get(Spatial) as Spatial;
         var p:Point = robotClip.parent.globalToLocal(src.localToGlobal(new Point()));
         spatial.x = p.x;
         spatial.y = p.y;
         (leftMissile.get(ZDepthNumber) as ZDepthNumber).z = z;
         (leftMissile.get(Display) as Display).visible = true;
         (leftMissile.get(Sleep) as Sleep).sleeping = false;
         (leftMissile.get(Motion3D) as Motion3D).velocity.z = -1500;
         src = robotClip.rightHand;
         p.setTo(0,0);
         p = robotClip.parent.globalToLocal(src.localToGlobal(p));
         spatial = rightMissile.get(Spatial) as Spatial;
         spatial.x = p.x;
         spatial.y = p.y;
         (rightMissile.get(ZDepthNumber) as ZDepthNumber).z = z;
         (rightMissile.get(Display) as Display).visible = true;
         (rightMissile.get(Sleep) as Sleep).sleeping = false;
         (rightMissile.get(Motion3D) as Motion3D).velocity.z = -1500;
      }
      
      private function bossDied(node:RobotBossNode) : void
      {
         node.target.setTarget(node.spatial.x,node.spatial.y,node.zdepth.z);
         node.machine.setState("killed");
      }
      
      private function doIdle(node:RobotBossNode) : void
      {
         var r:Number = NaN;
         if(node.life.alive == false)
         {
            this.bossDied(node);
         }
         else if(!(node.boss.dodgeTimer <= 0 && this.checkDodge(node)))
         {
            if(node.boss.timer <= 0)
            {
               r = Math.random();
               if(r < 0.6)
               {
                  node.tracking.active = true;
                  node.target.continuous = true;
                  node.machine.setState("missile");
               }
               else
               {
                  this.startFetch(node);
               }
            }
         }
      }
      
      private function doBoulderIdle(node:RobotBossNode) : void
      {
         var dx:Number = NaN;
         var dy:Number = NaN;
         super.group.shellApi.triggerEvent("rocket_engines_01_loop");
         if(node.boss.timer <= 0)
         {
            node.tracking.active = false;
            node.target.continuous = false;
            node.machine.setState("boulder_throw");
         }
         else
         {
            dx = node.spatial.x - this.camera.center.x;
            dy = node.spatial.y - this.camera.center.y;
            if(Math.abs(dx) < 200 && Math.abs(dy) < 200)
            {
               node.tracking.active = false;
               node.target.continuous = false;
               node.machine.setState("boulder_throw");
            }
         }
      }
      
      private function checkDodge(node:RobotBossNode) : Boolean
      {
         var dy:Number = NaN;
         var dx:Number = NaN;
         var missile:* = null;
         var coinNode:CoinShotNode = null;
         var x:Number = node.spatial.x;
         var y:Number = node.spatial.y;
         coinNode = this.coinList.head;
         while(coinNode)
         {
            dx = x - coinNode.spatial.x;
            if(Math.abs(dx) <= node.hit.halfWidth)
            {
               dy = y - coinNode.spatial.y;
               if(Math.abs(dy) <= node.hit.halfHeight)
               {
                  this.startDodge(node,dx);
                  return true;
               }
            }
            coinNode = coinNode.next;
         }
         return false;
      }
      
      private function startDodge(node:RobotBossNode, dx:Number) : void
      {
         node.machine.pushState("dodge");
         node.boss.dodgeTimer = 2;
         var target:MoveTarget3D = node.target;
         if(dx < 0)
         {
            target.setTarget(Math.max(node.hit.halfWidth,node.spatial.x - 600),node.spatial.y,node.zdepth.z);
         }
         else
         {
            target.setTarget(Math.min(camera.areaWidth - node.hit.halfWidth,node.spatial.x + 600),node.spatial.y,node.zdepth.z);
         }
         node.target.acceleration = node.boss.dodgeAcceleration;
         target.onReachedTarget.addOnce(this.dodgeComplete);
      }
      
      private function dodgeComplete(e:Entity) : void
      {
         (e.get(MoveTarget3D) as MoveTarget3D).acceleration = (e.get(RobotBoss) as RobotBoss).moveAcceleration;
         (e.get(StateMachine) as StateMachine).popState();
      }
      
      private function startFetch(node:RobotBossNode) : void
      {
         node.target.setTarget(node.spatial.x,-3 * node.spatial.height,node.zdepth.z);
         node.target.onReachedTarget.addOnce(this.fetchOffscreen);
         node.machine.setState("fetch_boulder");
      }
      
      private function fetchOffscreen(e:Entity) : void
      {
         var fetchAnimation:Entity = (e.get(RobotBoss) as RobotBoss).fetchAnimation;
         var display:Display = fetchAnimation.get(Display);
         display.visible = true;
         var tl:VariableTimeline = fetchAnimation.get(VariableTimeline);
         tl.gotoAndPlay(1);
         super.group.shellApi.triggerEvent("boss_dash");
      }
      
      private function fetchAnimationDone(animationEntity:Entity, tl:VariableTimeline, robotEntity:Entity) : void
      {
         var clip:MovieClip = (robotEntity.get(RobotBoss) as RobotBoss).getStateDisplay("boulder_idle");
         this.swapDisplay(robotEntity.get(Display),clip);
         (robotEntity.get(Motion3D) as Motion3D).zeroMotion();
         var tl2:VariableTimeline = robotEntity.get(VariableTimeline);
         tl2.resetWith(clip);
         tl2.gotoAndPlay(1);
         var display:Display = animationEntity.get(Display);
         display.visible = false;
         var sp:Spatial = robotEntity.get(Spatial);
         var target:MoveTarget3D = robotEntity.get(MoveTarget3D);
         sp.y = this.camera.areaHeight + 2 * sp.height;
         target.setTarget(sp.x,this.camera.areaHeight / 2,180 + Math.random() * (800 - 180));
         target.onReachedTarget.addOnce(this.fetchOnscreen);
      }
      
      private function fetchOnscreen(e:Entity) : void
      {
         (e.get(StateMachine) as StateMachine).setState("boulder_idle");
         (e.get(Track3D) as Track3D).active = true;
         (e.get(MoveTarget3D) as MoveTarget3D).continuous = true;
      }
      
      private function fireMissileDone(entity:Entity, tl:VariableTimeline) : void
      {
         var machine:StateMachine = entity.get(StateMachine);
         machine.setState("idle");
      }
      
      private function throwBoulderDone(e:Entity, tl:VariableTimeline) : void
      {
         (e.get(StateMachine) as StateMachine).setState("idle");
      }
      
      private function swapDisplay(display:Display, newDisplay:DisplayObject) : void
      {
         var depth:int = 0;
         if(display.displayObject != newDisplay)
         {
            depth = display.container.getChildIndex(display.displayObject);
            display.container.removeChild(display.displayObject);
            display.displayObject = newDisplay;
            display.container.addChildAt(newDisplay,depth);
         }
      }
      
      private function robotKilledDone(entity:Entity, tl:VariableTimeline) : void
      {
         tl.playing = false;
         (entity.get(Display) as Display).visible = false;
         this.onBossDestroyed(entity);
      }
      
      private function nodeAdded(node:RobotBossNode) : void
      {
         node.machine.onStateChanged.add(this.robotStateChanged);
         node.machine.setState("idle");
         node.target.acceleration = node.boss.moveAcceleration;
         node.target.decceleration = node.boss.decceleration;
         node.motion.maxSpeed = node.boss.moveSpeed;
         var entity:Entity = node.boss.fetchAnimation;
         var display:Display = entity.get(Display);
         display.visible = false;
         var vt:VariableTimeline = new VariableTimeline();
         vt.loop = false;
         vt.gotoAndStop(1);
         vt.onTimelineEnd.add(Command.create(this.fetchAnimationDone,node.entity));
         entity.add(vt,VariableTimeline);
         node.spatial._updateHeight = node.spatial._updateWidth = false;
      }
      
      private function nodeRemoved(node:RobotBossNode) : void
      {
         node.boss.boulder = node.boss.leftHand = node.boss.rightHand = null;
         node.machine.onStateChanged.removeAll();
         node.target.onReachedTarget.removeAll();
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var node:Node = null;
         this.bossList = systemManager.getNodeList(RobotBossNode);
         node = this.bossList.head;
         while(node)
         {
            this.nodeAdded(node as RobotBossNode);
            node = node.next;
         }
         this.bossList.nodeAdded.add(this.nodeAdded);
         this.coinList = systemManager.getNodeList(CoinShotNode);
         this.playerList = systemManager.getNodeList(RobotPlayerNode);
         this.camera = systemManager.getSystem(CameraSystem) as CameraSystem;
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.coinList = null;
         this.playerList = null;
         this.bossList.nodeAdded.removeAll();
         this.bossList = null;
      }
   }
}

