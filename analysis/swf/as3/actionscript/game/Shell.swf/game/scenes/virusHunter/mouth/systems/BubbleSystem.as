package game.scenes.virusHunter.mouth.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import game.components.entity.Sleep;
   import game.components.hit.EntityIdList;
   import game.components.hit.Platform;
   import game.components.timeline.Timeline;
   import game.creators.scene.HitCreator;
   import game.data.TimedEvent;
   import game.managers.EntityPool;
   import game.scenes.virusHunter.mouth.components.Bubble;
   import game.scenes.virusHunter.mouth.nodes.BubbleNode;
   import game.util.AudioUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class BubbleSystem extends ListIteratingSystem
   {
      
      private var _group:Group;
      
      private var _pool:EntityPool;
      
      private var _total:Dictionary;
      
      private const POP_EFFECT_1:String = "pop_04.mp3";
      
      private const POP_EFFECT_2:String = "pop_05.mp3";
      
      private const LAND_EFFECT:String = "ls_hollow_object_01.mp3";
      
      private const MAX_HEIGHT:uint = 1750;
      
      private const X_RANDOMIZER:uint = 420;
      
      private const X_EQUALIZER:uint = 250;
      
      private const Y_EQUALIZER:uint = 65;
      
      private const START_SPEED:int = -100;
      
      private const MAX_SPEED:int = -130;
      
      private const MIN_SPEED:int = -50;
      
      private const DAMPENING:int = 1;
      
      private const START_X:Number = 650;
      
      private const START_Y:Number = 4000;
      
      public function BubbleSystem(group:Group, pool:EntityPool, total:Dictionary)
      {
         super(BubbleNode,updateNode);
         _group = group;
         _pool = pool;
         _total = total;
      }
      
      private function updateNode(node:BubbleNode, time:Number) : void
      {
         var platform:Platform = null;
         var entityIdList:EntityIdList = null;
         var spatial:Spatial = null;
         var display:Display = null;
         var motion:Motion = null;
         var creator:HitCreator = null;
         var player:Entity = null;
         var playerMotion:Motion = null;
         var bubbleComp:Bubble = node.bubble;
         if(!bubbleComp.init)
         {
            initBubble(node);
         }
         else
         {
            platform = bubbleComp.platform.get(Platform);
            entityIdList = bubbleComp.platform.get(EntityIdList);
            spatial = node.spatial;
            display = node.display;
            motion = node.motion;
            creator = new HitCreator();
            if(!bubbleComp.popping)
            {
               if(platform)
               {
                  if(spatial.y < 1750)
                  {
                     bubbleComp.popping = true;
                     popBubble(node);
                  }
                  else if(entityIdList.entities.length > 0)
                  {
                     player = _group.shellApi.player;
                     playerMotion = player.get(Motion);
                     if(bubbleComp.firstLand)
                     {
                        playerMotion.velocity.y = -25;
                        bubbleComp.firstLand = false;
                     }
                     if(bubbleComp.playSound)
                     {
                        AudioUtils.play(_group,"effects/" + "ls_hollow_object_01.mp3",0.8);
                        bubbleComp.playSound = false;
                     }
                     else if(motion.velocity.y < -50)
                     {
                        motion.velocity.y += 1;
                     }
                  }
                  else
                  {
                     if(motion.velocity.y > -130)
                     {
                        motion.velocity.y -= 1;
                     }
                     bubbleComp.playSound = true;
                     bubbleComp.cooldown = false;
                  }
               }
            }
         }
      }
      
      private function initBubble(node:BubbleNode) : void
      {
         var timeline:Timeline = null;
         var sleep:Sleep = null;
         var bubbleComp:Bubble = node.bubble;
         var motion:Motion = node.motion;
         var startX:Number = 650 + Math.random() * 420 - 250;
         EntityUtils.position(node.entity,startX,4000);
         EntityUtils.position(bubbleComp.platform,startX,4000);
         Display(bubbleComp.platform.get(Display)).visible = false;
         if(!bubbleComp.recycled)
         {
            node.entity.add(new Id("bubble"));
            bubbleComp.platform.add(motion);
            Platform(bubbleComp.platform.get(Platform)).top = true;
            bubbleComp.float = TimelineUtils.convertClip(MovieClip(EntityUtils.getDisplayObject(node.entity)).content.bubble,_group);
            timeline = bubbleComp.float.get(Timeline);
            timeline.labelReached.add(Command.create(timelineListener,bubbleComp.float));
            bubbleComp.blink = TimelineUtils.convertClip(MovieClip(EntityUtils.getDisplayObject(node.entity)).content.blink,_group);
            timeline = bubbleComp.blink.get(Timeline);
            timeline.labelReached.add(Command.create(timelineListener,bubbleComp.blink));
         }
         else
         {
            sleep = node.bubble.platform.get(Sleep);
            sleep.sleeping = false;
            sleep = node.entity.get(Sleep);
            sleep.sleeping = false;
            bubbleComp.cooldown = false;
            bubbleComp.popping = false;
            bubbleComp.firstLand = true;
            bubbleComp.playSound = true;
            timeline = bubbleComp.float.get(Timeline);
            timeline.paused = false;
            timeline.gotoAndPlay("spin");
            timeline = bubbleComp.blink.get(Timeline);
            timeline.paused = false;
            timeline.gotoAndPlay("spin");
         }
         MovieClip(MovieClip(EntityUtils.getDisplayObject(node.entity)).content.blink).visible = false;
         motion.velocity.y = -100 + Math.random() * (-130 - -100);
         bubbleComp.init = true;
         bubbleComp.recycled = false;
      }
      
      private function timelineListener(label:String, entity:Entity) : void
      {
         var timeline:Timeline = entity.get(Timeline);
         switch(label)
         {
            case "endSpin":
               timeline.gotoAndPlay("spin");
               break;
            case "endPop":
               timeline.paused = true;
         }
      }
      
      private function popBubble(node:BubbleNode) : void
      {
         var sleep:Sleep = node.bubble.platform.get(Sleep);
         sleep.sleeping = true;
         node.entity.ignoreGroupPause = true;
         if(_pool.release(node.bubble.platform,"platform"))
         {
            _total["platform"]--;
         }
         MovieClip(MovieClip(EntityUtils.getDisplayObject(node.entity)).content.blink).visible = true;
         var timeline:Timeline = node.bubble.blink.get(Timeline);
         timeline.gotoAndPlay("pop");
         timeline = node.bubble.float.get(Timeline);
         timeline.gotoAndPlay("pop");
         var number:int = Math.abs(Math.random() + 1);
         if(number == 1)
         {
            AudioUtils.play(_group,"effects/" + "pop_04.mp3",0.5);
         }
         else
         {
            AudioUtils.play(_group,"effects/" + "pop_05.mp3",0.5);
         }
         SceneUtil.addTimedEvent(_group,new TimedEvent(1,1,Command.create(releaseNode,node)));
      }
      
      private function releaseNode(node:BubbleNode) : void
      {
         var sleep:Sleep = node.entity.get(Sleep);
         sleep.sleeping = true;
         node.entity.ignoreGroupPause = true;
         if(_pool.release(node.entity,"bubble"))
         {
            _total["bubble"]--;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(BubbleNode);
         super.removeFromEngine(systemManager);
      }
   }
}

