package engine.systems
{
   import ash.core.Engine;
   import engine.nodes.TweenNode;
   import game.systems.GameSystem;
   
   public class TweenSystem extends GameSystem
   {
      
      public function TweenSystem()
      {
         super(TweenNode,updateNode);
      }
      
      private function updateNode(param1:TweenNode, param2:Number) : void
      {
         param1.tween.updateDelta(param2);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(TweenNode);
         super.removeFromEngine(param1);
      }
   }
}

