package game.scenes.deepDive1.shared.systems
{
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import game.scenes.deepDive1.shared.nodes.BubblesNode;
   import game.systems.GameSystem;
   import nape.geom.Vec2;
   import nape.phys.Body;
   
   public class BubblesSystem extends GameSystem
   {
      
      public function BubblesSystem()
      {
         super(BubblesNode,onUpdate);
      }
      
      private function onUpdate($node:BubblesNode, $time:Number) : void
      {
         if($node.bubbles.debug)
         {
            $node.bubbles.shapeDebug.clear();
         }
         $node.bubbles.space.step($time);
         $node.bubbles.space.liveBodies.foreach(updateGraphics);
         if($node.bubbles.debug)
         {
            $node.bubbles.shapeDebug.draw($node.bubbles.space);
            $node.bubbles.shapeDebug.flush();
         }
         $node.bubbles.subBody.position = new Vec2(Spatial($node.bubbles.player.get(Spatial)).x,Spatial($node.bubbles.player.get(Spatial)).y);
      }
      
      private function updateGraphics(b:Body) : void
      {
         var graphic:DisplayObject = b.userData.graphic;
         graphic.x = b.position.x;
         graphic.y = b.position.y;
         graphic.rotation = b.rotation * 180 / 3.141592653589793;
      }
   }
}

