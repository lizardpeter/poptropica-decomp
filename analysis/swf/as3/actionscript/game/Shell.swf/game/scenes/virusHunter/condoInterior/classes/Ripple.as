package game.scenes.virusHunter.condoInterior.classes
{
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.display.Sprite;
   
   public class Ripple extends Sprite
   {
      
      public var rate:int = 18;
      
      public var startWidth:Number = 2.9;
      
      public var startHeight:Number = 1.2;
      
      public var maxWidth:Number = 42.8;
      
      public var maxHeight:Number = 5.2;
      
      public var growTime:int = 30;
      
      public var color:uint = 13162465;
      
      public var rings:Vector.<Shape>;
      
      public var time:int;
      
      public var maxAge:int = 30;
      
      public var maxRings:int = 2;
      
      public function Ripple()
      {
         super();
         time = 0;
         rings = new Vector.<Shape>();
         makeRing();
      }
      
      public function update() : Boolean
      {
         var s:Shape = null;
         var i:int = 0;
         if(time++ == maxAge)
         {
            return true;
         }
         var wspeed:Number = (maxWidth - startWidth) / growTime;
         var hspeed:Number = (maxHeight - startHeight) / growTime;
         for(i = rings.length - 1; i >= 0; )
         {
            s = rings[i];
            s.width += wspeed;
            s.height += hspeed;
            if(s.width >= maxWidth)
            {
               this.removeChild(s);
               rings[i] = rings[rings.length - 1];
               rings.pop();
            }
            i--;
         }
         if(maxRings > 0 && time % rate == 0)
         {
            makeRing();
         }
         return false;
      }
      
      private function makeRing() : void
      {
         var s:Shape = new Shape();
         var g:Graphics = s.graphics;
         g.lineStyle(1,color);
         g.drawCircle(0,0,10);
         s.width = startWidth;
         s.height = startHeight;
         this.addChild(s);
         rings.push(s);
         maxRings--;
      }
   }
}

