package
{
   import flash.display.BitmapData;
   
   [Embed(source="/_assets/1_TileImage.jpg")]
   public dynamic class TileImage extends BitmapData
   {
      
      public function TileImage(param1:int = 960, param2:int = 640)
      {
         super(param1,param2);
      }
   }
}

