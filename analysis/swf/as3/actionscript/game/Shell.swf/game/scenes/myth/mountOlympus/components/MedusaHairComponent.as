package game.scenes.myth.mountOlympus.components
{
   import ash.core.Component;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   
   public class MedusaHairComponent extends Component
   {
      
      public var radius:int;
      
      public var magnitute:int = 30;
      
      public var thickness:int = 24;
      
      public var drawOnce:Boolean = false;
      
      public var drawnOnce:Boolean = false;
      
      public var state:Vector.<String> = new Vector.<String>();
      
      public var speeds:Vector.<Number> = new Vector.<Number>();
      
      public var timers:Vector.<Number> = new Vector.<Number>();
      
      public var snake:Vector.<Vector.<Spatial>> = new Vector.<Vector.<Spatial>>();
      
      public var head:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      public const IDLE:String = "idle";
      
      public const LICK:String = "lick";
      
      public const RETURN:String = "return";
      
      public function MedusaHairComponent()
      {
         super();
      }
   }
}

