package game.components.render
{
   import ash.core.Component;
   import flash.display.DisplayObject;
   
   public class FollowDisplayIndex extends Component
   {
      
      private var _leader:DisplayObject;
      
      private var _indexOffset:int = 1;
      
      public function FollowDisplayIndex(param1:DisplayObject, param2:int = 1)
      {
         super();
         this.leader = param1;
         this.indexOffset = param2;
      }
      
      public function get leader() : DisplayObject
      {
         return _leader;
      }
      
      public function set leader(param1:DisplayObject) : void
      {
         if(_leader != param1)
         {
            _leader = param1;
         }
      }
      
      public function get indexOffset() : int
      {
         return _indexOffset;
      }
      
      public function set indexOffset(param1:int) : void
      {
         if(param1 != 0)
         {
            if(_indexOffset != param1)
            {
               _indexOffset = param1;
            }
         }
      }
   }
}

