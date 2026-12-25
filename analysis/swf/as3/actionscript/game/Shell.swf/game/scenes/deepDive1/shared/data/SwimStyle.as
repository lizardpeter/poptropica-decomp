package game.scenes.deepDive1.shared.data
{
   import game.scenes.deepDive1.shared.nodes.FishPathNode;
   
   public class SwimStyle
   {
      
      public var node:FishPathNode;
      
      public function SwimStyle()
      {
         super();
      }
      
      public function update(node:FishPathNode, time:Number) : Boolean
      {
         this.node = node;
         if(node.path.getCurrentData().filmable)
         {
            node.filmable.isFilmable = true;
         }
         else
         {
            node.filmable.isFilmable = false;
         }
         return true;
      }
      
      public function advanceTo(nextIndex:int, forceIndex:Boolean = false) : void
      {
         node.path.nextIndex = nextIndex;
         if(forceIndex)
         {
            node.path.currentIndex = nextIndex;
         }
      }
   }
}

