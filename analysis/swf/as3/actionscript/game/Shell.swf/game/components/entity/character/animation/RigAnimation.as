package game.components.entity.character.animation
{
   import ash.core.Component;
   import game.data.animation.Animation;
   import game.util.ClassUtils;
   import org.osflash.signals.Signal;
   
   public class RigAnimation extends Component
   {
      
      public var partsApplied:Vector.<String>;
      
      private var _end:Boolean;
      
      public var ended:Signal;
      
      public var duration:int = 0;
      
      public var nextDuration:int = 0;
      
      public var loop:Boolean = false;
      
      public var manualEnd:Boolean;
      
      public var waitForEnd:Boolean = false;
      
      public var previous:Animation;
      
      private var _next:Class;
      
      private var _current:Animation;
      
      public var queue:Vector.<Class>;
      
      public function RigAnimation()
      {
         super();
         partsApplied = new Vector.<String>();
         queue = new Vector.<Class>();
         ended = new Signal(Animation);
      }
      
      public static function create(param1:Class = null, ... rest) : RigAnimation
      {
         var _loc3_:int = 0;
         var _loc4_:RigAnimation = new RigAnimation();
         _loc4_.next = param1;
         _loc3_ = 0;
         while(_loc3_ < rest.length)
         {
            _loc4_.partsApplied.push(String(rest[_loc3_]));
            _loc3_++;
         }
         return _loc4_;
      }
      
      public function get end() : Boolean
      {
         return _end;
      }
      
      public function set end(param1:Boolean) : void
      {
         if(_end != param1)
         {
            _end = param1;
            if(_end)
            {
               ended.dispatch(_current);
            }
         }
         if(_end)
         {
            waitForEnd = false;
         }
      }
      
      public function get next() : Class
      {
         return _next;
      }
      
      public function set next(param1:Class) : void
      {
         if(ClassUtils.getClassByObject(_current) != param1)
         {
            if(_next != param1)
            {
               _next = param1;
            }
         }
         else
         {
            _next = null;
         }
      }
      
      public function get current() : Animation
      {
         return _current;
      }
      
      public function set current(param1:Animation) : void
      {
         previous = _current;
         _current = param1;
         _next = null;
      }
      
      public function addParts(... rest) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < rest.length)
         {
            partsApplied.push(String(rest[_loc2_]));
            _loc2_++;
         }
      }
      
      public function getLabelIndex(param1:String) : int
      {
         return _current.data.getLabelIndex(param1);
      }
   }
}

