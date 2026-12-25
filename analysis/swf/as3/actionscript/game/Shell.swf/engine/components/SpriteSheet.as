package engine.components
{
   import ash.core.Component;
   import flash.display.BitmapData;
   import flash.utils.Dictionary;
   
   public class SpriteSheet extends Component
   {
      
      private var _cache:Dictionary;
      
      public function SpriteSheet()
      {
         super();
         _cache = new Dictionary();
      }
      
      public function retrieve(param1:String) : Vector.<BitmapData>
      {
         return _cache[param1];
      }
      
      public function add(param1:Vector.<BitmapData>, param2:String) : void
      {
         _cache[param2] = param1;
      }
   }
}

