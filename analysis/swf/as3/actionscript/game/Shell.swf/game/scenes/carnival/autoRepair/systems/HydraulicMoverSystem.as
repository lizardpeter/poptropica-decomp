package game.scenes.carnival.autoRepair.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import game.scenes.carnival.autoRepair.components.HydraulicDirection;
   import game.scenes.carnival.autoRepair.nodes.HydraulicDirectionNode;
   
   public class HydraulicMoverSystem extends System
   {
      
      private var nodes:NodeList;
      
      public function HydraulicMoverSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var sp:Spatial = null;
         var dir:HydraulicDirection = null;
         var e:Entity = null;
         var mc:MovieClip = null;
         var newY:Number = NaN;
         var node:HydraulicDirectionNode = null;
         var a:Audio = null;
         node = nodes.head;
         while(node)
         {
            e = node.entity;
            mc = MovieClip(Display(e.get(Display)).displayObject);
            dir = node.hydraulicDirection;
            sp = Spatial(e.get(Spatial));
            newY = sp.y + dir.direction * 3;
            newY = Math.min(dir.max,newY);
            newY = Math.max(dir.min,newY);
            if(sp.y != newY)
            {
               sp.y = newY;
            }
            else
            {
               a = e.get(Audio);
               a.stop("effects/gears_05b_L.mp3");
            }
            mc.pole0.height = dir.max - sp.y + 62;
            mc.pole1.y = dir.max - sp.y + 119;
            mc.pole1.height = (dir.max - sp.y) * 0.3 + 40;
            node = node.next;
         }
      }
      
      override public function addToEngine(system:Engine) : void
      {
         this.nodes = system.getNodeList(HydraulicDirectionNode);
      }
      
      override public function removeFromEngine(system:Engine) : void
      {
         system.releaseNodeList(HydraulicDirectionNode);
         this.nodes = null;
      }
   }
}

