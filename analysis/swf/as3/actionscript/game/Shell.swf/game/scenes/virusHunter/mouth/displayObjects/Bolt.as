package game.scenes.virusHunter.mouth.displayObjects
{
   import flash.display.Sprite;
   
   public class Bolt extends Sprite
   {
      
      private var _thickness:Number;
      
      private var _width:Number;
      
      private var _color:uint;
      
      public function Bolt(thickness:Number = 0.5, color:uint = 16777215, bm:String = "normal")
      {
         super();
         _thickness = thickness;
         _width = thickness * 0.8;
         _color = color;
         draw();
         blendMode = bm;
      }
      
      private function draw() : void
      {
         var i:int = 0;
         graphics.clear();
         graphics.lineStyle(_thickness,_color,Math.random() * 100);
         var pointX:Number = -1;
         var pointY:Number = Math.random() * 1;
         graphics.moveTo(pointX,pointY);
         for(i = 0; i <= 4; )
         {
            pointX = i;
            pointY = Math.random() * 3;
            graphics.lineTo(pointX,pointY);
            i++;
         }
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function set color(value:uint) : void
      {
         _color = value;
         draw();
      }
   }
}

