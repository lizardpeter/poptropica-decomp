package game.components.input
{
   import ash.core.Component;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.geom.Point;
   import org.osflash.signals.Signal;
   import org.osflash.signals.natives.NativeSignal;
   
   public class Input extends Component
   {
      
      public var inputActive:Boolean = false;
      
      public var target:Point = new Point(0,0);
      
      public var lockPosition:Boolean = false;
      
      public var lockInput:Boolean = false;
      
      public var offscreen:Boolean = false;
      
      public var inputDown:Signal;
      
      public var inputUp:Signal;
      
      public var inputStateChange:Boolean = false;
      
      public var inputStateDown:Boolean = false;
      
      private var _inputDown:NativeSignal;
      
      private var _inputUp:NativeSignal;
      
      private var _inputOut:NativeSignal;
      
      private var _container:DisplayObjectContainer;
      
      public function Input()
      {
         super();
      }
      
      public function get container() : DisplayObjectContainer
      {
         return _container;
      }
      
      public function set container(param1:DisplayObjectContainer) : void
      {
         _container = param1;
      }
      
      public function addInput(param1:DisplayObjectContainer) : void
      {
         _container = param1;
         _inputDown = InteractionCreator.create(param1,"down");
         _inputDown.add(handleInputDown);
         _inputUp = InteractionCreator.create(param1,"up");
         _inputUp.add(handleInputUp);
         _inputOut = InteractionCreator.create(param1,"releaseOutside");
         _inputOut.add(handleInputUp);
         inputDown = new Signal();
         inputUp = new Signal();
      }
      
      public function removeAllSignals() : void
      {
         _inputDown.removeAll();
         _inputUp.removeAll();
         _inputOut.removeAll();
         inputDown.removeAll();
         inputUp.removeAll();
      }
      
      public function handleInputDown(param1:Event) : void
      {
         updateInputState(true);
      }
      
      public function handleInputUp(param1:Event) : void
      {
         updateInputState(false);
      }
      
      private function updateInputState(param1:Boolean) : void
      {
         this.inputStateDown = param1;
         this.inputStateChange = true;
      }
   }
}

