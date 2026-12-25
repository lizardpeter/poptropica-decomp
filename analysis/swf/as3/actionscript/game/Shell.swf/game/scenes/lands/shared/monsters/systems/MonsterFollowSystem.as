package game.scenes.lands.shared.monsters.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.TileBitmapHits;
   import game.scenes.lands.shared.monsters.MonsterFollow;
   import game.scenes.lands.shared.monsters.nodes.MonsterFollowNode;
   
   public class MonsterFollowSystem extends System
   {
      
      private var monsterList:NodeList;
      
      private var tileHits:TileBitmapHits;
      
      private var landData:LandGameData;
      
      public function MonsterFollowSystem(landGroup:LandGroup)
      {
         super();
         this.landData = landGroup.gameData;
         this.tileHits = this.landData.tileHits;
      }
      
      override public function update(time:Number) : void
      {
         var follow:MonsterFollow = null;
         var tSpatial:* = null;
         var spatial:Spatial = null;
         var dy:int = 0;
         var d2:Number = NaN;
         var dx:int = 0;
         var destPoint:Point = null;
         var node:MonsterFollowNode = null;
         var distFactor:Number = NaN;
         node = this.monsterList.head;
         while(node)
         {
            if(!node.entity.sleeping)
            {
               follow = node.targetInfo;
               if(follow.targetMode == 0)
               {
                  node.entity.remove(MonsterFollow);
                  node.monster.action = 0;
               }
               else
               {
                  if(follow.targetMode == 1)
                  {
                     destPoint = this.targetEntity(follow);
                  }
                  else if(follow.targetMode == 2)
                  {
                     destPoint = this.targetTile(follow);
                  }
                  if(destPoint != null)
                  {
                     spatial = node.spatial;
                     dx = destPoint.x - spatial.x;
                     dy = destPoint.y - spatial.y;
                     d2 = dx * dx + dy * dy;
                     distFactor = d2 / follow._maxDistanceSqr;
                     if(distFactor > 1)
                     {
                        follow.clearTarget();
                        node.entity.remove(MonsterFollow);
                        node.monster.action = 0;
                        node.motionControl.maxVelocityX = 400;
                     }
                     else
                     {
                        if(d2 < follow._arriveDistanceSqr)
                        {
                           node.motionControl.maxVelocityX = 200;
                           follow._distCheckTime = 1;
                        }
                        else
                        {
                           if(distFactor < 0.6)
                           {
                              distFactor = 0.6;
                           }
                           node.motionControl.maxVelocityX = 400 * distFactor;
                           follow._distCheckTime = 1;
                        }
                        follow._destCheckTime -= time;
                        if(follow._destCheckTime <= 0 && Math.abs(dx) > 100)
                        {
                           if(destPoint.x > node.spatial.x)
                           {
                              this.tileHits.directionSearch(node.entity,node.spatial,1,3);
                           }
                           else
                           {
                              this.tileHits.directionSearch(node.entity,node.spatial,-1,3);
                           }
                           follow._destCheckTime = 0.2;
                        }
                     }
                  }
               }
            }
            node = node.next;
         }
      }
      
      private function targetEntity(follow:MonsterFollow) : Point
      {
         var tSpatial:Spatial = follow._targetSpatial;
         if(tSpatial == null)
         {
            tSpatial = follow._target.get(Spatial);
         }
         return new Point(tSpatial.x,tSpatial.y);
      }
      
      private function targetTile(follow:MonsterFollow) : Point
      {
         return this.tileHits.getTilePoint(follow._tileTarget.tile);
      }
      
      public function markFollowerMonsters(maxFollowers:int = 2) : void
      {
         var follow:MonsterFollow = null;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var node:MonsterFollowNode = null;
         var player:Entity = (this.group as LandGroup).getPlayer();
         var curFollows:int = 0;
         node = this.monsterList.head;
         while(node)
         {
            this.landData.sceneMustSave = true;
            if(node.monster.mood >= 40)
            {
               follow = node.targetInfo;
               if(follow.target == player)
               {
                  dx = node.spatial.x - follow._targetSpatial.x;
                  dy = node.spatial.y - follow._targetSpatial.y;
                  if(dx * dx + dy * dy <= 40000)
                  {
                     follow.player_dx = dx;
                     follow.player_dy = dy;
                     node.monster.multiScene = true;
                     node.entity.sleeping = true;
                     if(curFollows++ > maxFollowers)
                     {
                        return;
                     }
                  }
               }
            }
            node = node.next;
         }
      }
      
      public function placeFollowersInScene() : void
      {
         var follow:MonsterFollow = null;
         var node:MonsterFollowNode = null;
         node = this.monsterList.head;
         while(node)
         {
            if(node.monster.multiScene)
            {
               follow = node.targetInfo;
               node.entity.sleeping = false;
               node.spatial.x = follow._targetSpatial.x + follow.player_dx;
               node.spatial.y = follow._targetSpatial.y + follow.player_dy;
               node.monster.multiScene = false;
               this.landData.sceneMustSave = true;
            }
            node = node.next;
         }
      }
      
      private function onFollowAdded(node:MonsterFollowNode) : void
      {
         var follow:MonsterFollow = node.targetInfo;
         follow._distCheckTime = 1;
         follow._destCheckTime = 0.2;
         if(follow._target)
         {
            follow._targetSpatial = follow._target.get(Spatial);
         }
      }
      
      private function onFollowRemoved(node:MonsterFollowNode) : void
      {
         node.motionControl.maxVelocityX = 400;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.monsterList = systemManager.getNodeList(MonsterFollowNode);
         this.monsterList.nodeAdded.add(this.onFollowAdded);
         this.monsterList.nodeRemoved.add(this.onFollowRemoved);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.monsterList.nodeAdded.remove(this.onFollowAdded);
         this.monsterList.nodeRemoved.remove(this.onFollowRemoved);
         this.monsterList = null;
      }
   }
}

