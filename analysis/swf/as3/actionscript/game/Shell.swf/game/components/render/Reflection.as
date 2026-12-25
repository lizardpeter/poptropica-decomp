package game.components.render
{
   import ash.core.Component;
   import flash.geom.ColorTransform;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class Reflection extends Component
   {
      
      public var types:Dictionary = new Dictionary();
      
      public var colorTransform:ColorTransform;
      
      public var blendMode:String;
      
      public var clipRect:Rectangle;
      
      public function Reflection(param1:Array = null)
      {
         super();
         if(param1)
         {
            for each(var _loc2_:String in param1)
            {
               this.types[_loc2_] = true;
            }
         }
         else
         {
            this.types["default"] = true;
         }
      }
   }
}

