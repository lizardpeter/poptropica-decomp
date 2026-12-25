package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.monsters.MonsterFollow;
   import game.scenes.lands.shared.monsters.components.LandMonster;
   import game.scenes.lands.shared.nodes.LandGameNode;
   import game.scenes.lands.shared.nodes.LandHazardNode;
   
   public class LandHazardSystem extends System
   {
      
      private const lavaHitColor:int = 6713344;
      
      private const waterHitColor:int = 187;
      
      private var colliderNodes:NodeList;
      
      private var gameNodes:NodeList;
      
      private var player:Entity;
      
      public function LandHazardSystem(group:LandGroup)
      {
         super();
         this.player = group.getPlayer();
      }
      
      override public function update(time:Number) : void
      {
         var node:LandHazardNode = null;
         var monster:LandMonster = null;
         var follow:MonsterFollow = null;
         node = this.colliderNodes.head;
         while(node)
         {
            if(!node.entity.sleeping)
            {
               if(node.hazardCollider.isHit)
               {
                  if(node.entity == this.player)
                  {
                     monster = node.current.hit.get(LandMonster) as LandMonster;
                     if(monster)
                     {
                        follow = node.current.hit.get(MonsterFollow) as MonsterFollow;
                        if(follow)
                        {
                           follow._destCheckTime = 1;
                        }
                        node.life.hit(15 * monster.data.scale);
                        (this.gameNodes.head as LandGameNode).audio.playCurrentAction("monster_attack");
                     }
                     else
                     {
                        node.life.hit(15);
                        (this.gameNodes.head as LandGameNode).audio.playCurrentAction("player_hurt");
                     }
                  }
                  else
                  {
                     node.life.hit(15);
                  }
                  node.hazardCollider.coolDown = node.life.hitResetTime;
                  node.blink.start();
               }
               else if(node.waterCollider.isHit)
               {
                  if(node.bitmapCollider.centerColor == 187 && node.entity == this.player)
                  {
                     if(!node.waterCollider.surface)
                     {
                        node.life.drainHit(10 * time);
                     }
                  }
                  else if(node.bitmapCollider.centerColor == 6713344 || node.bitmapCollider.color == 6713344)
                  {
                     node.life.drainHit(50 * time);
                  }
               }
               if(node.life.draining)
               {
                  node.blink.continuous();
                  node.life.draining = false;
                  if(node.entity == this.player)
                  {
                     (this.gameNodes.head as LandGameNode).audio.playCurrentAction("player_hurt");
                  }
               }
               else
               {
                  node.blink.repeat = false;
               }
            }
            node = node.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.colliderNodes = systemManager.getNodeList(LandHazardNode);
         this.gameNodes = systemManager.getNodeList(LandGameNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.colliderNodes = null;
         this.gameNodes = null;
      }
   }
}

