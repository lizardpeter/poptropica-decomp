package game.data.display
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import game.util.DisplayUtils;
   
   public class BitmapWrapper
   {
      
      public var source:DisplayObject;
      
      public var data:BitmapData;
      
      public var tileData:Array;
      
      public var bitmap:Bitmap;
      
      public var sprite:Sprite;
      
      public var depth:Number = 1;
      
      public function BitmapWrapper()
      {
         super();
      }
      
      public function destroy(param1:Boolean = true) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            if(data)
            {
               data.dispose();
               data = null;
            }
            if(bitmap)
            {
               bitmap.bitmapData.dispose();
            }
         }
         sprite = null;
         source = null;
         bitmap = null;
         if(tileData)
         {
            _loc2_ = 0;
            while(_loc2_ < tileData.length)
            {
               BitmapData(tileData[_loc2_]).dispose();
               _loc2_++;
            }
         }
      }
      
      public function sourceVisible(param1:Boolean = true) : void
      {
         if(source != null && bitmap != null)
         {
            if(param1)
            {
               DisplayUtils.swap(bitmap,source);
            }
            else
            {
               DisplayUtils.swap(source,bitmap);
            }
         }
      }
      
      public function duplicate(param1:Boolean = true, param2:Boolean = false) : BitmapWrapper
      {
         var _loc3_:BitmapWrapper = new BitmapWrapper();
         if(param1)
         {
            _loc3_.bitmap = new Bitmap(this.data);
         }
         else
         {
            _loc3_.data = this.data.clone();
            _loc3_.bitmap = new Bitmap(_loc3_.data);
         }
         _loc3_.bitmap.x = this.bitmap.x;
         _loc3_.bitmap.y = this.bitmap.y;
         _loc3_.bitmap.width = this.bitmap.width;
         _loc3_.bitmap.height = this.bitmap.height;
         if(this.sprite)
         {
            _loc3_.sprite = new Sprite();
            _loc3_.sprite.addChild(_loc3_.bitmap);
            _loc3_.sprite.transform = this.sprite.transform;
            _loc3_.sprite.name = this.sprite.name;
            _loc3_.sprite.mouseEnabled = this.sprite.mouseEnabled;
            _loc3_.sprite.mouseChildren = this.sprite.mouseChildren;
         }
         if(param2)
         {
            _loc3_.source = this.source;
         }
         return _loc3_;
      }
   }
}

