package game.comicViewer.nodes
{
   import ash.core.Node;
   import engine.components.Spatial;
   import game.comicViewer.components.StayInBounds;
   import game.components.motion.Edge;
   
   public class StayInBoundsNode extends Node
   {
      
      public var spatial:Spatial;
      
      public var stayInBounds:StayInBounds;
      
      public var edge:Edge;
      
      public function StayInBoundsNode()
      {
         super();
      }
   }
}

