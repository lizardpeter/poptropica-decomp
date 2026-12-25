package game.components.motion
{
   import ash.core.Component;
   import fl.motion.easing.Quadratic;
   import org.osflash.signals.Signal;
   
   public class StretchSquash extends Component
   {
      
      public var scalePercent:Number = 0.5;
      
      public var duration:Number = 1;
      
      public var inverseRate:Number = 1;
      
      public var transition:Function = Quadratic.easeIn;
      
      public var complete:Signal;
      
      public var _morphing:Boolean = false;
      
      private var _active:Boolean = false;
      
      private var _axis:String;
      
      private var _state:String;
      
      public const SQUASH:String = "squash";
      
      public const STRETCH:String = "stretch";
      
      public const ORIGINAL:String = "original";
      
      public var anchorEdge:String = "";
      
      public const ANCHOR_LEFT:String = "left";
      
      public const ANCHOR_RIGHT:String = "left";
      
      public const ANCHOR_TOP:String = "top";
      
      public const ANCHOR_BOTTOM:String = "bottom";
      
      public const ANCHOR_CENTER:String = "center";
      
      public function StretchSquash(param1:Number = 0.5, param2:Number = 1, param3:String = "y", param4:String = "bottom")
      {
         super();
         this.scalePercent = param1;
         this.axis = param3;
         this.duration = param2;
         this.anchorEdge = param4;
         this.complete = new Signal();
      }
      
      public function get active() : Boolean
      {
         return _active;
      }
      
      public function get axis() : String
      {
         return _axis;
      }
      
      public function set axis(param1:String) : void
      {
         param1 = param1.toLocaleLowerCase();
         if(param1 == "x" || param1 == "y")
         {
            _axis = param1;
         }
         else
         {
            trace("Error :: StretchSquash :: valid axis values are x or y : " + param1 + " is invalid.");
         }
      }
      
      public function squash(param1:String = "y") : void
      {
         _active = true;
         _state = "squash";
         this.axis = param1;
      }
      
      public function stretch(param1:String = "y") : void
      {
         _active = true;
         _state = "stretch";
         this.axis = param1;
      }
      
      public function original(param1:String = "y") : void
      {
         _active = true;
         _state = "original";
         this.axis = param1;
      }
      
      public function get state() : String
      {
         return _state;
      }
      
      public function stateComplete() : void
      {
         _morphing = false;
         _active = false;
         complete.dispatch();
      }
   }
}

