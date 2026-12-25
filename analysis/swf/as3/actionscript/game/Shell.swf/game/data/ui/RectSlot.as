package game.data.ui
{
   import flash.geom.Rectangle;
   
   public class RectSlot
   {
      
      public var index:int;
      
      public var rect:Rectangle;
      
      public function RectSlot(param1:int = -1, param2:Rectangle = null)
      {
         super();
         this.index = param1;
         if(param2 != null)
         {
            this.rect = param2;
         }
      }
      
      public function clone() : RectSlot
      {
         var _loc1_:RectSlot = new RectSlot();
         _loc1_.rect = this.rect.clone();
         _loc1_.index = index;
         return _loc1_;
      }
   }
}

