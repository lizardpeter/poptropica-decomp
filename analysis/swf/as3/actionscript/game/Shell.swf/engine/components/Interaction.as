package engine.components
{
   import ash.core.Component;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import game.util.EntityUtils;
   import org.osflash.signals.Signal;
   import org.osflash.signals.natives.NativeSignal;
   
   public class Interaction extends Component
   {
      
      public var down:Signal;
      
      public var up:Signal;
      
      public var click:Signal;
      
      public var over:Signal;
      
      public var out:Signal;
      
      public var keyDown:Signal;
      
      public var keyUp:Signal;
      
      public var releaseOutside:Signal;
      
      public var move:Signal;
      
      public var downNative:NativeSignal;
      
      public var upNative:NativeSignal;
      
      public var clickNative:NativeSignal;
      
      public var overNative:NativeSignal;
      
      public var outNative:NativeSignal;
      
      public var keyDownNative:NativeSignal;
      
      public var keyUpNative:NativeSignal;
      
      public var releaseOutsideNative:NativeSignal;
      
      public var moveNative:NativeSignal;
      
      public var invalidate:Boolean = false;
      
      public var isDown:Boolean = false;
      
      public var keyIsDown:uint;
      
      public var keyIsUp:uint;
      
      public var keyDownEvent:Event;
      
      public var keyUpEvent:Event;
      
      public var _keyIsDown:uint;
      
      public var _keyIsUp:uint;
      
      public var _manualLock:Boolean = false;
      
      public var _lock:Boolean;
      
      public function Interaction()
      {
         super();
      }
      
      public function set lock(param1:Boolean) : void
      {
         _lock = param1;
         _manualLock = param1;
      }
      
      public function get lock() : Boolean
      {
         return _lock;
      }
      
      public function downHandler(param1:Event) : void
      {
         if(!_lock)
         {
            if(componentManagers.length == 1 && !EntityUtils.sleeping(componentManagers[0]))
            {
               isDown = true;
               down.dispatch(componentManagers[0]);
            }
         }
      }
      
      public function upHandler(param1:Event) : void
      {
         if(!_lock)
         {
            if(componentManagers.length == 1 && !EntityUtils.sleeping(componentManagers[0]))
            {
               isDown = false;
               up.dispatch(componentManagers[0]);
            }
         }
      }
      
      public function clickHandler(param1:Event) : void
      {
         if(!_lock)
         {
            if(componentManagers.length == 1 && !EntityUtils.sleeping(componentManagers[0]))
            {
               click.dispatch(componentManagers[0]);
            }
         }
      }
      
      public function overHandler(param1:Event) : void
      {
         if(!_lock)
         {
            if(componentManagers.length == 1 && !EntityUtils.sleeping(componentManagers[0]))
            {
               over.dispatch(componentManagers[0]);
            }
         }
      }
      
      public function outHandler(param1:Event) : void
      {
         if(!_lock)
         {
            if(componentManagers.length == 1 && !EntityUtils.sleeping(componentManagers[0]))
            {
               out.dispatch(componentManagers[0]);
            }
         }
      }
      
      public function keyDownHandler(param1:KeyboardEvent) : void
      {
         if(!_lock)
         {
            if(componentManagers.length == 1 && !EntityUtils.sleeping(componentManagers[0]))
            {
               invalidate = true;
               _keyIsDown = param1.keyCode;
               keyDownEvent = param1;
               keyDown.dispatch(componentManagers[0]);
            }
         }
      }
      
      public function keyUpHandler(param1:KeyboardEvent) : void
      {
         if(!_lock)
         {
            if(componentManagers.length == 1 && !EntityUtils.sleeping(componentManagers[0]))
            {
               invalidate = true;
               _keyIsUp = param1.keyCode;
               keyUpEvent = param1;
               keyUp.dispatch(componentManagers[0]);
            }
         }
      }
      
      public function releaseOutsideHandler(param1:Event) : void
      {
         if(!_lock)
         {
            if(componentManagers.length == 1 && !EntityUtils.sleeping(componentManagers[0]))
            {
               releaseOutside.dispatch(componentManagers[0]);
            }
         }
      }
      
      public function moveHandler(param1:Event) : void
      {
         if(!_lock)
         {
            if(componentManagers.length == 1 && !EntityUtils.sleeping(componentManagers[0]))
            {
               move.dispatch(componentManagers[0]);
            }
         }
      }
      
      public function removeAll() : void
      {
         if(downNative != null)
         {
            downNative.removeAll();
         }
         if(upNative != null)
         {
            upNative.removeAll();
         }
         if(clickNative != null)
         {
            clickNative.removeAll();
         }
         if(overNative != null)
         {
            overNative.removeAll();
         }
         if(outNative != null)
         {
            outNative.removeAll();
         }
         if(releaseOutsideNative != null)
         {
            releaseOutsideNative.removeAll();
         }
         if(keyUpNative != null)
         {
            keyUpNative.removeAll();
         }
         if(keyDownNative != null)
         {
            keyDownNative.removeAll();
         }
         if(down != null)
         {
            down.removeAll();
         }
         if(up != null)
         {
            up.removeAll();
         }
         if(click != null)
         {
            click.removeAll();
         }
         if(over != null)
         {
            over.removeAll();
         }
         if(out != null)
         {
            out.removeAll();
         }
         if(releaseOutside != null)
         {
            releaseOutside.removeAll();
         }
         if(keyDown != null)
         {
            keyDown.removeAll();
         }
         if(keyUp != null)
         {
            keyUp.removeAll();
         }
      }
   }
}

