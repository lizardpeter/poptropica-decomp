package game.components.specialAbility.character
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class Balloon extends Component
   {
      
      public var player:Entity;
      
      public var colorIndex:Number = 0;
      
      public var colorCounter:Number = 0;
      
      public var string:Sprite;
      
      public var stringColor:uint = 16777215;
      
      public var stringThickness:Number = 1;
      
      public var knotPosition:Point = new Point();
      
      public var restingPosition:Point = new Point(5,-200);
      
      public var directional:Boolean = false;
      
      public function Balloon(param1:Entity)
      {
         super();
         player = param1;
      }
   }
}

