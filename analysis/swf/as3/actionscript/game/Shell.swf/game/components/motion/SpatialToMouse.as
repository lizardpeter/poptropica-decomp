package game.components.motion
{
   import ash.core.Component;
   import flash.display.DisplayObject;
   
   public class SpatialToMouse extends Component
   {
      
      public var container:DisplayObject;
      
      public var axis:String;
      
      public var locked:Boolean;
      
      public function SpatialToMouse(param1:DisplayObject, param2:String = null, param3:Boolean = false)
      {
         super();
         this.container = param1;
         this.axis = param2;
         this.locked = param3;
      }
   }
}

