package game.scenes.deepDive3.shared.components
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class Orb extends Component
   {
      
      public var player:Entity;
      
      public function Orb($player:Entity)
      {
         super();
         player = $player;
      }
   }
}

