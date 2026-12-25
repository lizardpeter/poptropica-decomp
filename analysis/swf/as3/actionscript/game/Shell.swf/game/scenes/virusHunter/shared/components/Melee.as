package game.scenes.virusHunter.shared.components
{
   import ash.core.Component;
   
   public class Melee extends Component
   {
      
      public var minimumDamageEffectInterval:Number = 0.5;
      
      public var timeSinceLastDamageEffect:Number = 0.5;
      
      public var alwaysOn:Boolean = true;
      
      public var active:Boolean = true;
      
      public var range:Number = 40;
      
      public function Melee()
      {
         super();
      }
   }
}

