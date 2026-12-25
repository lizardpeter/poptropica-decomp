package game.scenes.poptropolis.volcano.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import game.scenes.poptropolis.volcano.nodes.IslandNode;
   
   public class VolcanoSystem extends System
   {
      
      private var _islands:NodeList;
      
      private var easing:Number = 0.15;
      
      private var island:IslandNode;
      
      private var spatial:Spatial;
      
      public function VolcanoSystem()
      {
         super();
         super._defaultPriority = 2;
      }
      
      override public function addToEngine(systemsManager:Engine) : void
      {
         _islands = systemManager.getNodeList(IslandNode);
      }
      
      override public function update(time:Number) : void
      {
         spatial = _islands.head.entity.get(Spatial);
         _islands.head.entity.get(Spatial).x = _islands.head.island.startX + randRange(-_islands.head.island.shakeAmount,_islands.head.island.shakeAmount);
         if(!_islands.head.island.shake)
         {
            if(_islands.head.island.shakeAmount > 0)
            {
               _islands.head.island.shakeAmount -= 0.01;
            }
         }
      }
      
      override public function removeFromEngine(systemsManager:Engine) : void
      {
         systemsManager.releaseNodeList(IslandNode);
         _islands = null;
      }
      
      private function randRange(min:Number, max:Number) : Number
      {
         return Math.floor(Math.random() * (max - min + 1)) + min;
      }
   }
}

