package game.scenes.virusHunter.day2Lungs.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import com.greensock.easing.Quad;
   import engine.components.Display;
   import engine.components.Spatial;
   import game.components.hit.MovieClipHit;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.day2Lungs.data.HoleData;
   import game.scenes.virusHunter.day2Lungs.nodes.HoleTentacleNode;
   import game.scenes.virusHunter.shared.creators.EnemyCreator;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.Utils;
   
   public class HoleTentacleSystem extends System
   {
      
      private var events:VirusHunterEvents;
      
      private var player:Spatial;
      
      private var creator:EnemyCreator;
      
      private var numTentacles:uint;
      
      private var empty:Vector.<HoleData>;
      
      private var elapsedTime:Number;
      
      private var waitTime:Number;
      
      private var nodes:NodeList;
      
      public function HoleTentacleSystem(creator:EnemyCreator, events:VirusHunterEvents, player:Entity, numTentacles:uint)
      {
         super();
         this.creator = creator;
         this.events = events;
         this.player = player.get(Spatial);
         this.numTentacles = numTentacles;
         this.empty = new Vector.<HoleData>();
         this.elapsedTime = 0;
         this.waitTime = 7;
      }
      
      override public function update(time:Number) : void
      {
         updateTentacles();
         this.elapsedTime += time;
         if(this.elapsedTime >= this.waitTime)
         {
            this.elapsedTime = 0;
            updateHoles();
         }
      }
      
      private function updateTentacles() : void
      {
         var node:HoleTentacleNode = null;
         var radians:Number = NaN;
         var x:Number = NaN;
         var y:Number = NaN;
         var object:Object = null;
         node = nodes.head;
         while(node)
         {
            if(!EntityUtils.sleeping(node.entity))
            {
               if(node.target.isHit && !node.target.isTriggered)
               {
                  node.target.isHit = false;
                  node.audio.play("effects/tendrils_hit_0" + Utils.randInRange(1,4) + ".mp3",false,"effects");
                  if(node.target.damage >= node.target.maxDamage)
                  {
                     node.target.isTriggered = true;
                     radians = GeomUtils.degreeToRadian(node.spatial.rotation);
                     x = Math.cos(radians) * 400 + node.spatial.x;
                     y = Math.sin(radians) * 400 + node.spatial.y;
                     creator.createRandomPickup(x,y,false);
                     creator.createRandomPickup(x,y,false);
                     this.numTentacles--;
                     if(this.numTentacles <= 0)
                     {
                        this.group.shellApi.completeEvent("lung_worms_defeated");
                        this.group.shellApi.triggerEvent("boss_battle_ended");
                     }
                     this.empty.push(node.hole.data);
                     node.hole.isTransitioning = true;
                     node.entity.remove(MovieClipHit);
                     object = {
                        "alpha":0,
                        "onComplete":removeEntity,
                        "onCompleteParams":[node]
                     };
                     node.tween.to(node.entity.get(Display),1,object);
                  }
               }
            }
            node = node.next;
         }
      }
      
      private function updateHoles() : void
      {
         var data:HoleData = null;
         var holeDistance:Number = NaN;
         var distance:Number = NaN;
         var tentacle:HoleTentacleNode = null;
         var node:HoleTentacleNode = null;
         var tentacleDistance:Number = NaN;
         var radians:Number = NaN;
         var x:Number = NaN;
         var y:Number = NaN;
         var object:Object = null;
         var u:uint = 0;
         var checked:Vector.<HoleData> = new Vector.<HoleData>();
         while(empty.length > 0)
         {
            data = this.empty.pop();
            holeDistance = Utils.distance(player.x,player.y,data.x,data.y);
            distance = 0;
            node = nodes.head;
            while(node)
            {
               if(!EntityUtils.sleeping(node.entity))
               {
                  if(!node.hole.isTransitioning)
                  {
                     if(!(node.hole.data.index == 4 || node.hole.data.index == 5))
                     {
                        tentacleDistance = Utils.distance(player.x,player.y,node.hole.data.x,node.hole.data.y);
                        if(holeDistance <= tentacleDistance)
                        {
                           if(tentacleDistance > distance)
                           {
                              distance = tentacleDistance;
                              tentacle = node;
                           }
                        }
                     }
                  }
               }
               node = node.next;
            }
            if(tentacle == null)
            {
               checked.push(data);
            }
            else
            {
               checked.push(tentacle.hole.data);
               tentacle.hole.data = data;
               tentacle.tentacle.isPaused = true;
               tentacle.hole.isTransitioning = true;
               radians = GeomUtils.degreeToRadian(tentacle.spatial.rotation + 180);
               x = tentacle.spatial.x + 1500 * Math.cos(radians);
               y = tentacle.spatial.y + 1500 * Math.sin(radians);
               object = {
                  "x":x,
                  "y":y,
                  "ease":Quad.easeInOut,
                  "onComplete":moveIntoHole,
                  "onCompleteParams":[tentacle]
               };
               tentacle.tween.to(tentacle.spatial,2,object);
               for(u = 0; u < tentacle.tentacle.segments.size; )
               {
                  object = {
                     "x":u * tentacle.tentacle.getSegmentLength(),
                     "y":0,
                     "ease":Quad.easeInOut
                  };
                  tentacle.tween.to(tentacle.tentacle.segments.itemAt(u),0.8,object);
                  u++;
               }
            }
         }
         while(checked.length > 0)
         {
            this.empty.push(checked.pop());
         }
      }
      
      private function moveIntoHole(node:HoleTentacleNode) : void
      {
         node.tentacle.setNumSegments(node.hole.data.numSegments);
         node.tentacle.minDistance = node.hole.data.minDistance;
         node.tentacle.maxDistance = node.hole.data.maxDistance;
         node.tentacle.minSpeed = node.hole.data.minSpeed;
         node.tentacle.maxSpeed = node.hole.data.maxSpeed;
         node.tentacle.minMagnitude = node.hole.data.minMagnitude;
         node.tentacle.maxMagnitude = node.hole.data.maxMagnitude;
         node.tentacle.isPaused = true;
         node.spatial.rotation = node.hole.data.rotation;
         var radians:Number = GeomUtils.degreeToRadian(node.spatial.rotation + 180);
         node.spatial.x = node.hole.data.x + 1500 * Math.cos(radians);
         node.spatial.y = node.hole.data.y + 1500 * Math.sin(radians);
         var object:Object = {
            "x":node.hole.data.x,
            "y":node.hole.data.y,
            "ease":Quad.easeInOut,
            "onComplete":unpauseTentacle,
            "onCompleteParams":[node]
         };
         node.tween.to(node.spatial,1,object);
      }
      
      private function unpauseTentacle(node:HoleTentacleNode) : void
      {
         node.tentacle.time = 0;
         node.tentacle.isPaused = false;
         node.hole.isTransitioning = false;
      }
      
      private function removeEntity(node:HoleTentacleNode) : void
      {
         this.group.removeEntity(node.entity);
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.nodes = systemManager.getNodeList(HoleTentacleNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(HoleTentacleNode);
         this.nodes = null;
      }
   }
}

