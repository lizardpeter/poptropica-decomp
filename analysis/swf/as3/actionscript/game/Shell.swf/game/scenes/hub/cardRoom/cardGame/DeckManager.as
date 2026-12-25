package game.scenes.hub.cardRoom.cardGame
{
   import ash.core.Entity;
   import engine.util.Command;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import game.components.ui.CardItem;
   import game.creators.ui.ButtonCreator;
   import game.scene.template.ui.CardGroup;
   import game.scene.template.ui.CardGroupPop;
   import game.scenes.con2.shared.CCGCardManager;
   import game.ui.card.CardView;
   import game.ui.elements.ConfirmationDialogBox;
   import game.ui.popup.Popup;
   import game.util.EntityUtils;
   import game.util.TextUtils;
   
   public class DeckManager extends Popup
   {
      
      private var _cardLayout:CardLayoutData;
      
      private var _cardGroup:CardGroup;
      
      private var _cardManager:CCGCardManager;
      
      private var _cardsToLoad:uint = 0;
      
      private var cards:Dictionary;
      
      private var inspectingDeck:Boolean;
      
      private var inspectionNumber:Number = NaN;
      
      private var content:MovieClip;
      
      private var title:TextField;
      
      private var restOfCollection:Array;
      
      private var deck:Array;
      
      private const CARD_SLOT:String = "cardSlot";
      
      private const DECK_SLOT:String = "deckSlot";
      
      private const ITEM:String = "item";
      
      private var addBtn:Entity;
      
      private var removeBtn:Entity;
      
      private var inspectionDisplay:DisplayObjectContainer;
      
      public function DeckManager(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         this.screenAsset = "card_manager.swf";
         this.groupPrefix = "scenes/hub/cardRoom/cardGame/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         loadFile("cards.xml",cardsLoaded);
      }
      
      private function cardsLoaded(xml:XML) : void
      {
         var cardGroup:CardGroupData = null;
         var cardView:CardView = null;
         var i:int = 0;
         var j:int = 0;
         _cardLayout = new CardLayoutData(xml);
         _cardGroup = getGroupById("cardGroup") as CardGroupPop;
         _cardManager = shellApi.getManager(CCGCardManager) as CCGCardManager;
         restOfCollection = _cardManager.getDeck().split(",");
         deck = restOfCollection.splice(0,10);
         cards = new Dictionary();
         for(i = 0; i < _cardLayout.cardGroups.length; )
         {
            cardGroup = _cardLayout.cardGroups[i];
            for(j = 0; j < cardGroup.cards.length; )
            {
               cardView = _cardGroup.createCardView(this);
               _cardGroup.createCardViewByItem(this,null,"item" + cardGroup.cards[j],"store",cardView,Command.create(cardCreated,cardView));
               _cardsToLoad++;
               j++;
            }
            i++;
         }
      }
      
      private function cardCreated(cardItem:CardItem, cardView:CardView) : void
      {
         if(!cardItem.bitmapWrapper)
         {
            cardView.bitmapCardBack(CardGroup.CARD_BOUNDS,1);
         }
         cardView.displayCardItem();
         cardView.hide(false);
         var bitmapData:BitmapData = createBitmapData(cardView.cardDisplay);
         var quantity:uint = 0;
         var cardId:String = cardItem.itemId.substr("item".length);
         var lastIndex:int = -1;
         var index:int = restOfCollection.indexOf(cardId);
         while(index > lastIndex)
         {
            quantity++;
            lastIndex = index;
            index = restOfCollection.indexOf(cardId,lastIndex);
         }
         cards[cardItem.itemId] = new CollectedCardsData(cardView,quantity,bitmapData);
         --_cardsToLoad;
         if(_cardsToLoad == 0)
         {
            super.load();
         }
      }
      
      override public function loaded() : void
      {
         var clip:MovieClip = null;
         var i:int = 0;
         super.preparePopup();
         content = screen.content;
         content.x = (shellApi.viewportWidth - 960) / 2;
         content.y = (shellApi.viewportHeight - 640) / 2;
         screen.bg.height = shellApi.viewportHeight;
         screen.bg.width = shellApi.viewportWidth;
         inspectionDisplay = content["display"];
         title = TextUtils.refreshText(content["title"],"CreativeBlock BB");
         content.removeChild(title);
         convertContainer(content);
         content.addChild(title);
         for(i = 0; i < 10; )
         {
            if(i < 4)
            {
               clip = content["cardSlot" + i];
               ButtonCreator.createButtonEntity(clip,this,Command.create(inspectCard,i,false));
            }
            clip = content["deckSlot" + i];
            ButtonCreator.createButtonEntity(clip,this,Command.create(inspectCard,i,true));
            i++;
         }
         ButtonCreator.createButtonEntity(content["scrollUp"],this,Command.create(scrollCards,-1));
         ButtonCreator.createButtonEntity(content["scrollDown"],this,Command.create(scrollCards,1));
         addBtn = ButtonCreator.createButtonEntity(content["addBtn"],this,addCard);
         EntityUtils.visible(addBtn,false,true);
         removeBtn = ButtonCreator.createButtonEntity(content["removeBtn"],this,removeCard);
         EntityUtils.visible(removeBtn,false,true);
         displayDeck();
         displayGroup();
         inspectCard(null,0,false);
         loadCloseButton();
      }
      
      private function removeCard(entity:Entity) : void
      {
         var cardName:String = null;
         var ccd:CollectedCardsData = null;
         if(!isNaN(inspectionNumber) && inspectingDeck)
         {
            cardName = deck[inspectionNumber];
            ccd = cards["item" + cardName];
            ccd.quantity++;
            restOfCollection = restOfCollection.concat(deck.splice(inspectionNumber,1));
            inspectionDisplay.removeChildAt(1);
            inspectionNumber = NaN;
            displayDeck();
            displayGroup();
            EntityUtils.visible(entity,false);
         }
      }
      
      private function addCard(entity:Entity) : void
      {
         var cardName:String = null;
         var index:int = 0;
         var ccd:CollectedCardsData = null;
         var popup:ConfirmationDialogBox = null;
         if(!isNaN(inspectionNumber) && !inspectingDeck)
         {
            cardName = _cardLayout.cardGroups[_cardLayout.groupNumber].cards[inspectionNumber];
            index = restOfCollection.indexOf(cardName);
            if(deck.length < 10 && index >= 0)
            {
               deck = deck.concat(restOfCollection.splice(index,1));
               inspectionDisplay.removeChildAt(1);
               inspectionNumber = NaN;
               displayDeck();
               ccd = cards["item" + cardName];
               ccd.quantity--;
               displayGroup();
               EntityUtils.visible(entity,false);
            }
            else
            {
               popup = parent.addChildGroup(new ConfirmationDialogBox(1,"Your deck is full!")) as ConfirmationDialogBox;
               popup.init(screen);
            }
         }
      }
      
      private function scrollCards(entity:Entity, direction:int) : void
      {
         _cardLayout.groupNumber += direction;
         if(_cardLayout.groupNumber < 0)
         {
            _cardLayout.groupNumber = _cardLayout.cardGroups.length - 1;
         }
         else if(_cardLayout.groupNumber >= _cardLayout.cardGroups.length)
         {
            _cardLayout.groupNumber = 0;
         }
         displayGroup();
      }
      
      private function inspectCard(entity:Entity, index:int, fromDeck:Boolean) : void
      {
         var cardName:String = fromDeck ? deck[index] : _cardLayout.cardGroups[_cardLayout.groupNumber].cards[index];
         if(index == inspectionNumber && inspectingDeck == fromDeck || cardName == null)
         {
            return;
         }
         var ccd:CollectedCardsData = cards["item" + cardName];
         if(ccd.quantity == 0 && !fromDeck)
         {
            EntityUtils.visible(addBtn,false);
            EntityUtils.visible(removeBtn,false);
         }
         else
         {
            EntityUtils.visible(addBtn,!fromDeck);
            EntityUtils.visible(removeBtn,fromDeck);
         }
         inspectionNumber = index;
         inspectingDeck = fromDeck;
         displayCard(ccd,inspectionDisplay);
      }
      
      private function displayGroup() : void
      {
         var cardGroup:CardGroupData = _cardLayout.cardGroups[_cardLayout.groupNumber];
         title.text = cardGroup.title;
         displayCards(cardGroup.cards,"cardSlot");
      }
      
      private function displayDeck() : void
      {
         displayCards(deck,"deckSlot");
      }
      
      private function displayCards(list:Array, slot:String) : void
      {
         var cardView:* = null;
         var cardName:String = null;
         var display:DisplayObjectContainer = null;
         var i:int = 0;
         var max:int = slot == "deckSlot" ? 10 : 4;
         var checkContents:Array = slot == "deckSlot" ? deck : restOfCollection;
         for(i = 0; i < max; )
         {
            display = content[slot + i];
            if(i < list.length)
            {
               cardName = list[i];
               displayCard(cards["item" + cardName],display,checkContents.indexOf(cardName) >= 0 ? 1 : 0.25);
            }
            else if(display.numChildren > 1)
            {
               display.removeChildAt(1);
            }
            i++;
         }
      }
      
      private function displayCard(collectedCardData:CollectedCardsData, display:DisplayObjectContainer, alpha:Number = 1) : void
      {
         if(display.numChildren > 1)
         {
            display.removeChildAt(1);
         }
         display.addChild(createBitmapSprite(collectedCardData.cardView.cardDisplay,1,null,true,0,collectedCardData.bitmapData)).alpha = alpha;
      }
      
      override public function close(removeOnClose:Boolean = true, onClosedHandler:Function = null) : void
      {
         var confirmText:String = "yes";
         var cancelText:String = "no";
         var text:String = "Do you want to save the changes you have made to your deck?";
         var confirmMethod:Function = saveDeck;
         var cancelMethod:Function = super.close;
         if(deck.length < 10)
         {
            text = "Your deck does not have enough cards. Your changes will not be saved";
            confirmText = "okay";
            cancelText = "cancel";
            confirmMethod = super.close;
            cancelMethod = null;
         }
         var popup:ConfirmationDialogBox = parent.addChildGroup(new ConfirmationDialogBox(2,text,confirmMethod,cancelMethod)) as ConfirmationDialogBox;
         popup.configData(null,null,confirmText,cancelText);
         popup.init(screen);
      }
      
      private function saveDeck() : void
      {
         var deckString:String = String(deck) + String(restOfCollection);
         _cardManager.updateDeck(deckString);
         super.close();
      }
   }
}

