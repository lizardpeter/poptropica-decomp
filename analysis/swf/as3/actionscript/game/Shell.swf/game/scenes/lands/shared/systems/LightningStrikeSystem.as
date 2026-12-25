package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.geom.Point;
   import game.scenes.lands.shared.components.LightningStrike;
   import game.scenes.lands.shared.nodes.LightningStrikeNode;
   
   public class LightningStrikeSystem extends System
   {
      
      private var lightningNodes:NodeList;
      
      public function LightningStrikeSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var lightning:LightningStrike = null;
         var effectClip:Shape = null;
         var node:LightningStrikeNode = null;
         var p:Point = null;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var d:Number = NaN;
         node = lightningNodes.head;
         while(node)
         {
            if(!node.entity.sleeping)
            {
               lightning = node.lightning;
               if(!(!lightning.active || lightning.paused))
               {
                  effectClip = lightning.effectClip;
                  p = new Point(lightning.sourceOffsetX,lightning.sourceOffsetY);
                  p = lightning.sourceDisplay.displayObject.localToGlobal(p);
                  p = lightning.effectParent.globalToLocal(p);
                  effectClip.x = p.x;
                  effectClip.y = p.y;
                  dx = lightning.targetX - p.x;
                  dy = lightning.targetY - p.y;
                  d = Math.sqrt(dx * dx + dy * dy);
                  if(d < 1)
                  {
                     d = 1;
                  }
                  dx /= d;
                  dy /= d;
                  lightning.strike_dx = dx;
                  lightning.strike_dy = dy;
                  effectClip.graphics.clear();
                  effectClip.graphics.lineStyle(lightning.outerLineWidth,lightning.lineColor,lightning.outerLineAlpha);
                  this.drawLightning(effectClip.graphics,lightning,dx,dy,d);
                  effectClip.graphics.lineStyle(lightning.innerLineWidth,lightning.lineColor,lightning.innerLineAlpha);
                  this.drawLightning(effectClip.graphics,lightning,dx,dy,d);
               }
            }
            node = node.next;
         }
      }
      
      private function drawLightning(g:Graphics, lightning:LightningStrike, dx:Number, dy:Number, dist:Number) : void
      {
         var len:Number = lightning.sectionLength;
         g.moveTo(0,0);
         do
         {
            g.lineTo(dx * len - dy * lightning.maxOffset * (2 * Math.random() - 1),dy * len + dx * lightning.maxOffset * (Math.random() * 2 - 1));
         }
         while(len += lightning.sectionLength, len < dist);
         dx *= dist;
         dy *= dist;
         g.lineTo(dx,dy);
         g.drawCircle(dx,dy,Math.random() * 10);
      }
      
      private function nodeRemoved(node:LightningStrikeNode) : void
      {
         node.lightning.removeClip();
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.lightningNodes = systemManager.getNodeList(LightningStrikeNode);
         this.lightningNodes.nodeRemoved.add(this.nodeRemoved);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.lightningNodes.nodeRemoved.remove(this.nodeRemoved);
         systemManager.releaseNodeList(LightningStrikeNode);
      }
   }
}

