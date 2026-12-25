package game.components.render
{
   import ash.core.Component;
   
   public class PlatformDepthCollision extends Component
   {
      
      private var _depth:Number = 0;
      
      public function PlatformDepthCollision()
      {
         super();
      }
      
      public function get depth() : Number
      {
         return this._depth;
      }
      
      public function set depth(param1:Number) : void
      {
         if(isFinite(param1))
         {
            this._depth = param1;
         }
      }
   }
}

