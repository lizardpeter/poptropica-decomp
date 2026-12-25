package game.scenes.shrink.livingRoomShrunk.Particles
{
   import flash.display.Shape;
   import flash.geom.Point;
   
   public class StaticSpark extends Shape
   {
      
      private var _length:Number;
      
      private var _zigs:uint;
      
      private var _color:uint;
      
      private var _thickness:Number;
      
      public function StaticSpark(length:Number = 100, zigs:uint = 10, thickness:Number = 1, color:uint = 16777215, bm:String = "normal")
      {
         super();
         _length = length;
         _zigs = zigs;
         _thickness = thickness;
         _color = color;
         draw();
         blendMode = bm;
      }
      
      private function draw() : void
      {
         var randomDirection:Number = NaN;
         var drawLength:Number = NaN;
         var drawPoint:Point = null;
         var lastPoint:Point = new Point();
         var zigLength:Number = _length / _zigs;
         var lengthLeft:Number = _length;
         graphics.lineStyle(_thickness,_color);
         while(lengthLeft > 0)
         {
            randomDirection = Math.random() * 2 * 3.141592653589793;
            drawLength = zigLength;
            drawLength = drawLength * (Math.random() * 2);
            drawPoint = new Point(lastPoint.x + Math.cos(randomDirection) * drawLength,lastPoint.y + Math.sin(randomDirection) * drawLength);
            graphics.lineTo(drawPoint.x,drawPoint.y);
            lastPoint = drawPoint;
            lengthLeft -= drawLength;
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

