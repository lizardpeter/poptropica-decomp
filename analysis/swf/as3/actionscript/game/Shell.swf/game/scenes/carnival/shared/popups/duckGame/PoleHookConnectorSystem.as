package game.scenes.carnival.shared.popups.duckGame
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.motion.FollowTarget;
   
   public class PoleHookConnectorSystem extends System
   {
      
      private var nodes:NodeList;
      
      public function PoleHookConnectorSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var node:PoleHookConnectorNode = null;
         var mc:MovieClip = null;
         var wc:PoleHookConnection = null;
         var e1:Entity = null;
         var e2:Entity = null;
         var sp1:Spatial = null;
         var sp2:Spatial = null;
         var ft:FollowTarget = null;
         var newOffsetY:Number = NaN;
         var pctDown:Number = NaN;
         var hookPoint:Point = null;
         var lineLength:Number = NaN;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var angle:Number = NaN;
         node = nodes.head;
         while(node)
         {
            mc = MovieClip(Display(node.entity.get(Display)).displayObject);
            wc = node.entity.get(PoleHookConnection);
            e1 = wc.entity1;
            e2 = wc.entity2;
            sp1 = e1.get(Spatial);
            sp2 = e2.get(Spatial);
            ft = FollowTarget(e2.get(FollowTarget));
            newOffsetY = ft.offset.y + wc.followOffsetDy;
            newOffsetY = Math.min(Math.max(newOffsetY,wc.followOffsetYMin),wc.followOffsetYMax);
            pctDown = (newOffsetY - wc.followOffsetYMin) / (wc.followOffsetYMax - wc.followOffsetYMin);
            ft.offset.y = newOffsetY;
            ft.offset.x = (newOffsetY - wc.followOffsetYMin) / 2;
            ft.rate = 0.05 + (1 - pctDown) * 0.15;
            hookPoint = new Point();
            lineLength = 10 + pctDown * 200;
            hookPoint.x += (sp1.x - sp2.x) / 4;
            hookPoint.y += (sp1.x + lineLength - sp2.y) / 4;
            mc.graphics.clear();
            mc.graphics.lineStyle(3,13287842);
            mc.graphics.moveTo(sp1.x,sp1.y);
            mc.graphics.curveTo(sp1.x,sp1.y + lineLength / 2,sp2.x,sp2.y);
            dx = sp1.x - sp2.x;
            dy = sp1.y - sp2.y;
            angle = Math.atan2(dy,dx) / 3.141592653589793 * 180 + 90;
            sp2.rotation = angle;
            sp2.scaleX = sp1.x < sp2.x ? 1 : -1;
            node = node.next;
         }
      }
      
      override public function addToEngine(system:Engine) : void
      {
         this.nodes = system.getNodeList(PoleHookConnectorNode);
      }
      
      override public function removeFromEngine(system:Engine) : void
      {
         system.releaseNodeList(PoleHookConnectorNode);
         this.nodes = null;
      }
   }
}

