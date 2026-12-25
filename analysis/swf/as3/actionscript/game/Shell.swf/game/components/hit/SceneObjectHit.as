package game.components.hit
{
   import ash.core.Component;
   
   public class SceneObjectHit extends Component
   {
      
      public var active:Boolean = true;
      
      public var anchored:Boolean = false;
      
      public var minImpulseVelocity:Number = 0;
      
      public var triggerPush:Boolean = false;
      
      public function SceneObjectHit(param1:Boolean = true, param2:Boolean = false)
      {
         super();
         this.active = param1;
         this.triggerPush = param2;
      }
   }
}

