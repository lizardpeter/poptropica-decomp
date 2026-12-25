package game.scenes.con2.shared
{
   import engine.Manager;
   import engine.util.Command;
   import flash.utils.Dictionary;
   import game.util.DataUtils;
   
   public class CCGCardManager extends Manager
   {
      
      private const CARD_DATA_FIELD:String = "ccgcards";
      
      private var decks:Dictionary;
      
      private const GET_CCG_CARD:String = "getCCGCard_";
      
      public function CCGCardManager()
      {
         super();
      }
      
      override protected function construct() : void
      {
         decks = new Dictionary();
         shellApi.eventTriggered.add(onEventTriggered);
      }
      
      private function onEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var params:Array = null;
         var cardId:String = null;
         var island:String = null;
         var givenOne:Boolean = false;
         if(event.indexOf("getCCGCard_") == 0)
         {
            params = event.split("_");
            cardId = params[1];
            if(params.length > 2)
            {
               island = params[2];
            }
            givenOne = cardId.indexOf("-") == -1;
            if(!givenOne)
            {
               while(cardId.indexOf("-") > 0)
               {
                  cardId = cardId.replace("-",",");
               }
            }
            addCardToDeck(cardId,island,givenOne);
         }
      }
      
      public function createDeckData(onComplete:Function = null, island:String = null) : void
      {
         trace("CCGCardManager : createDeckDatadeck : checking for field.");
         if(getDeck(island) == null)
         {
            shellApi.getUserField("ccgcards",island,Command.create(deckRetrieved,island,onComplete),true);
         }
         else
         {
            trace("CCGCardManager : deck already exists.");
            if(Boolean(onComplete))
            {
               onComplete();
            }
         }
      }
      
      private function deckRetrieved(value:*, island:String, onComplete:Function = null) : void
      {
         var deckString:String = value as String;
         if(!DataUtils.validString(deckString))
         {
            trace("Error :: CCGCardManager : deck field was not found.");
         }
         else
         {
            trace("CCGCardManager : deckRetrieved : deck field found.");
         }
         updateDeck(deckString,island);
         if(onComplete != null)
         {
            onComplete();
         }
      }
      
      public function addCardToDeck(cardString:String, island:String = null, show:Boolean = false) : void
      {
         var deck:String = getDeck(island);
         deck = DataUtils.validString(deck) ? deck + "," + cardString : cardString;
         updateDeck(deck,island);
         if(show)
         {
            if(island == null)
            {
               island = "store";
            }
            shellApi.showItem(cardString,island);
         }
      }
      
      public function hasCard(cardId:String, island:String = null) : Boolean
      {
         var deck:String = getDeck(island);
         if(DataUtils.validString(deck))
         {
            if(deck.indexOf(cardId) != -1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function updateDeck(cards:String, island:String = null) : void
      {
         if(island == null)
         {
            decks["ccgcards"] = cards;
         }
         else
         {
            decks[island] = cards;
         }
         shellApi.setUserField("ccgcards",cards,island,true);
      }
      
      public function getDeck(island:String = null) : String
      {
         if(island == null)
         {
            island = "ccgcards";
         }
         return decks[island];
      }
   }
}

