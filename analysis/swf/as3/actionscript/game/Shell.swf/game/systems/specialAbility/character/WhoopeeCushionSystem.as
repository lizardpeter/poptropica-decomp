package game.systems.specialAbility.character
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Audio;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.components.Emitter;
   import game.components.specialAbility.WhoopeeComponent;
   import game.nodes.entity.character.NpcNode;
   import game.nodes.specialAbility.WhoopeeNode;
   import game.systems.GameSystem;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.twoD.emitters.Emitter2D;
   
   public class WhoopeeCushionSystem extends GameSystem
   {
      
      private var playerSpatial:Spatial;
      
      private var _npcNodes:NodeList;
      
      public function WhoopeeCushionSystem()
      {
         super(WhoopeeNode,updateNode);
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         playerSpatial = group.shellApi.player.get(Spatial);
         _npcNodes = systemManager.getNodeList(NpcNode);
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(NpcNode);
      }
      
      private function updateNode(node:WhoopeeNode, time:Number) : void
      {
         var whoopeeCushion:WhoopeeComponent = node.whoopeeCushion;
         var spatial:Spatial = node.spatial;
         if(spatial.scaleY >= 1 && !whoopeeCushion.isTriggered)
         {
            checkPosition(node);
         }
         if(spatial.scaleY < 1.5)
         {
            spatial.scaleY += 0.01;
         }
         if(whoopeeCushion.isTriggered && whoopeeCushion.doAirEffect)
         {
            releaseAir(node);
         }
      }
      
      private function checkPosition(node:WhoopeeNode) : void
      {
         var npc:NpcNode = null;
         var npcSpatial:Spatial = null;
         var whoopeeCushion:WhoopeeComponent = node.whoopeeCushion;
         var spatial:Spatial = node.spatial;
         var motion:Motion = group.shellApi.player.get(Motion);
         var deltaX:Number = Math.abs(spatial.x - playerSpatial.x);
         var deltaY:Number = spatial.y - playerSpatial.y;
         if(deltaX < 10 && deltaY < 55 && deltaY > 10)
         {
            if(Math.abs(motion.velocity.x) > 0)
            {
               trigger(node);
            }
         }
         else
         {
            npc = _npcNodes.head;
            while(npc)
            {
               npcSpatial = npc.spatial;
               deltaX = Math.abs(spatial.x - npcSpatial.x);
               deltaY = spatial.y - npcSpatial.y;
               if(deltaX < 10 && deltaY < 55 && deltaY > 10)
               {
                  motion = npc.entity.get(Motion);
                  if(motion && Math.abs(motion.velocity.x) > 0)
                  {
                     trigger(node);
                  }
               }
               npc = npc.next;
            }
         }
      }
      
      private function trigger(node:WhoopeeNode) : void
      {
         var number:int = 0;
         var vRandom:Number = NaN;
         var path:String = null;
         var entity:Entity = null;
         var emitter:Emitter2D = null;
         var whoopeeCushion:WhoopeeComponent = node.whoopeeCushion;
         var audio:Audio = node.audio;
         whoopeeCushion.timer = 30;
         whoopeeCushion.isTriggered = true;
         if(whoopeeCushion.numberOfSounds != 0)
         {
            do
            {
               vRandom = Math.floor(whoopeeCushion.numberOfSounds * Math.random()) + 1;
               whoopeeCushion.isNewSound = false;
               if(vRandom != whoopeeCushion.lastSound)
               {
                  whoopeeCushion.lastSound = vRandom;
                  whoopeeCushion.isNewSound = true;
               }
            }
            while(!whoopeeCushion.isNewSound);
            path = "effects/" + whoopeeCushion.audioPrefix + vRandom + ".mp3";
            trace("play audio: " + path);
            audio.play(path,false,"position");
         }
         if(whoopeeCushion.doAirEffect)
         {
            entity = whoopeeCushion.emitterEntity;
            emitter = entity.get(Emitter).emitter;
            emitter.counter = new Steady(5);
         }
      }
      
      private function releaseAir(node:WhoopeeNode) : void
      {
         var deltaScale:Number = NaN;
         var whoopeeCushion:WhoopeeComponent = node.whoopeeCushion;
         var spatial:Spatial = node.spatial;
         var entity:Entity = whoopeeCushion.emitterEntity;
         var emitter:Emitter2D = entity.get(Emitter).emitter;
         if(whoopeeCushion.timer > 0)
         {
            deltaScale = (spatial.scaleY - 0.8) / whoopeeCushion.timer;
            spatial.scaleY -= deltaScale;
            whoopeeCushion.timer--;
         }
         else
         {
            whoopeeCushion.isTriggered = false;
            emitter.counter = new Steady(0);
         }
      }
      
      private function updateTimer(node:WhoopeeNode) : void
      {
         var whoopeeCushion:WhoopeeComponent = node.whoopeeCushion;
         if(whoopeeCushion.timer > 0)
         {
            whoopeeCushion.timer--;
         }
         else
         {
            whoopeeCushion.isTriggered = false;
         }
      }
   }
}

