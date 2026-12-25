package game.scenes.mocktropica.robotBossBattle.components
{
   import ash.core.Component;
   
   public class RobotMissile extends Component
   {
      
      public static const MISSILE_SPEED:Number = 1500;
      
      public var isMissile:Boolean;
      
      public var active:Boolean = false;
      
      public function RobotMissile(isMissile:Boolean = true)
      {
         super();
         this.isMissile = isMissile;
      }
   }
}

