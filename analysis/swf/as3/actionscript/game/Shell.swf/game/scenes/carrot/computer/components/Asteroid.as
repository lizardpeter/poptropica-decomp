package game.scenes.carrot.computer.components
{
   import ash.core.Component;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Rectangle;
   import org.osflash.signals.Signal;
   
   public class Asteroid extends Component
   {
      
      public var hitSignal:Signal;
      
      public var target:DisplayObjectContainer;
      
      public var active:Boolean = false;
      
      public var paused:Boolean = false;
      
      public var bounds:Rectangle;
      
      public var velYMin:int;
      
      public var velYRange:int;
      
      public var waitTime:Number;
      
      public var minWaitTime:Number;
      
      public var rangeWaitTime:Number;
      
      public function Asteroid()
      {
         super();
         hitSignal = new Signal();
      }
   }
}

