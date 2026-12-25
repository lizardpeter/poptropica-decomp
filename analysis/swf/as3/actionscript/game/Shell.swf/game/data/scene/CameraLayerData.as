package game.data.scene
{
   public class CameraLayerData
   {
      
      public var asset:String;
      
      public var rate:Number;
      
      public var id:String;
      
      public var hit:Boolean;
      
      public var autoScale:Boolean;
      
      public var matchViewportSize:Boolean;
      
      public var bitmap:Boolean;
      
      public var offsetX:Number;
      
      public var offsetY:Number;
      
      public var width:Number;
      
      public var height:Number;
      
      public var wrapX:Number;
      
      public var wrapY:Number;
      
      public var event:String;
      
      public var zIndex:uint;
      
      public var elementsToBitmap:Array;
      
      public var absoluteFilePaths:Boolean;
      
      public var tileSize:int;
      
      public var condition:String;
      
      public var conditionValue:*;
      
      public var autoStart:Boolean;
      
      public var subGroup:String;
      
      public var align:Boolean;
      
      public var motionRate:Number = 0;
      
      public function CameraLayerData()
      {
         super();
      }
   }
}

