package game.ui.card
{
   import flash.display.DisplayObjectContainer;
   import game.components.ui.CardItem;
   import game.data.ui.card.CardItemData;
   
   public class MovieClipContentView extends CardContentView
   {
      
      private var _assets:Array;
      
      public function MovieClipContentView(param1:DisplayObjectContainer = null)
      {
         super(param1);
         _assets = [];
      }
      
      override public function create(param1:CardItem, param2:Function = null) : void
      {
         var _loc4_:int = 0;
         var _loc3_:CardItemData = param1.cardData;
         _loc4_ = 0;
         while(_loc4_ < param1.cardData.cardClassParams.length)
         {
            super.loadFile(_loc3_.cardClassParams.params[_loc4_].value,cardContentLoaded,_loc4_,_loc3_.cardClassParams.length,param2);
            _loc4_++;
         }
      }
      
      override public function update(param1:CardItem) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _assets.length)
         {
            _assets[_loc2_].visible = false;
            _loc2_++;
         }
         _assets[Number(param1.value)].visible = true;
      }
      
      private function cardContentLoaded(param1:DisplayObjectContainer, param2:int, param3:int, param4:Function) : void
      {
         super.groupContainer.addChild(param1);
         if(param2 != 0)
         {
            param1.visible = false;
         }
         _assets[param2] = param1;
         if(param4 != null)
         {
            if(param2 == param3 - 1)
            {
               param4();
            }
         }
      }
      
      override public function destroy() : void
      {
         _assets = null;
         super.destroy();
      }
   }
}

