package game.scenes.con2.shared.popups
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.ui.CardItem;
   import game.creators.ui.ToolTipCreator;
   import game.scene.template.ui.CardGroup;
   import game.scene.template.ui.CardGroupPop;
   import game.scenes.con2.shared.CCGCardManager;
   import game.ui.card.CardView;
   import game.ui.popup.Popup;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.SceneUtil;
   import game.util.TweenUtils;
   
   public class CardDeck extends Popup
   {
      
      private const CARD_SCALE:Number = 0.67;
      
      private const CARD_UP_SCALE:Number = 0.85;
      
      private const TWEEN_TIME:Number = 0.5;
      
      private var _currentCard:Entity;
      
      private var _cardList:Array;
      
      private var _numCards:Number = 0;
      
      private var _cardsLoaded:Number = 0;
      
      private var _cardManager:CCGCardManager;
      
      public function CardDeck(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         this.pauseParent = true;
         this.darkenBackground = true;
         this.autoOpen = true;
         this.groupPrefix = "scenes/con2/shared/popups/";
         this.screenAsset = "cardDeck.swf";
         this.load();
      }
      
      override public function loaded() : void
      {
         super.preparePopup();
         this.loadCloseButton("",35,35);
         this.letterbox(this.screen.content,new Rectangle(0,0,960,640),true);
         _cardManager = shellApi.getManager(CCGCardManager) as CCGCardManager;
         retrievedCards();
      }
      
      private function retrievedCards() : void
      {
         var cardView:CardView = null;
         var deckSpatial:Spatial = null;
         var benchSpatial:Spatial = null;
         var cardString:String = _cardManager.getDeck(shellApi.island);
         SceneUtil.lockInput(this,true);
         var cards:Array = DataUtils.getArray(cardString);
         _numCards = cards.length;
         _cardList = new Array(_numCards);
         var cardGroup:CardGroupPop = getGroupById("cardGroup") as CardGroupPop;
         var cardWidth:Number = CardGroup.CARD_BOUNDS.width * 0.67;
         var startX:Number = cardWidth * 0.5;
         var deckOffsetX:Number = (screen.content.deck.width - cardWidth) / 9;
         var benchOffsetX:Number = _numCards > 11 ? (screen.content.bench.width - cardWidth) / (_numCards - 11) : 0;
         var offsetY:Number = CardGroup.CARD_BOUNDS.height * 0.67 * 0.5;
         var i:int = _numCards < 9 ? _numCards - 1 : 9;
         i;
         while(i >= 0)
         {
            cardView = cardGroup.createCardView(this);
            cardGroup.createCardViewByItem(this,screen.content,cards[i],shellApi.island,cardView,Command.create(cardCreated,cardView,cardClicked));
            deckSpatial = cardView.cardEntity.get(Spatial);
            deckSpatial.x = screen.content.deck.x + startX + deckOffsetX * i;
            deckSpatial.y = screen.content.deck.y - screen.content.deck.height * 0.5 + offsetY;
            deckSpatial.scale = 0.67;
            cardView.cardEntity.add(new CardOrganizer(cards[i],screen.content.numChildren - 1,new Point(deckSpatial.x,deckSpatial.y),true));
            _cardList[i] = cardView.cardEntity;
            i--;
         }
         var fraction:int = _numCards - 9;
         for(i = _numCards - 1; i > 9; )
         {
            cardView = cardGroup.createCardView(this);
            cardGroup.createCardViewByItem(this,screen.content,cards[i],shellApi.island,cardView,Command.create(cardCreated,cardView,cardClicked));
            benchSpatial = cardView.cardEntity.get(Spatial);
            benchSpatial.x = screen.content.bench.x + screen.content.bench.width * (i - 9) / fraction;
            benchSpatial.y = screen.content.bench.y + offsetY;
            benchSpatial.scale = 0.67;
            cardView.cardEntity.add(new CardOrganizer(cards[i],screen.content.numChildren - 1,new Point(benchSpatial.x,benchSpatial.y),false));
            _cardList[i] = cardView.cardEntity;
            i--;
         }
      }
      
      private function cardCreated(cardItem:CardItem, cardView:CardView, handler:Function) : void
      {
         if(!cardItem.bitmapWrapper)
         {
            cardView.bitmapCardAll(0.67);
         }
         cardView.displayCardItem();
         cardView.hide(false);
         var interaction:Interaction = InteractionCreator.addToEntity(cardView.cardEntity,["click"]);
         interaction.click.add(handler);
         ToolTipCreator.addToEntity(cardView.cardEntity);
         _cardsLoaded++;
         if(_numCards == _cardsLoaded)
         {
            SceneUtil.lockInput(this,false,false);
            super.groupReady();
         }
      }
      
      private function cardClicked(card:Entity) : void
      {
         var currentOrgainzer:CardOrganizer = null;
         var currentDisplay:Display = null;
         var currentSpatial:Spatial = null;
         var tempPoint:Point = null;
         var tempIndex:Number = NaN;
         var glow:uint = 0;
         var ySpot:Number = NaN;
         var xSpot:Number = NaN;
         var cardDisplay:Display = card.get(Display);
         var cardSpatial:Spatial = card.get(Spatial);
         var cardOrganizer:CardOrganizer = card.get(CardOrganizer);
         if(_currentCard)
         {
            currentOrgainzer = _currentCard.get(CardOrganizer);
            currentDisplay = _currentCard.get(Display);
            currentSpatial = _currentCard.get(Spatial);
            if(currentOrgainzer.deckCard != cardOrganizer.deckCard)
            {
               currentOrgainzer.deckCard = !currentOrgainzer.deckCard;
               cardOrganizer.deckCard = !cardOrganizer.deckCard;
               cardDisplay.container.addChildAt(currentDisplay.displayObject,cardOrganizer.index);
               currentDisplay.container.addChildAt(cardDisplay.displayObject,currentOrgainzer.index);
               TweenUtils.globalTo(this,currentSpatial,0.5,{
                  "x":cardOrganizer.pos.x,
                  "y":cardOrganizer.pos.y,
                  "scale":0.67
               });
               TweenUtils.globalTo(this,cardSpatial,0.5,{
                  "x":currentOrgainzer.pos.x,
                  "y":currentOrgainzer.pos.y,
                  "scale":0.67
               });
               tempPoint = cardOrganizer.pos;
               cardOrganizer.pos = currentOrgainzer.pos;
               currentOrgainzer.pos = tempPoint;
               tempIndex = cardOrganizer.index;
               cardOrganizer.index = currentOrgainzer.index;
               currentOrgainzer.index = tempIndex;
               swapCardSpots(card,_currentCard);
               _currentCard = null;
               return;
            }
            currentDisplay.container.setChildIndex(currentDisplay.displayObject,currentOrgainzer.index);
            TweenUtils.globalTo(this,currentSpatial,0.5,{
               "x":currentOrgainzer.pos.x,
               "y":currentOrgainzer.pos.y,
               "scale":0.67
            });
         }
         if(_currentCard != card)
         {
            glow = cardOrganizer.deckCard ? 16711680 : 65280;
            ySpot = Number(cardOrganizer.deckCard ? screen.content.deck.y : shellApi.viewportHeight - 10 - CardGroup.CARD_BOUNDS.height * 0.85 * 0.5);
            xSpot = cardSpatial.x;
            if(xSpot - CardGroup.CARD_BOUNDS.width * 0.85 * 0.5 < 0)
            {
               xSpot = CardGroup.CARD_BOUNDS.width * 0.85 * 0.5 + 10;
            }
            else if(xSpot + CardGroup.CARD_BOUNDS.width * 0.85 * 0.5 > shellApi.viewportWidth)
            {
               xSpot = shellApi.viewportWidth - CardGroup.CARD_BOUNDS.width * 0.85 * 0.5 - 10;
            }
            DisplayUtils.moveToTop(cardDisplay.displayObject);
            TweenUtils.globalTo(this,cardSpatial,0.5,{
               "y":ySpot,
               "x":xSpot,
               "scale":0.85
            });
            _currentCard = card;
         }
         else
         {
            _currentCard = null;
         }
      }
      
      private function swapCardSpots(card1:Entity, card2:Entity) : void
      {
         var tempIndex:Number = _cardList.indexOf(card2);
         _cardList[_cardList.indexOf(card1)] = card2;
         _cardList[tempIndex] = card1;
      }
      
      override public function close(removeOnClose:Boolean = true, onClosedHandler:Function = null) : void
      {
         var cardString:String = null;
         var i:int = 0;
         if(_cardList != null)
         {
            cardString = "";
            for(i = 0; i < _cardList.length; )
            {
               if(i != 0)
               {
                  cardString += ",";
               }
               cardString += _cardList[i].get(CardOrganizer).id;
               i++;
            }
            _cardManager.updateDeck(cardString,shellApi.island);
         }
         super.close(removeOnClose,onClosedHandler);
      }
   }
}

