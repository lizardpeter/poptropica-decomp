package game.components.motion
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.geom.Point;
   import game.util.DataUtils;
   import org.osflash.signals.Signal;
   
   public class Destination extends Component
   {
      
      public static const USE_PATH:String = "path";
      
      public static const USE_TARGET:String = "target";
      
      private var _active:Boolean = false;
      
      public var _activated:Boolean = false;
      
      public var lockControl:Boolean = false;
      
      public var nextReachAsFinal:Boolean = false;
      
      public var removeOnReset:Boolean = false;
      
      private var _interrupt:Boolean = false;
      
      public var ignorePlatformTarget:Boolean = false;
      
      public var onFinalReached:Signal = new Signal(Entity);
      
      public var onInterrupted:Signal = new Signal(Entity);
      
      private var _useType:String = "";
      
      public var validCharStates:Vector.<String> = new Vector.<String>();
      
      public var motionToZero:Vector.<String> = new Vector.<String>();
      
      public var checkDirection:Boolean = false;
      
      private var _directionFace:String = "";
      
      private var _directionTarget:Point;
      
      public function Destination()
      {
         super();
      }
      
      public function get active() : Boolean
      {
         return _active;
      }
      
      public function set active(param1:Boolean) : void
      {
         if(param1)
         {
            _activated = true;
         }
         _active = param1;
      }
      
      public function get interrupt() : Boolean
      {
         return _interrupt;
      }
      
      public function set interrupt(param1:Boolean) : void
      {
         _interrupt = param1;
      }
      
      public function get useType() : String
      {
         return _useType;
      }
      
      public function set useType(param1:String) : void
      {
         if(param1 == "path" || param1 == "target")
         {
            if(_useType != param1 && active)
            {
               _activated = true;
            }
            _useType = param1;
         }
         else
         {
            _useType = "";
         }
      }
      
      public function get directionFace() : String
      {
         return _directionFace;
      }
      
      public function get directionTarget() : Point
      {
         return _directionTarget;
      }
      
      public function setDirectionOnReached(param1:String = "", param2:Number = NaN, param3:Number = NaN) : void
      {
         this.checkDirection = true;
         if(!isNaN(param2) || !isNaN(param3))
         {
            _directionFace = "";
            _directionTarget = new Point();
            if(!isNaN(param2))
            {
               _directionTarget.x = param2;
            }
            if(!isNaN(param3))
            {
               _directionTarget.y = param3;
            }
         }
         else if(DataUtils.validString(param1))
         {
            if(param1 == "left" || param1 == "right")
            {
               _directionTarget = null;
               _directionFace = param1;
            }
            else
            {
               _directionFace = "";
            }
         }
      }
      
      public function resetDirection() : void
      {
         checkDirection = false;
         _directionFace = "";
         _directionTarget = null;
      }
   }
}

