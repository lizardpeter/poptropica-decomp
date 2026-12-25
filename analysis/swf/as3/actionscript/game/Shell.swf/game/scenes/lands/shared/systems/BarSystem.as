package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.DisplayObject;
   import game.scenes.lands.shared.components.BarComponent;
   import game.scenes.lands.shared.nodes.BarNode;
   
   public class BarSystem extends System
   {
      
      private var barNodes:NodeList;
      
      public function BarSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var bar:BarComponent = null;
         var barClip:DisplayObject = null;
         var dataObj:* = undefined;
         var node:BarNode = null;
         var targetPct:Number = NaN;
         node = this.barNodes.head as BarNode;
         while(node)
         {
            if(!node.entity.sleeping)
            {
               bar = node.bar;
               dataObj = bar.dataObj;
               barClip = bar.barClip;
               targetPct = dataObj[bar.curProp] / bar.maxValue;
               if(Math.abs(targetPct - barClip.scaleX) <= bar.scaleRate)
               {
                  barClip.scaleX = targetPct;
               }
               else if(barClip.scaleX < targetPct)
               {
                  barClip.scaleX += bar.scaleRate;
               }
               else
               {
                  barClip.scaleX -= bar.scaleRate;
               }
            }
            node = node.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.barNodes = systemManager.getNodeList(BarNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.barNodes = null;
      }
   }
}

