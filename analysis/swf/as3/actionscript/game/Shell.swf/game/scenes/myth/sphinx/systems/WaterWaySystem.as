package game.scenes.myth.sphinx.systems
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import game.scenes.myth.sphinx.components.WaterWayComponent;
   import game.scenes.myth.sphinx.nodes.WaterWayNode;
   import game.systems.GameSystem;
   
   public class WaterWaySystem extends GameSystem
   {
      
      private static const TRIGGER:String = "trigger";
      
      public function WaterWaySystem()
      {
         super(WaterWayNode,updateNode);
      }
      
      private function updateNode(node:WaterWayNode, time:Number) : void
      {
         var emitterEntity:* = null;
         var emitter:* = null;
         var waterWay:WaterWayComponent = node.waterWay;
         var display:Display = node.display;
         var entity:Entity = node.entity;
         var audio:Audio = node.audio;
         if(waterWay.isOn)
         {
            display.visible = true;
            node.timeline.playing = true;
            if(waterWay.isFall)
            {
               audio.playCurrentAction("trigger");
               if(waterWay.feedsInto)
               {
                  waterWay.feedsInto.isOn = true;
               }
               if(!waterWay.foamOn)
               {
                  waterWay.emitter.start = true;
                  waterWay.foamOn = true;
               }
            }
            else
            {
               audio.playCurrentAction("trigger");
            }
         }
         else
         {
            display.visible = false;
            node.timeline.playing = false;
            if(waterWay.isFall)
            {
               audio.stopActionAudio("trigger");
               if(waterWay.feedsInto)
               {
                  waterWay.feedsInto.isOn = false;
               }
               if(waterWay.foamOn)
               {
                  waterWay.emitter.stop = true;
                  waterWay.foamOn = false;
               }
            }
            else
            {
               audio.stopActionAudio("trigger");
            }
         }
      }
   }
}

