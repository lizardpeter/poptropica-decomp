package game.scenes.mocktropica.robotBossBattle.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   
   public class RobotBoss extends Component
   {
      
      public static const Z_MIN:int = 180;
      
      public static const Z_MAX:int = 800;
      
      public static const IDLE:String = "idle";
      
      public static const BOULDER_IDLE:String = "boulder_idle";
      
      public static const THROW:String = "boulder_throw";
      
      public static const DODGE:String = "dodge";
      
      public static const FETCH_BOULDER:String = "fetch_boulder";
      
      public static const MOVE:String = "move";
      
      public static const KILLED:String = "killed";
      
      public static const FIRE_MISSILE:String = "missile";
      
      public var dodgeTimer:Number = 0;
      
      public var timer:Number;
      
      public var hitpoints:int = 50;
      
      public var moveAcceleration:Number = 800;
      
      public var moveSpeed:Number = 1200;
      
      public var decceleration:Number = 4000;
      
      public var dodgeAcceleration:Number = 1000;
      
      public var dodgeSpeed:Number = 1600;
      
      public var fetchAnimation:Entity;
      
      public var boulder:Entity;
      
      public var leftHand:Entity;
      
      public var rightHand:Entity;
      
      private var stateDisplays:Dictionary;
      
      public function RobotBoss()
      {
         super();
         this.stateDisplays = new Dictionary();
      }
      
      public function addStateDisplay(state:String, mc:MovieClip) : void
      {
         this.stateDisplays[state] = mc;
      }
      
      public function getStateDisplay(state:String) : MovieClip
      {
         return this.stateDisplays[state];
      }
   }
}

