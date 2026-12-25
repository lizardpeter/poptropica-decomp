package game.scenes.lands.shared.components
{
   import ash.core.Component;
   
   public class LandWeatherCollider extends Component
   {
      
      public var isHit:Boolean = false;
      
      public var saveRegen:Number = -1;
      
      public function LandWeatherCollider()
      {
         super();
      }
   }
}

