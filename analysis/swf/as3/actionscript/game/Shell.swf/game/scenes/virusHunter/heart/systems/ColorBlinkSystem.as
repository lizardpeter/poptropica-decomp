package game.scenes.virusHunter.heart.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.geom.ColorTransform;
   import game.scenes.virusHunter.heart.components.ColorBlink;
   import game.scenes.virusHunter.heart.nodes.ColorBlinkNode;
   import game.util.EntityUtils;
   
   public class ColorBlinkSystem extends System
   {
      
      private var blinkList:NodeList;
      
      public function ColorBlinkSystem()
      {
         super();
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var node:ColorBlinkNode = null;
         this.blinkList = systemManager.getNodeList(ColorBlinkNode);
         this.blinkList.nodeAdded.add(this.nodeAdded);
         node = this.blinkList.head;
         while(node)
         {
            this.nodeAdded(node);
            node = node.next;
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.blinkList.nodeAdded.remove(this.nodeAdded);
         systemManager.releaseNodeList(ColorBlinkNode);
         this.blinkList = null;
      }
      
      override public function update(time:Number) : void
      {
         var node:ColorBlinkNode = null;
         node = this.blinkList.head;
         while(node)
         {
            if(!EntityUtils.sleeping(node.entity))
            {
               this.updateNode(node,time);
            }
            node = node.next;
         }
      }
      
      private function updateNode(node:ColorBlinkNode, time:Number) : void
      {
         var pct:Number = NaN;
         if(node.blink.timer <= 0)
         {
            return;
         }
         var blink:ColorBlink = node.blink;
         var colorTrans:ColorTransform = blink.colorTrans;
         blink.timer -= time;
         if(blink.timer > 0)
         {
            pct = blink.timer / blink.blinkTime;
            if(blink.type == ColorBlink.SINE)
            {
               pct = Math.sin(pct * 3.141592653589793);
            }
            colorTrans.redOffset = pct * blink.redOffset * blink.maxMult;
            colorTrans.greenOffset = pct * blink.greenOffset * blink.maxMult;
            colorTrans.blueOffset = pct * blink.blueOffset * blink.maxMult;
            colorTrans.redMultiplier = colorTrans.greenMultiplier = colorTrans.blueMultiplier = 1 - pct * (1 - blink.maxMult);
            node.display.displayObject.transform.colorTransform = colorTrans;
         }
         else
         {
            colorTrans.redMultiplier = colorTrans.blueMultiplier = colorTrans.greenMultiplier = 1;
            colorTrans.redOffset = colorTrans.blueOffset = colorTrans.greenOffset = 0;
            node.display.displayObject.transform.colorTransform = colorTrans;
            if(blink.repeat)
            {
               blink.timer = blink.blinkTime;
            }
            else
            {
               blink.timer = 0;
               if(Boolean(blink.onComplete))
               {
                  blink.onComplete(node.entity);
               }
            }
         }
      }
      
      private function nodeAdded(node:ColorBlinkNode) : void
      {
         node.blink.timer = 0;
      }
   }
}

