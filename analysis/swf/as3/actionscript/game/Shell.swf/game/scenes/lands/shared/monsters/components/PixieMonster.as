package game.scenes.lands.shared.monsters.components
{
   import ash.core.Component;
   
   public class PixieMonster extends Component
   {
      
      public const WANDER:int = 1;
      
      public const ATTACK:int = 2;
      
      public const FLEE:int = 3;
      
      public const LEAVING:int = 4;
      
      public var state:int = 1;
      
      public var blocked:Boolean;
      
      public var waitThink:int = 0;
      
      public function PixieMonster()
      {
         super();
      }
   }
}

