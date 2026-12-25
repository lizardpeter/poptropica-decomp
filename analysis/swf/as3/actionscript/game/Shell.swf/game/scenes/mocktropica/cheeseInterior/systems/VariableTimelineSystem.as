package game.scenes.mocktropica.cheeseInterior.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import flash.display.MovieClip;
   import game.components.entity.VariableTimeline;
   import game.data.animation.LabelHandler;
   import game.scenes.mocktropica.cheeseInterior.nodes.VariableTimelineNode;
   import game.systems.GameSystem;
   import org.osflash.signals.Signal;
   
   public class VariableTimelineSystem extends GameSystem
   {
      
      private const BASE_FRAME_RATE:Number = 0.03125;
      
      public function VariableTimelineSystem()
      {
         super(VariableTimelineNode,this.updateNode,this.nodeAdded,this.nodeRemoved);
         super._defaultPriority = 4;
      }
      
      override public function addToEngine(e:Engine) : void
      {
         super.addToEngine(e);
      }
      
      private function updateNode(node:VariableTimelineNode, time:Number) : void
      {
         var tl:VariableTimeline = node.timeline;
         var mc:MovieClip = node.display.displayObject as MovieClip;
         if(tl._gotoFrame != null)
         {
            mc.gotoAndStop(tl._gotoFrame);
            tl.currentFrame = mc.currentFrame;
            tl._gotoFrame = null;
            if(mc.currentFrameLabel != null)
            {
               this.dispatchLabel(node,tl,mc.currentFrameLabel);
            }
         }
         else
         {
            if(tl.playing == false)
            {
               return;
            }
            tl._accumulator += time * tl.rate;
            while(tl._accumulator >= 0.03125)
            {
               tl._accumulator -= 0.03125;
               this.advanceTimeline(node,tl);
               if(mc.currentFrameLabel != null)
               {
                  this.dispatchLabel(node,tl,mc.currentFrameLabel);
               }
               if(!tl.playing)
               {
                  break;
               }
            }
         }
      }
      
      private function advanceTimeline(node:VariableTimelineNode, tl:VariableTimeline) : void
      {
         if(tl.reverse == false)
         {
            ++tl.currentFrame;
            if(tl.currentFrame == tl.maxFrames)
            {
               if(!tl.loop)
               {
                  tl.playing = false;
               }
               (node.display.displayObject as MovieClip).gotoAndStop(tl.currentFrame);
               tl.onTimelineEnd.dispatch(node.entity,tl);
            }
            else if(tl.currentFrame > tl.maxFrames)
            {
               tl.currentFrame = 0;
               (node.display.displayObject as MovieClip).gotoAndStop(tl.currentFrame);
            }
            else
            {
               (node.display.displayObject as MovieClip).gotoAndStop(tl.currentFrame);
            }
         }
         else
         {
            --tl.currentFrame;
            if(tl.currentFrame == 0)
            {
               if(!tl.loop)
               {
                  tl.playing = false;
               }
               (node.display.displayObject as MovieClip).gotoAndStop(tl.currentFrame);
               tl.onTimelineEnd.dispatch(node.entity,tl);
            }
            else if(tl.currentFrame < 0)
            {
               tl.currentFrame = tl.maxFrames;
               (node.display.displayObject as MovieClip).gotoAndStop(tl.currentFrame);
            }
            else
            {
               (node.display.displayObject as MovieClip).gotoAndStop(tl.currentFrame);
            }
         }
      }
      
      private function dispatchLabel(node:VariableTimelineNode, tl:VariableTimeline, label:String) : void
      {
         var i:int = 0;
         tl.onLabelReached.dispatch(node.entity,label);
         var handlers:Vector.<LabelHandler> = tl._labelHandlers;
         if(handlers == null)
         {
            return;
         }
         for(i = handlers.length - 1; i >= 0; )
         {
            if(handlers[i].label == label)
            {
               handlers[i].handler(node.entity,tl);
               if(handlers[i].listenOnce)
               {
                  handlers[i] = handlers[handlers.length - 1];
                  handlers.pop();
               }
            }
            i--;
         }
      }
      
      private function nodeAdded(node:VariableTimelineNode) : void
      {
         node.timeline._accumulator = 0;
         node.timeline.maxFrames = (node.display.displayObject as MovieClip).totalFrames;
         (node.display.displayObject as MovieClip).stop();
         if(node.timeline.onTimelineEnd == null)
         {
            node.timeline.onTimelineEnd = new Signal(Entity,VariableTimeline);
         }
      }
      
      private function nodeRemoved(node:VariableTimelineNode) : void
      {
         node.timeline.onLabelReached.removeAll();
         node.timeline._labelHandlers = null;
         node.timeline.onTimelineEnd.removeAll();
      }
   }
}

