package game.scenes.virusHunter.brain.components
{
   import ash.core.Component;
   
   public class HitPoints extends Component
   {
      
      public var maxHitpoints:int;
      
      public var hitPoints:int;
      
      public function HitPoints($maxHitpoints:int)
      {
         super();
         maxHitpoints = $maxHitpoints;
      }
   }
}

