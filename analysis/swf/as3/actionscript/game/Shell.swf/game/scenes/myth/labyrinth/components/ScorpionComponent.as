package game.scenes.myth.labyrinth.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   
   public class ScorpionComponent extends Component
   {
      
      public var timer:int = 0;
      
      public var isHit:Boolean = false;
      
      public var accel:Number = 0;
      
      public var startX:Number;
      
      public var spatial:Spatial;
      
      public var leg:Vector.<DisplayObject> = new Vector.<DisplayObject>();
      
      public function ScorpionComponent(scorpion:Entity)
      {
         var number:int = 0;
         super();
         spatial = scorpion.get(Spatial);
         for(number = 1; number < 9; )
         {
            leg[number - 1] = scorpion.get(Display).displayObject.getChildByName("leg" + number);
            number++;
         }
         startX = spatial.x;
      }
   }
}

