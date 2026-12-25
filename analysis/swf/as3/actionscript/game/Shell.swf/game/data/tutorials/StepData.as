package game.data.tutorials
{
   import game.data.ui.GestureData;
   
   public class StepData
   {
      
      public var id:String;
      
      public var color:uint = 0;
      
      public var alpha:Number = 0.95;
      
      public var delay:Number = 0;
      
      public var useBlur:Boolean;
      
      public var shapeData:Vector.<ShapeData>;
      
      public var textData:Vector.<TextData>;
      
      public var imageData:Vector.<ImageData>;
      
      public var gestureData:Vector.<GestureData>;
      
      public function StepData(param1:String, param2:Number, param3:uint = 0, param4:Number = 0, param5:Boolean = false, param6:Vector.<ShapeData> = null, param7:Vector.<TextData> = null, param8:Vector.<ImageData> = null, param9:Vector.<GestureData> = null)
      {
         super();
         this.id = param1;
         this.alpha = param2;
         this.delay = param4;
         this.useBlur = param5;
         this.shapeData = param6;
         this.textData = param7;
         this.imageData = param8;
         this.gestureData = param9;
      }
   }
}

