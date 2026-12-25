package game.scenes.survival2.fishingHole.fish
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.util.Command;
   import game.components.timeline.Timeline;
   import game.scenes.survival2.shared.nodes.HookNode;
   import game.util.GeomUtils;
   import game.util.Utils;
   
   public class FishableSystem extends System
   {
      
      private var fishNodes:NodeList;
      
      private var hookNodes:NodeList;
      
      public function FishableSystem()
      {
         super();
         this._defaultPriority = 2;
      }
      
      override public function update(time:Number) : void
      {
         var fishNode:FishableNode = null;
         var fish:Fishable = null;
         var hookNode:HookNode = this.hookNodes.head;
         fishNode = this.fishNodes.head;
         while(fishNode)
         {
            fish = fishNode.fish;
            switch(fish.state)
            {
               case 0:
                  if(!this.bait(fishNode,hookNode,time))
                  {
                     fish.time += time;
                     if(fish.time >= fish.wait)
                     {
                        this.swim(fishNode);
                     }
                  }
                  break;
               case 1:
                  if(!this.bait(fishNode,hookNode,time))
                  {
                     if(GeomUtils.distSquared(fishNode.spatial.x,fishNode.spatial.y,fish.target.x,fish.target.y) < fish.minDistance * fish.minDistance)
                     {
                        fish.state = 0;
                        fishNode.motion.velocity.setTo(0,0);
                     }
                  }
                  break;
               case 2:
                  if(hookNode)
                  {
                     if(Math.abs(fishNode.spatial.y - hookNode.spatial.y) < 10)
                     {
                        fishNode.motion.velocity.setTo(0,0);
                     }
                  }
            }
            fishNode = fishNode.next;
         }
      }
      
      private function swim(node:FishableNode) : void
      {
         node.fish.time = 0;
         node.fish.wait = Utils.randNumInRange(2,4);
         node.fish.state = 1;
         node.fish.target = GeomUtils.getRandomPointInRectangle(node.fish.swimArea);
         var radians:Number = Math.atan2(node.fish.target.y - node.spatial.y,node.fish.target.x - node.spatial.x);
         var velocity:Number = Utils.randNumInRange(120,160);
         node.motion.velocity.x = velocity * Math.cos(radians);
         node.motion.velocity.y = velocity * Math.sin(radians);
         if(node.motion.velocity.x > 0)
         {
            if(!node.fish.reverseX && node.spatial.scaleX < 0)
            {
               node.spatial.scaleX *= -1;
            }
            if(node.fish.reverseX && node.spatial.scaleX > 0)
            {
               node.spatial.scaleX *= -1;
            }
         }
         else if(node.motion.velocity.x < 0)
         {
            if(!node.fish.reverseX && node.spatial.scaleX > 0)
            {
               node.spatial.scaleX *= -1;
            }
            if(node.fish.reverseX && node.spatial.scaleX < 0)
            {
               node.spatial.scaleX *= -1;
            }
         }
      }
      
      private function bait(fishNode:FishableNode, hookNode:HookNode, time:Number) : Boolean
      {
         var distanceSquared:Number = NaN;
         var timeline:Timeline = null;
         if(!hookNode)
         {
            return false;
         }
         var fish:Fishable = fishNode.fish;
         if(fish.ignoreBait)
         {
            fish.baitTime += time;
            if(fish.baitTime >= fish.baitWait)
            {
               fish.baitTime = 0;
               fish.ignoreBait = false;
            }
         }
         else if(fish.state != 2)
         {
            distanceSquared = GeomUtils.distSquared(fishNode.spatial.x,fishNode.spatial.y,hookNode.spatial.x,hookNode.spatial.y);
            if(distanceSquared < 2500)
            {
               fish.time = 0;
               fish.state = 2;
               fishNode.motion.velocity.setTo(0,0);
               fishNode.motion.velocity.y = fishNode.spatial.y < hookNode.spatial.y ? 10 : -10;
               timeline = fishNode.timeline;
               if(fish.bait == hookNode.hook.bait)
               {
                  timeline.gotoAndPlay("rightBait");
                  timeline.handleLabel("rightBaitEnd",Command.create(this.onRightBaitEnd,fishNode));
               }
               else
               {
                  timeline.gotoAndPlay("wrongBait");
                  timeline.handleLabel("wrongBaitEnd",Command.create(this.onWrongBaitEnd,fishNode));
               }
               return true;
            }
         }
         return false;
      }
      
      private function onRightBaitEnd(node:FishableNode) : void
      {
         node.hookable.bait = "worms";
      }
      
      private function onWrongBaitEnd(node:FishableNode) : void
      {
         node.fish.ignoreBait = true;
         node.fish.state = 0;
      }
      
      private function fishNodeAdded(node:FishableNode) : void
      {
         var fish:Fishable = node.fish;
         fish.target = GeomUtils.getRandomPointInRectangle(fish.swimArea);
         node.spatial.x = fish.target.x;
         node.spatial.y = fish.target.y;
      }
      
      private function hookNodeRemoved(node:HookNode) : void
      {
         var fishNode:FishableNode = null;
         fishNode = this.fishNodes.head;
         while(fishNode)
         {
            if(fishNode.fish.state == 2)
            {
               fishNode.fish.state = 0;
            }
            fishNode = fishNode.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var fishNode:FishableNode = null;
         this.fishNodes = systemManager.getNodeList(FishableNode);
         this.hookNodes = systemManager.getNodeList(HookNode);
         fishNode = this.fishNodes.head;
         while(fishNode)
         {
            this.fishNodeAdded(fishNode);
            fishNode = fishNode.next;
         }
         this.fishNodes.nodeAdded.add(this.fishNodeAdded);
         this.hookNodes.nodeRemoved.add(this.hookNodeRemoved);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(FishableNode);
         this.fishNodes = null;
         this.hookNodes = null;
      }
   }
}

