package game.data.tutorials
{
   import engine.components.Interaction;
   import flash.geom.Point;
   import org.osflash.signals.Signal;
   
   public class ShapeData
   {
      
      public static const RECTANGLE:String = "rectangle";
      
      public static const CIRCLE:String = "circle";
      
      public static const ELLIPSE:String = "ellipse";
      
      public static const CLOSE:String = "close";
      
      public var shapeType:String;
      
      public var width:Number;
      
      public var height:Number;
      
      public var location:Point;
      
      public var clickLink:String;
      
      public var removeLink:String;
      
      public var handler:Function;
      
      public var interaction:Interaction;
      
      public var signal:Signal;
      
      public function ShapeData(param1:String, param2:Point, param3:Number, param4:Number, param5:String = null, param6:String = null, param7:Function = null, param8:Interaction = null, param9:Signal = null)
      {
         super();
         shapeType = param1;
         location = param2;
         this.width = param3;
         this.height = param4;
         this.clickLink = param5;
         this.removeLink = param6;
         this.handler = param7;
         this.interaction = param8;
         this.signal = param9;
      }
   }
}

