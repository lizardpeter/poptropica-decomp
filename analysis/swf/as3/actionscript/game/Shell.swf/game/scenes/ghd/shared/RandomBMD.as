package game.scenes.ghd.shared
{
   import flash.display.BitmapData;
   
   public class RandomBMD
   {
      
      public function RandomBMD()
      {
         super();
      }
      
      public static function random(data:BitmapData, x:uint, y:uint) : Number
      {
         var random:Number = data.getPixel(x,y) / 16777215;
         if(random == 1)
         {
            random = 0.99999999;
         }
         return random;
      }
      
      public static function integer(data:BitmapData, x:uint, y:uint, min:int, max:int) : int
      {
         return min + Math.floor(RandomBMD.random(data,x,y) * (max + 1 - min));
      }
      
      public static function number(data:BitmapData, x:uint, y:uint, min:Number, max:Number) : Number
      {
         return min + RandomBMD.random(data,x,y) * (max - min);
      }
      
      public static function boolean(data:BitmapData, x:uint, y:uint, chance:Number = 0.5) : Boolean
      {
         return RandomBMD.random(data,x,y) < chance;
      }
      
      public static function sign(data:BitmapData, x:uint, y:uint, chance:Number = 0.5) : int
      {
         return RandomBMD.random(data,x,y) < chance ? 1 : -1;
      }
      
      public static function bit(data:BitmapData, x:uint, y:uint, chance:Number = 0.5) : int
      {
         return RandomBMD.random(data,x,y) < chance ? 1 : 0;
      }
   }
}

