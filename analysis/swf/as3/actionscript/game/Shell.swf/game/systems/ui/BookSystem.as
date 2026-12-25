package game.systems.ui
{
   import game.nodes.ui.BookNode;
   import game.systems.GameSystem;
   
   public class BookSystem extends GameSystem
   {
      
      public function BookSystem()
      {
         super(BookNode,updateNode,nodeAdded);
         this._defaultPriority = 10;
      }
      
      private function updateNode(param1:BookNode, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         if(!param1.book.invalidate)
         {
            return;
         }
         if(param1.book.ease)
         {
            _loc3_ = param1.book.offsetX - param1.addition.x;
            _loc4_ = param1.book.offsetY - param1.addition.y;
            if(Math.abs(_loc3_) < param1.book.minDelta && Math.abs(_loc4_) < param1.book.minDelta)
            {
               this.pageTurnComplete(param1);
               return;
            }
            param1.addition.x += _loc3_ * param1.book.rate * param2;
            param1.addition.y += _loc4_ * param1.book.rate * param2;
         }
         else
         {
            this.pageTurnComplete(param1);
         }
      }
      
      private function pageTurnComplete(param1:BookNode) : void
      {
         param1.book.invalidate = false;
         param1.addition.x = param1.book.offsetX;
         param1.addition.y = param1.book.offsetY;
         param1.book.pageTurnFinished.dispatch(param1.book);
      }
      
      private function nodeAdded(param1:BookNode) : void
      {
         this.pageTurnComplete(param1);
      }
   }
}

