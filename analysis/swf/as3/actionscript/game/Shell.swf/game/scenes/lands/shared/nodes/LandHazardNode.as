package game.scenes.lands.shared.nodes
{
   import ash.core.Node;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.HazardCollider;
   import game.components.entity.collider.WaterCollider;
   import game.components.hit.CurrentHit;
   import game.scenes.lands.shared.components.Life;
   import game.scenes.virusHunter.heart.components.ColorBlink;
   
   public class LandHazardNode extends Node
   {
      
      public var hazardCollider:HazardCollider;
      
      public var life:Life;
      
      public var bitmapCollider:BitmapCollider;
      
      public var spatial:Spatial;
      
      public var motion:Motion;
      
      public var blink:ColorBlink;
      
      public var waterCollider:WaterCollider;
      
      public var current:CurrentHit;
      
      public function LandHazardNode()
      {
         super();
      }
   }
}

