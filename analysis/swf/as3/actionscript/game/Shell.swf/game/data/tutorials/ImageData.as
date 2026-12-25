package game.data.tutorials
{
   import flash.display.DisplayObject;
   
   public class ImageData
   {
      
      public var display:DisplayObject;
      
      public var xLoc:Number;
      
      public var yLoc:Number;
      
      public function ImageData(param1:DisplayObject, param2:Number, param3:Number)
      {
         super();
         this.display = param1;
         this.xLoc = param2;
         this.yLoc = param3;
      }
   }
}

