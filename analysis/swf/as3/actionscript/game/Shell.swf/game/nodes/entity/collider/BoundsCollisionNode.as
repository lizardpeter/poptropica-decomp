package game.nodes.entity.collider
{
   import ash.core.Node;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import game.components.audio.HitAudio;
   import game.components.entity.collider.PlatformCollider;
   import game.components.hit.CurrentHit;
   
   public class BoundsCollisionNode extends Node
   {
      
      public var motion:Motion;
      
      public var collider:PlatformCollider;
      
      public var bounds:MotionBounds;
      
      public var currentHit:CurrentHit;
      
      public var hitAudio:HitAudio;
      
      public var optional:Array = [HitAudio];
      
      public function BoundsCollisionNode()
      {
         super();
      }
   }
}

