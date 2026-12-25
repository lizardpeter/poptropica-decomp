package game.scenes.deepDive2.shared
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.ui.CardItem;
   import game.scenes.deepDive2.DeepDive2Events;
   import game.ui.card.CardContentView;
   import game.util.EntityUtils;
   
   public class PuzzleKeyCardView extends CardContentView
   {
      
      private var _events:DeepDive2Events;
      
      private const piecesDir:String = "items/deepDive2/puzzle_key.swf";
      
      public function PuzzleKeyCardView(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function create(cardItem:CardItem, onComplete:Function = null) : void
      {
         super.loadFile("items/deepDive2/puzzle_key.swf",cardContentLoaded,!shellApi.checkEvent("puzzle_assembled"),onComplete);
      }
      
      private function cardContentLoaded(asset:DisplayObjectContainer, inPieces:Boolean, handler:Function = null) : void
      {
         var i:int = 0;
         var j:int = 0;
         super.unpause();
         super.groupContainer.addChild(asset);
         var tablet:Entity = EntityUtils.createSpatialEntity(this,asset,groupContainer);
         var puzzle:MovieClip = tablet.get(Display).displayObject["cardContent"];
         if(inPieces)
         {
            for(i = 1; i <= 6; )
            {
               if(!shellApi.checkEvent("got_puzzle_piece_" + i))
               {
                  puzzle["piece" + i].visible = 0;
               }
               i++;
            }
            puzzle["whole"].visible = 0;
         }
         else
         {
            j = 1;
            while(j <= 6)
            {
               puzzle["piece" + j].visible = 0;
               j++;
            }
            puzzle["whole"].visible = 1;
         }
         if(handler != null)
         {
            handler();
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

