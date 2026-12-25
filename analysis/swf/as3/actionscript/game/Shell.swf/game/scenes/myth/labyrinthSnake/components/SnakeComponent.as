package game.scenes.myth.labyrinthSnake.components
{
   import ash.core.Component;
   
   public class SnakeComponent extends Component
   {
      
      public var state:String;
      
      public var SPAWN:String = "spawn";
      
      public var VICTORY:String = "victory";
      
      public var snakesCaught:int = 0;
      
      public var activeSnakes:int = 0;
      
      public var activeNormal:int = 0;
      
      public var activeTarget:int = 0;
      
      public var maxSnakes:int = 3;
      
      public var activeHoles:Vector.<Boolean> = new Vector.<Boolean>();
      
      public function SnakeComponent()
      {
         var number:int = 0;
         state = SPAWN;
         super();
         for(number = 0; number < 13; )
         {
            activeHoles.push(false);
            number++;
         }
      }
   }
}

