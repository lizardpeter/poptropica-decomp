package game.nodes.hit
{
   import ash.core.Node;
   import game.components.hit.BitmapHit;
   import game.components.hit.Ceiling;
   
   public class CeilingBitmapHitNode extends Node
   {
      
      public var hit:Ceiling;
      
      public var bitmapHit:BitmapHit;
      
      public function CeilingBitmapHitNode()
      {
         super();
      }
   }
}

