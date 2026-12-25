package game.scenes.lands.shared.monsters.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandClock;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.TileBitmapHits;
   import game.scenes.lands.shared.components.LightningStrike;
   import game.scenes.lands.shared.components.LightningTarget;
   import game.scenes.lands.shared.components.SimpleTarget;
   import game.scenes.lands.shared.monsters.components.PixieMonster;
   import game.scenes.lands.shared.monsters.nodes.PixieMonsterNode;
   
   public class PixieMonsterSystem extends System
   {
      
      private var pixies:NodeList;
      
      private var tileHits:TileBitmapHits;
      
      private var player:Entity;
      
      private var clock:LandClock;
      
      public function PixieMonsterSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var pixie:PixieMonster = null;
         var node:PixieMonsterNode = null;
         if(this.player.sleeping)
         {
            return;
         }
         if(this.pixies.head == null)
         {
            if(!this.clock.isNight())
            {
               this.group.removeSystem(this,true);
            }
            return;
         }
         node = this.pixies.head;
         for(; node; node = node.next)
         {
            pixie = node.pixie;
            if(++pixie.waitThink < 10)
            {
               continue;
            }
            pixie.waitThink = 0;
            if(pixie.blocked)
            {
               if(Math.random() < 0.1)
               {
                  this.forceTarget(node,node.spatial.x - 64 + 128 * Math.random(),node.spatial.y - 32 * Math.random());
               }
               continue;
            }
            if(pixie.state != 4 && !this.clock.isNight())
            {
               this.beginLeaveScene(node);
               continue;
            }
            switch(pixie.state - 1)
            {
               case 0:
                  this.doWander(node);
                  break;
               case 1:
                  this.doAttackPlayer(node);
                  break;
               case 2:
                  this.doFleePlayer(node);
                  break;
               case 3:
                  if(node.spatial.y < -10)
                  {
                     this.group.removeEntity(node.entity,true);
                  }
                  else
                  {
                     node.target.targetY = -100;
                  }
            }
         }
      }
      
      private function doFleePlayer(node:PixieMonsterNode) : void
      {
         var pSpatial:Spatial = player.get(Spatial);
         var sp:Spatial = node.spatial;
         var dx:Number = pSpatial.x - sp.x;
         var dy:Number = pSpatial.y - sp.y;
         var d:Number = dx * dx + dy * dy;
         if(d > 810000)
         {
            (node.display.displayObject as MovieClip).pixie.gotoAndStop(1);
            node.pixie.state = 1;
         }
         else
         {
            d = Math.sqrt(d);
            if(d < 1)
            {
               dx = Math.random();
               dy = 1 - dx;
               d = 1;
            }
            else
            {
               dx /= d;
               dy /= d;
            }
            this.tryRetarget(node,sp.x - 400 * dx,sp.y - 400 * dy);
         }
      }
      
      private function doAttackPlayer(node:PixieMonsterNode) : void
      {
         var pSpatial:Spatial = player.get(Spatial);
         var sp:Spatial = node.spatial;
         var d1:Number = pSpatial.x - sp.x;
         var d2:Number = pSpatial.y - sp.y;
         d1 = d1 * d1 + d2 * d2;
         if(d1 > 250000)
         {
            node.pixie.state = 1;
         }
         else if(d1 < 900)
         {
            this.stealPoptanium(node);
         }
         else
         {
            this.tryRetarget(node,pSpatial.x,pSpatial.y);
         }
      }
      
      private function onLightningStrike(entity:Entity, strike:LightningStrike) : void
      {
         var sp:Spatial = null;
         var pixie:PixieMonster = entity.get(PixieMonster);
         var clip:MovieClip = ((entity.get(Display) as Display).displayObject as MovieClip).pixie;
         if(clip.currentFrame == 2)
         {
            clip.gotoAndStop(1);
            sp = entity.get(Spatial);
            (this.group as LandGroup).spawnPoptanium(sp.x,sp.y,10);
         }
         var target:SimpleTarget = entity.get(SimpleTarget);
         if(target)
         {
            target.vx += strike.strike_dx * 12;
            target.vy += strike.strike_dy * 12;
         }
         (entity.get(LightningTarget) as LightningTarget).enabled = false;
         pixie.state = 4;
         target.targetY = -100;
      }
      
      private function stealPoptanium(node:PixieMonsterNode) : void
      {
         (node.display.displayObject as MovieClip).pixie.gotoAndStop(2);
         node.pixie.state = 3;
         (this.group as LandGroup).losePoptanium(node.spatial.x,node.spatial.y,10);
      }
      
      private function doWander(node:PixieMonsterNode) : void
      {
         var pSpatial:Spatial = player.get(Spatial);
         var sp:Spatial = node.spatial;
         var d1:Number = pSpatial.x - sp.x;
         var d2:Number = pSpatial.y - sp.y;
         if(d1 * d1 + d2 * d2 < 250000)
         {
            node.pixie.state = 2;
         }
         else if(Math.random() < 0.1)
         {
            this.tryRetarget(node,sp.x - 400 + 800,sp.y - 400 + 800 * Math.random());
         }
      }
      
      private function forceTarget(node:PixieMonsterNode, tX:Number, tY:Number) : void
      {
         node.target.targetX = tX;
         node.target.targetY = tY;
         var blocked:Boolean = this.tileHits.lineTest(node.spatial.x,node.spatial.y,new Point(tX,tY));
         if(!blocked)
         {
            node.pixie.blocked = false;
         }
      }
      
      private function tryRetarget(node:PixieMonsterNode, tX:Number, tY:Number) : void
      {
         var targetPt:Point = new Point(tX,tY);
         var blocked:Boolean = this.tileHits.lineTest(node.spatial.x,node.spatial.y,targetPt);
         if(blocked)
         {
            if(targetPt.x == node.spatial.x && targetPt.y == node.spatial.y)
            {
               node.pixie.blocked = true;
               return;
            }
         }
         node.target.targetX = targetPt.x;
         node.target.targetY = targetPt.y;
      }
      
      private function beginLeaveScene(node:PixieMonsterNode) : void
      {
         this.tryRetarget(node,node.spatial.x,-100);
         node.pixie.state = 4;
      }
      
      private function onPixieAdded(node:PixieMonsterNode) : void
      {
         (node.display.displayObject as MovieClip).pixie.gotoAndStop(1);
         node.lightningTarget.strikeFunc = this.onLightningStrike;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.pixies = systemManager.getNodeList(PixieMonsterNode);
         this.pixies.nodeAdded.add(this.onPixieAdded);
         var landGroup:LandGroup = this.group as LandGroup;
         var gd:LandGameData = landGroup.gameData;
         this.tileHits = gd.tileHits;
         this.clock = gd.clock;
         this.player = landGroup.getPlayer();
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.tileHits = null;
         this.pixies.nodeAdded.remove(this.onPixieAdded);
         this.pixies = null;
      }
   }
}

