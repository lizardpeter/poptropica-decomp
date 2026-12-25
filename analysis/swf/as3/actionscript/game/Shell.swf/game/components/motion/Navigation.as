package game.components.motion
{
   import ash.core.Component;
   import flash.geom.Point;
   
   public class Navigation extends Component
   {
      
      public var active:Boolean = false;
      
      public var activate:Boolean = false;
      
      private var _path:Vector.<Point>;
      
      public var minTargetDelta:Point;
      
      public var index:Number = NaN;
      
      public var loop:Boolean;
      
      public const MIN_X_DEFAULT:Number = 25;
      
      public const MIN_Y_DEFAULT:Number = 100;
      
      public function Navigation(param1:Point = null)
      {
         super();
         this.minTargetDelta = param1 != null ? param1 : new Point(25,100);
      }
      
      public function get path() : Vector.<Point>
      {
         return _path;
      }
      
      public function set path(param1:Vector.<Point>) : void
      {
         if(_path != param1)
         {
            _path = param1;
            if(active)
            {
               activate = true;
               index = NaN;
            }
         }
      }
   }
}

