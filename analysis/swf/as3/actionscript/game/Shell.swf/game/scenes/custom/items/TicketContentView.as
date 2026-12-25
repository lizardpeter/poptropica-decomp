package game.scenes.custom.items
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.net.SharedObject;
   import flash.text.TextField;
   import game.components.ui.CardItem;
   import game.ui.card.CardContentView;
   
   public class TicketContentView extends CardContentView
   {
      
      private var _assetPath:String = "items/limited/item2739.swf";
      
      public function TicketContentView(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function create(cardItem:CardItem, onComplete:Function = null) : void
      {
         super.loadFile(_assetPath,cardContentLoaded,cardItem,onComplete);
      }
      
      private function cardContentLoaded(asset:DisplayObjectContainer, cardItem:CardItem, handler:Function = null) : void
      {
         var ticketCollectionArray:Array = null;
         var i:Number = NaN;
         var ticketProgress:String = null;
         super.unpause();
         this.groupContainer.addChild(asset);
         var lso:SharedObject = SharedObject.getLocal("Char","/");
         lso.objectEncoding = 0;
         try
         {
            ticketCollectionArray = lso.data.userData.contestIslandMap;
         }
         catch(error:Error)
         {
            ((asset as MovieClip).ticketField as TextField).text = "You have collected\nno tickets!";
            return;
         }
         var ticketsCollected:Number = 0;
         for(i = 0; i < ticketCollectionArray.length; )
         {
            if(ticketCollectionArray[i] == 1)
            {
               ticketsCollected++;
            }
            i++;
         }
         if(ticketsCollected == 1)
         {
            ticketProgress = "1 ticket";
         }
         else
         {
            ticketProgress = String(ticketsCollected) + " tickets";
         }
         ((asset as MovieClip).ticketField as TextField).text = "You have collected\n" + ticketProgress + "!";
         if(handler != null)
         {
            handler();
         }
      }
   }
}

