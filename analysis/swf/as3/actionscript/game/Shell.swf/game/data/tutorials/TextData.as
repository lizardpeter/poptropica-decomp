package game.data.tutorials
{
   import flash.geom.Point;
   
   public class TextData
   {
      
      public var text:String;
      
      public var styleId:String;
      
      public var location:Point;
      
      public var width:Number;
      
      public function TextData(param1:String, param2:String, param3:Point, param4:Number = 300)
      {
         super();
         this.text = param1;
         this.styleId = param2;
         this.location = param3;
         this.width = param4;
      }
   }
}

