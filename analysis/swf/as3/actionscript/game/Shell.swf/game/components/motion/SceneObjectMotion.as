package game.components.motion
{
   import ash.core.Component;
   
   public class SceneObjectMotion extends Component
   {
      
      public var edgeReboundFactor:Number = 0.8;
      
      public var platformFriction:Number = 200;
      
      public var rotateByVelocity:Boolean = true;
      
      public var rotateByPlatform:Boolean = false;
      
      public var applyGravity:Boolean = true;
      
      public function SceneObjectMotion()
      {
         super();
      }
   }
}

