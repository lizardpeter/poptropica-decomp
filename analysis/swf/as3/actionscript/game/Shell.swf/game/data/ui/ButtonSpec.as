package game.data.ui
{
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.util.Utils;
   
   public dynamic class ButtonSpec
   {
      
      private var _displayObjectContainer:DisplayObjectContainer = null;
      
      private var _position:Point = null;
      
      private var _container:DisplayObjectContainer = null;
      
      private var _parentGroup:Group = null;
      
      private var _label:String = null;
      
      private var _format:TextFormat = null;
      
      private var _color:Number = NaN;
      
      private var _interactions:Array = null;
      
      private var _clickHandler:Function = null;
      
      private var _pressAction:Function = null;
      
      private var _selectedPressAction:Function = null;
      
      private var _bitmap:Boolean = false;
      
      private var _bitmapScale:Number = 1;
      
      private var _cursorType:String = "";
      
      private var _isStatic:Boolean = true;
      
      public function ButtonSpec()
      {
         super();
      }
      
      public static function instanceFromInitializer(param1:Object) : ButtonSpec
      {
         return Utils.overlayObjectProperties(param1,new ButtonSpec()) as ButtonSpec;
      }
      
      public function get displayObjectContainer() : DisplayObjectContainer
      {
         return _displayObjectContainer;
      }
      
      public function get displayObject() : DisplayObjectContainer
      {
         return _displayObjectContainer;
      }
      
      public function set displayObject(param1:DisplayObjectContainer) : void
      {
         _displayObjectContainer = param1;
      }
      
      public function set displayObjectContainer(param1:DisplayObjectContainer) : void
      {
         _displayObjectContainer = param1;
      }
      
      public function get position() : Point
      {
         return _position;
      }
      
      public function set position(param1:Point) : void
      {
         _position = param1;
      }
      
      public function get container() : DisplayObjectContainer
      {
         return _container;
      }
      
      public function set container(param1:DisplayObjectContainer) : void
      {
         _container = param1;
      }
      
      public function get parentGroup() : Group
      {
         return _parentGroup;
      }
      
      public function set parentGroup(param1:Group) : void
      {
         _parentGroup = param1;
      }
      
      public function get label() : String
      {
         return _label;
      }
      
      public function set label(param1:String) : void
      {
         _label = param1;
      }
      
      public function get format() : TextFormat
      {
         return _format;
      }
      
      public function set format(param1:TextFormat) : void
      {
         _format = param1;
      }
      
      public function get interactions() : Array
      {
         return _interactions;
      }
      
      public function set interactions(param1:Array) : void
      {
         _interactions = param1;
      }
      
      public function get clickHandler() : Function
      {
         return _clickHandler;
      }
      
      public function set clickHandler(param1:Function) : void
      {
         _clickHandler = param1;
      }
      
      public function get pressAction() : Function
      {
         return _pressAction;
      }
      
      public function set pressAction(param1:Function) : void
      {
         _pressAction = param1;
      }
      
      public function get selectedPressAction() : Function
      {
         return _selectedPressAction;
      }
      
      public function set selectedPressAction(param1:Function) : void
      {
         _selectedPressAction = param1;
      }
      
      public function get bitmap() : Boolean
      {
         return _bitmap;
      }
      
      public function set bitmap(param1:Boolean) : void
      {
         _bitmap = param1;
      }
      
      public function get bitmapScale() : Number
      {
         return _bitmapScale;
      }
      
      public function set bitmapScale(param1:Number) : void
      {
         _bitmapScale = param1;
      }
      
      public function get isStatic() : Boolean
      {
         return _isStatic;
      }
      
      public function set isStatic(param1:Boolean) : void
      {
         _isStatic = param1;
      }
      
      public function get cursorType() : String
      {
         return _cursorType;
      }
      
      public function set cursorType(param1:String) : void
      {
         _cursorType = param1;
      }
   }
}

