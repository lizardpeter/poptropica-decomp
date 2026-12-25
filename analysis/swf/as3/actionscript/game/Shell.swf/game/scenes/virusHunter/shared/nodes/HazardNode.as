package game.scenes.virusHunter.shared.nodes
{
   import ash.core.Node;
   import engine.components.Spatial;
   import game.components.hit.Hazard;
   import game.components.hit.MovieClipHit;
   
   public class HazardNode extends Node
   {
      
      public var hazard:Hazard;
      
      public var hit:MovieClipHit;
      
      public var spatial:Spatial;
      
      public function HazardNode()
      {
         super();
      }
   }
}

