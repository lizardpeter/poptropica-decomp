package game.ui.card
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.ui.CardItem;
   import game.util.DataUtils;
   
   public class MultiFrameContentView extends CardContentView
   {
      
      private var _asset:MovieClip;
      
      public function MultiFrameContentView(param1:DisplayObjectContainer = null)
      {
         super(param1);
      }
      
      override public function create(param1:CardItem, param2:Function = null) : void
      {
         super.loadFile(param1.cardData.cardClassParams.params[0].value,cardContentLoaded,param1,param2);
      }
      
      private function cardContentLoaded(param1:DisplayObjectContainer, param2:CardItem, param3:Function = null) : void
      {
         super.unpause();
         if(param1 != null)
         {
            _asset = param1 as MovieClip;
            this.groupContainer.addChild(_asset);
            if(DataUtils.isValidStringOrNumber(param2.value))
            {
               _asset.gotoAndStop(param2.value);
            }
            else
            {
               _asset.gotoAndStop(1);
            }
         }
         if(param3 != null)
         {
            param3();
         }
      }
      
      override public function update(param1:CardItem) : void
      {
         if(_asset != null)
         {
            _asset.gotoAndStop(param1.value);
         }
      }
   }
}

