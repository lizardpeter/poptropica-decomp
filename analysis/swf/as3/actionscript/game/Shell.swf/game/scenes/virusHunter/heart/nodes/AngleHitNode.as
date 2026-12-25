package game.scenes.virusHunter.heart.nodes
{
   import ash.core.Node;
   import engine.components.Spatial;
   import game.components.entity.Sleep;
   import game.scenes.virusHunter.heart.components.AngleHit;
   
   public class AngleHitNode extends Node
   {
      
      public var spatial:Spatial;
      
      public var angleHit:AngleHit;
      
      public var sleep:Sleep;
      
      public function AngleHitNode()
      {
         super();
      }
   }
}

