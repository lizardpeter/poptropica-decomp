package game.scenes.examples.fixedTimestepDemo.systems
{
   import flash.display.MovieClip;
   import game.scenes.examples.fixedTimestepDemo.nodes.FixedTimeDemoNode;
   import game.systems.GameSystem;
   
   public class FixedTimeDemoSystem extends GameSystem
   {
      
      public function FixedTimeDemoSystem()
      {
         super(FixedTimeDemoNode,updateNode);
         super.fixedTimestep = 0.03333333333333333;
      }
      
      private function updateNode(node:FixedTimeDemoNode, time:Number) : void
      {
         node.fixedTime.totalUpdates++;
         MovieClip(node.display.displayObject).total.text = node.fixedTime.totalUpdates;
      }
   }
}

