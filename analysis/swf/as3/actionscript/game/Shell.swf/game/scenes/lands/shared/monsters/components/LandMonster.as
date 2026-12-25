package game.scenes.lands.shared.monsters.components
{
   import ash.core.Component;
   import game.scenes.lands.shared.monsters.MonsterData;
   
   public class LandMonster extends Component
   {
      
      public static const MEAN:int = 1;
      
      public static const NEUTRAL:int = 2;
      
      public static const NICE:int = 3;
      
      public static const WANDER:int = 1;
      
      public static const ATTACK:int = 2;
      
      public static const FOLLOW:int = 3;
      
      public static const EAT:int = 4;
      
      public static const TARGET_TILE:int = 4;
      
      public static const NONE:int = 0;
      
      public var multiScene:Boolean;
      
      public var mood:int;
      
      public var hunger:int = 0;
      
      public var data:MonsterData;
      
      public var hostility:int;
      
      public var _action:int;
      
      public var actionTime:Number;
      
      public function LandMonster()
      {
         super();
      }
      
      public function get action() : int
      {
         return this._action;
      }
      
      public function set action(new_action:int) : void
      {
         if(new_action != this._action)
         {
            this._action = new_action;
            this.actionTime = 0;
         }
      }
   }
}

