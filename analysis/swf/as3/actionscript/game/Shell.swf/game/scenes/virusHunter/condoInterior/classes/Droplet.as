package game.scenes.virusHunter.condoInterior.classes
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   
   public class Droplet extends Sprite
   {
      
      public static var DROPLET:int = 1;
      
      public static var RIPPLE:int = 2;
      
      public static var DEG_PER_RAD:Number = 57.29577951308232;
      
      public var vx:Number;
      
      public var vy:Number;
      
      public var mode:int = DROPLET;
      
      public var bitmap:Bitmap;
      
      public var ripple:Ripple;
      
      public function Droplet(bitmapData:BitmapData)
      {
         super();
         bitmap = new Bitmap(bitmapData);
         bitmap.x = -bitmap.width;
         bitmap.y = -bitmap.height;
         this.addChild(bitmap);
      }
      
      public function update() : Boolean
      {
         if(mode == DROPLET)
         {
            this.vy += 1.5;
            this.x += this.vx * this.scaleX;
            this.y += this.vy * this.scaleX;
            this.rotation = Math.atan2(this.vy,this.vx) * DEG_PER_RAD;
         }
         else if(ripple.update() == true)
         {
            return true;
         }
         return false;
      }
      
      public function makeRipple() : void
      {
         this.removeChild(bitmap);
         this.rotation = 0;
         mode = RIPPLE;
         ripple = new Ripple();
         this.addChild(ripple);
      }
   }
}

