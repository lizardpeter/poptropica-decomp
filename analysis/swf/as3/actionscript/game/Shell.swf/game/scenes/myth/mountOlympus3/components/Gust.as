package game.scenes.myth.mountOlympus3.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Spatial;
   
   public class Gust extends Component
   {
      
      public static const SINE:Number = 1;
      
      public static const SPIRAL:Number = 2;
      
      public static var duration:Number = 6.283185307179586;
      
      public static const OFF:String = "off";
      
      public static const SPAWN:String = "spawn";
      
      public static const END:String = "end";
      
      public static const BLOW:String = "blow";
      
      public var active:Boolean = true;
      
      public var speed:Number = 400;
      
      public var rotation:Number = 0;
      
      public var lifeTime:Number = 0;
      
      public var state:String = "off";
      
      public var whirls:Array = [];
      
      public var t:Number;
      
      public var curID:Number;
      
      public var vx:Number;
      
      public var stx:Number;
      
      public var owner:Entity;
      
      public var ownerSpatial:Spatial;
      
      public function Gust()
      {
         super();
      }
   }
}

