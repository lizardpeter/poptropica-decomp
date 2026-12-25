package game.components.ui
{
   import ash.core.Component;
   import flash.display.DisplayObject;
   import flash.geom.Rectangle;
   
   public class ScrollBox extends Component
   {
      
      public var container:DisplayObject;
      
      public var area:Rectangle;
      
      public var min:Rectangle;
      
      public var max:Rectangle;
      
      public var buffer:Number;
      
      public var offset:Number;
      
      public var reverse:Boolean = false;
      
      public var isHorizontal:Boolean = true;
      
      public var rate:int = 10;
      
      public var disable:Boolean = false;
      
      private var _velocity:Number = 0;
      
      public function ScrollBox(param1:DisplayObject, param2:Rectangle, param3:int = 10, param4:int = 10, param5:Boolean = true, param6:Number = 0)
      {
         super();
         this.container = param1;
         this.area = param2;
         this.buffer = param3;
         this.rate = param4;
         this.isHorizontal = param5;
         this.offset = param6;
         createScrollAreas();
      }
      
      public function createScrollAreas(param1:Rectangle = null, param2:Number = NaN) : void
      {
         if(param1 != null)
         {
            this.area = param1;
         }
         if(!isNaN(param2))
         {
            this.buffer = param2;
         }
         if(isHorizontal)
         {
            min = new Rectangle(this.area.x - offset,this.area.y,this.buffer,this.area.height);
            max = new Rectangle(this.area.width - this.buffer + offset,this.area.y,this.buffer,this.area.height);
         }
         else
         {
            min = new Rectangle(this.area.x,this.area.y - offset,this.area.width,this.buffer);
            max = new Rectangle(this.area.x,this.area.height - this.buffer + offset,this.area.width,this.buffer);
         }
      }
      
      public function get velocity() : Number
      {
         return _velocity;
      }
      
      public function set velocity(param1:Number) : void
      {
         _velocity = param1;
      }
   }
}

