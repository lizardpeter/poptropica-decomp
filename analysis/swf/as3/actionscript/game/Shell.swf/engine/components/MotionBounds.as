package engine.components
{
   import ash.core.Component;
   import flash.geom.Rectangle;
   
   public class MotionBounds extends Component
   {
      
      public var box:Rectangle;
      
      public var top:Boolean = false;
      
      public var bottom:Boolean = false;
      
      public var left:Boolean = false;
      
      public var right:Boolean = false;
      
      public var reposition:Boolean = true;
      
      public function MotionBounds(param1:Rectangle = null)
      {
         super();
         if(param1)
         {
            box = param1;
         }
      }
   }
}

