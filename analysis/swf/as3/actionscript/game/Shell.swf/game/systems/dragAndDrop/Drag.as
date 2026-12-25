package game.systems.dragAndDrop
{
   import ash.core.Component;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   
   public class Drag extends Component
   {
      
      public var origin:Point;
      
      public var rate:Number;
      
      public var enabled:Boolean = true;
      
      public var id:String;
      
      public var asset:DisplayObjectContainer;
      
      public function Drag(param1:DisplayObjectContainer, param2:String = null, param3:Point = null, param4:Number = 1)
      {
         super();
         this.asset = param1;
         this.id = param2;
         this.origin = param3;
         this.rate = param4;
      }
   }
}

