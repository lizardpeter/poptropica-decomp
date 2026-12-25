package engine.components
{
   import ash.core.Component;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class Camera extends Component
   {
      
      public var scaleTarget:Number = 1;
      
      public var scaleRate:Number = 0.02;
      
      public var rate:Number = 0.2;
      
      public var layerOffsetX:Number = 0;
      
      public var layerOffsetY:Number = 0;
      
      public var scaleByMotion:Boolean = false;
      
      public var zoomInVelocity:Number;
      
      public var minCameraScale:Number = 0.75;
      
      public var maxCameraScale:Number = 1.25;
      
      private var _scaleMotionTarget:Motion;
      
      private var _initArea:Rectangle;
      
      private var _area:Rectangle;
      
      private var _view:Rectangle;
      
      private var _min:Point;
      
      private var _max:Point;
      
      private var _center:Point;
      
      private var _delta:Point;
      
      public function Camera(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number = 0, param6:Number = 0)
      {
         super();
         _initArea = new Rectangle(param5,param6,param3,param4);
         _view = new Rectangle(0,0,0,0);
         _area = new Rectangle(0,0,0,0);
         _min = new Point(0,0);
         _max = new Point(0,0);
         _center = new Point(0,0);
         _delta = new Point(0,0);
         resize(param1,param2,param3,param4,param5,param6);
      }
      
      override public function destroy() : void
      {
         _view = null;
         _area = null;
         _min = null;
         _max = null;
         super.destroy();
      }
      
      public function resize(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number = 0, param6:Number = 0) : void
      {
         _view.width = param1;
         _view.height = param2;
         _area.x = param5;
         _area.y = param6;
         _area.width = param3;
         _area.height = param4;
         _center.x = param1 * 0.5;
         _center.y = param2 * 0.5;
         _min.x = param5 + _center.x;
         _min.y = param6 + _center.y;
         _max.x = param5 + param3 - _center.x;
         _max.y = param6 + param4 - _center.y;
      }
      
      public function update(param1:Number, param2:Number) : void
      {
         _delta.x = 0;
         _delta.y = 0;
         if(param1 >= _max.x)
         {
            _view.x = _max.x - _center.x;
         }
         else if(param1 < _min.x)
         {
            _view.x = _min.x - _center.x;
         }
         else
         {
            _delta.x = param1 - this.targetX;
            _view.x += _delta.x;
         }
         if(param2 >= _max.y)
         {
            _view.y = _max.y - _center.y;
         }
         else if(param2 < _min.y)
         {
            _view.y = _min.y - _center.y;
         }
         else
         {
            _delta.y = param2 - this.targetY;
            _view.y += _delta.y;
         }
      }
      
      public function updateLimits(param1:Number) : void
      {
         var _loc2_:Number = 0.5 / param1;
         _min.x = _area.x + this.viewportWidth * _loc2_;
         _min.y = _area.y + this.viewportHeight * _loc2_;
         _max.x = _area.x + this.areaWidth - this.viewportWidth * _loc2_;
         _max.y = _area.y + this.areaHeight - this.viewportHeight * _loc2_;
      }
      
      public function get max() : Point
      {
         return _max;
      }
      
      public function get min() : Point
      {
         return _min;
      }
      
      public function set max(param1:Point) : void
      {
         _max = param1;
      }
      
      public function set min(param1:Point) : void
      {
         _min = param1;
      }
      
      public function set area(param1:Rectangle) : void
      {
         _area = param1;
      }
      
      public function get area() : Rectangle
      {
         return _area;
      }
      
      public function get viewportX() : Number
      {
         return _view.x;
      }
      
      public function get viewportY() : Number
      {
         return _view.y;
      }
      
      public function get targetDeltaX() : Number
      {
         return _delta.x;
      }
      
      public function get targetDeltaY() : Number
      {
         return _delta.y;
      }
      
      public function get viewportWidth() : Number
      {
         return _view.width;
      }
      
      public function get viewportHeight() : Number
      {
         return _view.height;
      }
      
      public function get areaWidth() : Number
      {
         return _area.width;
      }
      
      public function get areaHeight() : Number
      {
         return _area.height;
      }
      
      public function get targetX() : Number
      {
         return _view.x + _center.x;
      }
      
      public function get targetY() : Number
      {
         return _view.y + _center.y;
      }
      
      public function get center() : Point
      {
         return _center;
      }
      
      public function get initAreaWidth() : Number
      {
         return _initArea.width;
      }
      
      public function get initAreaHeight() : Number
      {
         return _initArea.height;
      }
      
      public function get viewport() : Rectangle
      {
         return _view;
      }
      
      public function get scaleMotionTarget() : Motion
      {
         return _scaleMotionTarget;
      }
      
      public function set scaleMotionTarget(param1:Motion) : void
      {
         _scaleMotionTarget = param1;
         this.zoomInVelocity = param1.minVelocity.length * 2;
      }
   }
}

