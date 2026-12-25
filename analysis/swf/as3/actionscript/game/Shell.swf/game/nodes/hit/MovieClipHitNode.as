package game.nodes.hit
{
   import ash.core.Node;
   import engine.components.Display;
   import engine.components.Spatial;
   import game.components.hit.MovieClipHit;
   
   public class MovieClipHitNode extends Node
   {
      
      public var hit:MovieClipHit;
      
      public var spatial:Spatial;
      
      public var display:Display;
      
      public function MovieClipHitNode()
      {
         super();
      }
   }
}

