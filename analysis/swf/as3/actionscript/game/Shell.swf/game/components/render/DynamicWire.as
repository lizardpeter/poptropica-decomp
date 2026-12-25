package game.components.render
{
   import ash.core.Component;
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class DynamicWire extends Component
   {
      
      public var startPoint:Point;
      
      public var endPoint:Point;
      
      public var wireSprite:Sprite;
      
      public var previousStart:Point;
      
      public var previousEnd:Point;
      
      public var droop:Number;
      
      public var wireLength:Number;
      
      public var wireColor:uint;
      
      public var outlineColor:uint;
      
      public var wireThickness:Number;
      
      public var outlineThickness:Number;
      
      public var active:Boolean;
      
      public function DynamicWire(param1:Number = 0, param2:uint = 16777215, param3:uint = 0, param4:Number = 10, param5:Number = 2, param6:Number = 0)
      {
         super();
         this.wireLength = param1;
         this.droop = param6;
         this.wireColor = param2;
         this.outlineColor = param3;
         this.wireThickness = param4;
         this.outlineThickness = param4 + param5 * 2;
         this.active = true;
         startPoint = new Point();
         endPoint = new Point();
         previousEnd = new Point();
         previousStart = new Point();
         wireSprite = new Sprite();
      }
   }
}

