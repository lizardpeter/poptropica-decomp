package game.components.specialAbility.character
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class Toss extends Component
   {
      
      public var item:Entity;
      
      public var player:Entity;
      
      public var vy:int = -40;
      
      public var ay:int = 2;
      
      public function Toss(param1:Entity, param2:Entity)
      {
         super();
         item = param1;
         player = param2;
      }
   }
}

