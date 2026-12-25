package game.data.scene.labels
{
   import flash.geom.Point;
   
   public class LabelData
   {
      
      public var type:String;
      
      public var id:String;
      
      public var text:String;
      
      public var x:Number;
      
      public var y:Number;
      
      public var offset:Point;
      
      public function LabelData(param1:String = "", param2:String = "")
      {
         super();
         this.type = param1;
         this.text = param2;
      }
      
      public function toString() : String
      {
         return "[LabelData type:" + type + " id:" + id + " text:" + text + "]";
      }
   }
}

