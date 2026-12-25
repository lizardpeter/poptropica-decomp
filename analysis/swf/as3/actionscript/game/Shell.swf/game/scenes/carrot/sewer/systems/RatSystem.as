package game.scenes.carrot.sewer.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Spatial;
   import game.scenes.carrot.sewer.components.Rat;
   import game.scenes.carrot.sewer.nodes.RatNode;
   import game.util.AudioUtils;
   
   public class RatSystem extends System
   {
      
      private var _nodes:NodeList;
      
      private var playerSpatial:Spatial;
      
      private var cooldown:int = 30;
      
      private const RAT_HIT:String = "rat_bite_01.mp3";
      
      public function RatSystem()
      {
         super();
         super._defaultPriority = 2;
      }
      
      override public function update(time:Number) : void
      {
         var node:RatNode = _nodes.head;
         var rat:Rat = node.rat;
         var hitDisplay:Display = node.display;
         if(hitDisplay.displayObject.hitTestPoint(group.shellApi.offsetX(playerSpatial.x),group.shellApi.offsetY(playerSpatial.y),true))
         {
            if(!rat.isHit)
            {
               AudioUtils.play(group,"effects/" + "rat_bite_01.mp3",0.5);
               rat.isHit = true;
            }
         }
         rat.timer++;
         if(rat.timer >= cooldown)
         {
            rat.isHit = false;
            rat.timer = 0;
         }
      }
      
      override public function addToEngine(engine:Engine) : void
      {
         _nodes = engine.getNodeList(RatNode);
         playerSpatial = group.shellApi.player.get(Spatial);
      }
      
      override public function removeFromEngine(engine:Engine) : void
      {
         engine.releaseNodeList(RatNode);
         _nodes = null;
      }
   }
}

