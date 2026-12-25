package game.components.render
{
   import ash.core.Component;
   
   public class PlatformDepthCollider extends Component
   {
      
      private var _priority:int = 0;
      
      private var _depth:Number = 0;
      
      private var _depthInvalidated:Boolean = false;
      
      private var _manualDepth:Boolean = false;
      
      public function PlatformDepthCollider(param1:int = 0)
      {
         super();
         this.priority = param1;
      }
      
      public function get priority() : int
      {
         return this._priority;
      }
      
      public function set priority(param1:int) : void
      {
         this._priority = param1;
         this.depthInvalidated = true;
      }
      
      public function get depth() : Number
      {
         return this._depth;
      }
      
      public function set depth(param1:Number) : void
      {
         if(isFinite(param1) && this._depth != param1)
         {
            this._depth = param1;
            this._depthInvalidated = true;
         }
      }
      
      public function get depthInvalidated() : Boolean
      {
         return this._depthInvalidated;
      }
      
      public function set depthInvalidated(param1:Boolean) : void
      {
         this._depthInvalidated = param1;
      }
      
      public function get manualDepth() : Boolean
      {
         return this._manualDepth;
      }
      
      public function set manualDepth(param1:Boolean) : void
      {
         this._manualDepth = param1;
      }
   }
}

