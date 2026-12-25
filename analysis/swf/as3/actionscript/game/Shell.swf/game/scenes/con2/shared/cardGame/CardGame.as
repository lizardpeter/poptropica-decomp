package game.scenes.con2.shared.cardGame
{
   import ash.core.Entity;
   import com.greensock.easing.Back;
   import com.greensock.easing.Bounce;
   import com.greensock.easing.Linear;
   import com.greensock.easing.Quad;
   import com.greensock.easing.Sine;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextFormat;
   import game.components.entity.Dialog;
   import game.components.motion.FollowTarget;
   import game.components.timeline.Timeline;
   import game.components.ui.CardItem;
   import game.creators.entity.BitmapTimelineCreator;
   import game.data.TimedEvent;
   import game.data.ui.TransitionData;
   import game.scene.template.CharacterGroup;
   import game.scene.template.ui.CardGroup;
   import game.scene.template.ui.CardGroupPop;
   import game.scenes.con2.shared.CCGCardManager;
   import game.scenes.con2.shared.cardGame.systems.CCGAISystem.CCGAI;
   import game.scenes.con2.shared.cardGame.systems.CCGAISystem.CCGAISystem;
   import game.scenes.con2.shared.cardGame.systems.CCGHandSystem.CCGHand;
   import game.scenes.con2.shared.cardGame.systems.CCGHandSystem.CCGHandSystem;
   import game.scenes.con2.shared.cardGame.systems.CCGScoreSystem.CCGSCoreSystem;
   import game.scenes.con2.shared.cardGame.systems.CCGScoreSystem.ScoreDisplay;
   import game.scenes.con2.shared.cardGame.systems.CardSlotSystem.CardSlot;
   import game.scenes.con2.shared.cardGame.systems.CardSlotSystem.CardSlotSystem;
   import game.ui.card.CardView;
   import game.ui.popup.CharacterDialogWindow;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.TextUtils;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   import org.osflash.signals.Signal;
   
   public class CardGame extends Popup
   {
      
      public var gameComplete:Signal = new Signal(String,String,Boolean);
      
      private const MP3:String = ".mp3";
      
      private const STACK_DECK:String = "stack_deck_01.mp3";
      
      private const DRAW_CARD:String = "card_flip_01.mp3";
      
      private const SLIDE_CARD:String = "slide_card_01.mp3";
      
      private const PLACE_CARD:String = "swap_cards_01.mp3";
      
      private const PICK_CARD:String = "pick_card_0";
      
      private const CARD_THEME:String = "mighty_action_force.mp3";
      
      private const WIN:String = "mini_game_win.mp3";
      
      private const LOSE:String = "mini_game_loss.mp3";
      
      private const FORMAT_CARDSLOT:TextFormat = new TextFormat("CreativeBlock BB",48,0);
      
      private const FORMAT_DIALOG:TextFormat = new TextFormat("CreativeBlock BB",20,0,null,null,null,null,null,"center",null,null,null,2);
      
      public const ENEMY:String = "enemy";
      
      public const PLAYER:String = "player";
      
      public const ATTACK:String = "Attack";
      
      public const BOUNTY:String = "Bounty";
      
      public const DOCK:String = "Dock";
      
      private const SET_UP:String = "setUp";
      
      private const DECK:String = "Deck";
      
      private const TRAY:String = "Tray";
      
      private const PORTRAIT:String = "Portrait";
      
      private const NAME:String = "Name";
      
      private const HAND:String = "Hand";
      
      private const SCORE:String = "score";
      
      private const SHOW_HIDE:String = "showHide";
      
      private const CARD_IN:String = "cardIn";
      
      private const ENEMY_DATA:String = "ccgnpcs.xml";
      
      private const DIALOG_BUFFER:Number = 10;
      
      private const DIALOG_HEAD_POSITION:Point = new Point(55,40);
      
      private const CARD_SCALE:Number = 0.6;
      
      private const CARD_DRAWN_SCALE:Number = 0.7;
      
      private const TRAY_BUFFER_Y:uint = 60;
      
      private const BOARD_CARD_BUFFER:uint = 10;
      
      private const CARD_HAND_X:uint = 115;
      
      public const CARD_FLIP_SPEED:Number = 0.33;
      
      private var _cardBounds:Rectangle;
      
      private var _playerPlaceCardInHand:Point = new Point(115,0);
      
      private var _enemyPlaceCardInHand:Point = new Point(115,0);
      
      private var _dialogPlayer:CharacterDialogWindow;
      
      private var _dialogOpponent:CharacterDialogWindow;
      
      public var turnBaseGroup:TurnBasedCCG;
      
      private var _content:MovieClip;
      
      private var _dockRect:Rectangle;
      
      private var _attackRect:Rectangle;
      
      private var _bountyRect:Rectangle;
      
      private var _cardGroup:CardGroupPop;
      
      private var _charGroup:CharacterGroup;
      
      private var _npcId:String;
      
      private var _reward:String = "";
      
      private var _won:Boolean = _gameOver = false;
      
      private var _gameOver:Boolean;
      
      private var _cardBack:BitmapData;
      
      private var _endPopup:Entity;
      
      private var _sides:Array = ["enemy","player"];
      
      private var _trayShowing:Boolean = false;
      
      public var showCards:Boolean = true;
      
      private var _cardsReady:Boolean = false;
      
      private var _firstTurn:Boolean = true;
      
      private var enemyAlmost13:Boolean = false;
      
      private var playerAlmost13:Boolean = false;
      
      private const ALMOST_13:String = "Almost13";
      
      public var dialogWindow:CharacterDialogWindow;
      
      private var _cardManager:CCGCardManager;
      
      private var cardsLocation:String;
      
      private var _tweeningTray:Boolean;
      
      private var pickUpSlotName:String;
      
      public function CardGame(container:DisplayObjectContainer = null, npcId:String = null, island:String = null)
      {
         _npcId = npcId;
         showCards = npcId != null;
         cardsLocation = island;
         super(container);
      }
      
      protected function messageCompleteHandler() : void
      {
      }
      
      public function get enemyId() : String
      {
         return _npcId;
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         this.pauseParent = true;
         this.darkenBackground = true;
         this.autoOpen = true;
         if(!DataUtils.validString(groupPrefix))
         {
            this.groupPrefix = "scenes/" + shellApi.island + "/shared/cardGame/";
         }
         this.screenAsset = "card_game.swf";
         this.load();
      }
      
      override public function destroy() : void
      {
         _cardBack.dispose();
         _cardGroup = null;
         _charGroup = null;
         _endPopup = null;
         _sides = null;
         _dialogOpponent = null;
         _dialogPlayer = null;
         super.destroy();
      }
      
      override public function load() : void
      {
         loadFiles(["ccgnpcs.xml"]);
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         addBaseSystems();
         setUpGroups();
         startMusic();
         _content = screen.content;
         this.letterbox(_content,new Rectangle(0,-10,985,736));
         setUpEnemy();
         if(_cardManager != null)
         {
            setUpPlayer();
         }
         else
         {
            _cardManager = shellApi.addManager(new CCGCardManager(),CCGCardManager) as CCGCardManager;
            _cardManager.createDeckData(setUpPlayer,cardsLocation);
         }
         createDialogWindows();
         setUpContent();
      }
      
      private function startMusic() : void
      {
         AudioUtils.getAudio(parent,"sceneSound").setVolume(0,"music");
         var audio:Audio = AudioUtils.getAudio(this);
         audio.play("music/" + "mighty_action_force.mp3",true);
         audio.fade("music/" + "mighty_action_force.mp3",shellApi.profileManager.active.musicVolume,NaN,0,"music");
      }
      
      private function setUpGroups() : void
      {
         turnBaseGroup = addChildGroup(new TurnBasedCCG(_content)) as TurnBasedCCG;
         _charGroup = getGroupById("characterGroup") as CharacterGroup;
         _cardGroup = getGroupById("cardGroup") as CardGroupPop;
         _cardManager = shellApi.getManager(CCGCardManager) as CCGCardManager;
      }
      
      private function addBaseSystems() : void
      {
         addSystem(new CCGHandSystem());
         addSystem(new CardSlotSystem());
         addSystem(new CCGAISystem());
         addSystem(new CCGSCoreSystem());
      }
      
      private function setUpPlayer() : void
      {
         var id:String = null;
         var deckString:String = _cardManager.getDeck(cardsLocation);
         var index:uint = uint(deckString.indexOf(","));
         var i:uint = 0;
         var user:CCGUser = new CCGUser("player");
         while(deckString.indexOf(",") > -1)
         {
            i++;
            index = uint(deckString.indexOf(","));
            id = deckString.substr(0,index);
            deckString = deckString.substr(index + 1);
            user.cardCollection.cards.push(new CCGCard(id));
            if(i == 10)
            {
               break;
            }
         }
         if(deckString.length > 0 && i < 10)
         {
            user.cardCollection.cards.push(new CCGCard(deckString));
         }
         randomizeCardOrder(user.cardCollection.cards);
         var playerEntity:Entity = new Entity();
         playerEntity.add(user);
         turnBaseGroup.addPlayer(playerEntity,"player");
         setUpCards();
      }
      
      private function setUpEnemy() : void
      {
         var xml:XML = getData("ccgnpcs.xml");
         if(xml)
         {
            parse(xml);
         }
         else
         {
            trace("enemy data missing");
         }
      }
      
      private function parse(xml:XML) : void
      {
         var npc:XML = null;
         var n:uint = 0;
         var card:CCGCard = null;
         var c:uint = 0;
         var cardData:XML = null;
         var i:int = 0;
         var reward:String = null;
         for(n = 0; n < xml.children().length(); )
         {
            if(xml.children()[n].attribute("id")[0] == _npcId)
            {
               npc = xml.children()[n];
               break;
            }
            n++;
         }
         if(npc == null)
         {
            trace(_npcId + " does not exist.");
            return;
         }
         var cards:XMLList = npc.child("cards")[0].child("card");
         var ai:String = npc.child("cards")[0].attribute("ai")[0];
         var user:CCGUser = new CCGUser("enemy");
         for(c = 0; c < cards.length(); )
         {
            cardData = cards[c];
            card = new CCGCard(cardData.toString());
            user.cardCollection.cards.push(card);
            c++;
         }
         randomizeCardOrder(user.cardCollection.cards);
         var entity:Entity = new Entity();
         entity.add(user).add(new CCGAI(this,1.33,ai));
         turnBaseGroup.addPlayer(entity,"enemy");
         setUpCards();
         var rewards:XML = npc.child("reward")[0];
         if(rewards == null)
         {
            _reward = null;
            return;
         }
         _reward = rewards.child("card")[0];
         if(_reward == null)
         {
            return;
         }
         i = 1;
         while(i < rewards.children().length())
         {
            reward = rewards.child("card")[i];
            if(reward != null)
            {
               _reward += "," + reward;
            }
            i++;
         }
      }
      
      private function randomizeCardOrder(cards:Vector.<CCGCard>) : void
      {
         var rand:uint = 0;
         var i:int = 0;
         var randomized:Vector.<CCGCard> = new Vector.<CCGCard>();
         while(cards.length > 0)
         {
            rand = Math.random() * cards.length;
            randomized.push(cards[rand]);
            cards.splice(rand,1);
         }
         for(i = 0; i < randomized.length; )
         {
            cards.push(randomized[i]);
            i++;
         }
      }
      
      private function setUpContent() : void
      {
         _cardBounds = CardGroup.CARD_BOUNDS.clone();
         _cardBounds.size.x *= 0.6;
         _cardBounds.size.y *= 0.6;
         _playerPlaceCardInHand.y = shellApi.viewportHeight + _cardBounds.height / 2;
         _enemyPlaceCardInHand.y = -_cardBounds.height / 2;
         setUpSplashScreens();
         setUpInteractions();
         loadCloseButton("",40,40);
      }
      
      private function positionAssets() : void
      {
         var side:String = null;
         var i:int = 0;
         var userOffsetY:Number = NaN;
         var midY:Number = super.shellApi.viewportHeight / 2;
         var contentClip:MovieClip = screen.content;
         _content["bg"].y = midY;
         var cardOffset:Number = 0;
         var deckOffset:Number = 8;
         for(i = 0; i < _sides.length; )
         {
            side = _sides[i];
            if(cardOffset == 0)
            {
               cardOffset = MovieClip(_content[side + "Deck"]).height / 2 + 10;
            }
            userOffsetY = side == "player" ? cardOffset : -cardOffset;
            _content[side + "Attack"].y = midY + userOffsetY;
            _content[side + "Dock"].y = midY + userOffsetY;
            _content[side + "Bounty"].y = midY + userOffsetY;
            _content[side + "Deck"].y = midY + userOffsetY + deckOffset;
            i++;
         }
      }
      
      private function setUpSplashScreens() : void
      {
         var clip:MovieClip = _content["splash_mc"];
         _endPopup = BitmapTimelineCreator.createBitmapTimeline(clip,true,true,null,PerformanceUtils.defaultBitmapQuality + 0.1);
         this.addEntity(_endPopup);
         var spatial:Spatial = _endPopup.get(Spatial);
         spatial.y = -200;
         EntityUtils.visible(_endPopup,false,true);
      }
      
      private function setUpCards() : void
      {
         var cardContainer:MovieClip = null;
         var cards:Vector.<CCGCard> = undefined;
         var cardView:CardView = null;
         var side:String = null;
         var card:CCGCard = null;
         var offsetY:Number = NaN;
         var cardId:String = null;
         var s:int = 0;
         var i:int = 0;
         playSound("stack_deck_01.mp3");
         if(turnBaseGroup.getPlayerById("player") == null || turnBaseGroup.getPlayerById("enemy") == null)
         {
            return;
         }
         var island:String = cardsLocation == null ? "store" : cardsLocation;
         for(s = 0; s < _sides.length; )
         {
            side = _sides[s];
            cards = turnBaseGroup.getPlayerById(side).get(CCGUser).cardCollection.cards;
            cardContainer = _content[side + "Deck"] as MovieClip;
            for(i = 0; i < cards.length; )
            {
               card = cards[i];
               cardView = _cardGroup.createCardView(this);
               cardId = card.id;
               if(island == "store")
               {
                  cardId = "item" + cardId;
               }
               _cardGroup.createCardViewByItem(this,cardContainer,cardId,island,cardView,Command.create(cardCreated,cardView,card,side));
               i++;
            }
            s++;
         }
      }
      
      private function cardCreated(cardItem:CardItem, cardView:CardView, card:CCGCard, side:String) : void
      {
         var value:String = cardItem.value;
         var index:int = value.indexOf(",");
         if(index > -1)
         {
            card.value = DataUtils.getUint(value.substr(0,index));
            card.effect = value.substring(index + 1);
         }
         else
         {
            card.value = DataUtils.getUint(value);
         }
         card.frontDisplay = cardView.cardDisplay;
         card.backDisplay = BitmapUtils.createBitmapSprite(cardView.cardDisplay,1,cardItem.bounds,true,0,_cardBack);
         var display:Display = cardView.cardEntity.get(Display);
         display.swapDisplayObject(card.backDisplay);
         cardView.cardEntity.add(card);
         if(!cardItem.bitmapWrapper)
         {
            cardView.bitmapCardBack(CardGroup.CARD_BOUNDS,1);
         }
         cardView.displayCardItem();
         cardView.hide(false);
         var spatial:Spatial = cardView.cardEntity.get(Spatial);
         var offsetScale:Number = 5;
         var user:CCGUser = turnBaseGroup.getPlayerById(side).get(CCGUser);
         spatial.x += user.deck.length * offsetScale;
         spatial.y -= user.deck.length * offsetScale;
         display.container.setChildIndex(display.displayObject,user.deck.length);
         user.deck.push(cardView.cardEntity);
         trace(turnBaseGroup.getPlayerById("player").get(CCGUser).deck.length + " " + turnBaseGroup.getPlayerById("enemy").get(CCGUser).deck.length);
         if(turnBaseGroup.getPlayerById("player").get(CCGUser).deck.length == 10 && turnBaseGroup.getPlayerById("enemy").get(CCGUser).deck.length == 10)
         {
            _cardsReady = true;
            if(_dialogOpponent.isReady)
            {
               startGame();
            }
         }
      }
      
      private function setUpInteractions() : void
      {
         var addInteraction:Boolean = false;
         var side:String = null;
         var interaction:String = null;
         var clip:MovieClip = null;
         var entity:Entity = null;
         var user:CCGUser = null;
         var s:int = 0;
         var i:int = 0;
         var interactions:Array = ["Deck","Attack","Bounty","Dock","Tray"];
         for(s = 0; s < _sides.length; )
         {
            side = _sides[s];
            addInteraction = side == "player";
            user = turnBaseGroup.getPlayerById(side).get(CCGUser);
            for(i = 0; i < interactions.length; )
            {
               interaction = interactions[i];
               clip = _content[side + interaction];
               entity = EntityUtils.createSpatialEntity(this,clip,_content).add(new Id(clip.name));
               this["setUp" + interaction](entity,user);
               i++;
            }
            s++;
         }
      }
      
      private function setUpDeck(entity:Entity, user:CCGUser) : void
      {
         var clip:MovieClip = EntityUtils.getDisplayObject(entity) as MovieClip;
         if(user.id == "player")
         {
            _cardBack = BitmapUtils.createBitmapData(clip);
         }
         clip.removeChild(clip.getChildAt(0));
      }
      
      private function setUpTray(entity:Entity, user:CCGUser) : void
      {
         var contentEntity:Entity = null;
         var interaction:Interaction = null;
         var clip:MovieClip = EntityUtils.getDisplayObject(entity) as MovieClip;
         clip.mouseEnabled = false;
         var hand:Entity = EntityUtils.createSpatialEntity(this,clip["handRef"],clip);
         hand.add(new CCGHand(user)).add(new Id(user.id + "Hand"));
         clip = clip["score"];
         BitmapUtils.convertContainer(clip,PerformanceUtils.defaultBitmapQuality + 0.1);
         clip.mouseEnabled = clip.mouseChildren = false;
         var score:Entity = EntityUtils.createSpatialEntity(this,clip);
         TimelineUtils.convertAllClips(clip,score,this);
         score.add(new ScoreDisplay(user,2));
         if(user.id == "player")
         {
            contentEntity = EntityUtils.createSpatialEntity(this,_content).add(new Id("content"));
            interaction = InteractionCreator.addToEntity(contentEntity,["down"]);
            interaction.down.add(Command.create(checkIfClickOutOfTray,user));
         }
         else
         {
            Spatial(entity.get(Spatial)).y = 0;
         }
      }
      
      private function setUpAttack(entity:Entity, user:CCGUser) : void
      {
         var interaction:Interaction = null;
         setUpCardSlot(entity);
         user.attack = entity.get(CardSlot);
         if(user.id == "player")
         {
            user.attack.text = TextUtils.convertText(Display(entity.get(Display)).displayObject["context"],FORMAT_CARDSLOT);
            _attackRect = MovieClip(EntityUtils.getDisplayObject(entity))["area"].getRect(_content);
            interaction = InteractionCreator.addToEntity(entity,["click"]);
            interaction.click.add(Command.create(clickSlot,user));
         }
      }
      
      private function setUpBounty(entity:Entity, user:CCGUser) : void
      {
         var interaction:Interaction = null;
         setUpCardSlot(entity);
         user.bounty = entity.get(CardSlot);
         if(user.id == "player")
         {
            user.bounty.text = TextUtils.convertText(Display(entity.get(Display)).displayObject["context"],FORMAT_CARDSLOT);
            _bountyRect = MovieClip(EntityUtils.getDisplayObject(entity))["area"].getRect(_content);
            interaction = InteractionCreator.addToEntity(entity,["click"]);
            interaction.click.add(Command.create(clickSlot,user));
         }
      }
      
      private function clickSlot(entity:Entity, user:CCGUser) : void
      {
         if(user.state == "place")
         {
            placeCardInSlot(entity,getEntityById(user.id + "Dock"),user);
         }
      }
      
      private function setUpDock(entity:Entity, user:CCGUser) : void
      {
         var interaction:Interaction = null;
         setUpCardSlot(entity);
         user.dock = entity.get(CardSlot);
         if(user.id == "player")
         {
            user.dock.text = TextUtils.convertText(Display(entity.get(Display)).displayObject["context"],FORMAT_CARDSLOT);
            _dockRect = EntityUtils.getDisplayObject(entity).getRect(_content);
            interaction = InteractionCreator.addToEntity(entity,["click"]);
            interaction.click.add(Command.create(clickDock,user));
         }
      }
      
      private function setUpCardSlot(entity:Entity) : void
      {
         var display:Display = entity.get(Display);
         var highlightClip:MovieClip = MovieClip(display.displayObject)["area"];
         convertContainer(highlightClip,PerformanceUtils.defaultBitmapQuality);
         highlightClip.alpha = 0;
         display.displayObject.setChildIndex(highlightClip,0);
         entity.add(new CardSlot(highlightClip,1,0.5));
      }
      
      private function checkIfClickOutOfTray(entity:Entity, user:CCGUser) : void
      {
         var audio:Audio = null;
         if(_gameOver)
         {
            audio = AudioUtils.getAudio(this);
            audio.fade("music" + "mighty_action_force.mp3",0,NaN,1,"music");
            SceneUtil.delay(this,1,close);
            return;
         }
         if(_tweeningTray)
         {
            return;
         }
         var spatial:Spatial = shellApi.inputEntity.get(Spatial);
         var viewportHalf:int = shellApi.viewportHeight / 2;
         if(_trayShowing)
         {
            if(user.currentSelection != null)
            {
               if(EntityUtils.getDisplayObject(user.currentSelection).hitTestPoint(spatial.x,spatial.y))
               {
                  return;
               }
            }
            if(spatial.y < viewportHalf)
            {
               if(user.currentSelection != null)
               {
                  placeCardInContainer(user.currentSelection,getEntityById(user.id + "Hand"));
               }
               user.currentSelection = null;
               showHideTray(entity,user,false,true);
            }
         }
         else if(spatial.y >= shellApi.viewportHeight - 60)
         {
            showHideTray(entity,user,true,true);
         }
      }
      
      private function clickDock(entity:Entity, user:CCGUser) : void
      {
         var interaction:Interaction = null;
         if(user.state == "pick")
         {
            showHideTray(entity,user);
         }
         if(user.state == "play")
         {
            if(user.attack.card != null)
            {
               interaction = user.attack.card.get(Interaction);
               interaction.up.removeAll();
               interaction.down.removeAll();
            }
            if(user.bounty.card != null)
            {
               interaction = user.bounty.card.get(Interaction);
               interaction.up.removeAll();
               interaction.down.removeAll();
            }
            turnBaseGroup.actionComplete();
         }
      }
      
      private function startGame() : void
      {
         turnBaseGroup.start();
      }
      
      public function setWinner(user:CCGUser = null) : void
      {
         var state:String = null;
         var timeline:Timeline = _endPopup.get(Timeline);
         if(user == null)
         {
            state = "tie";
         }
         else if(user.id == "player")
         {
            state = "win";
            _won = true;
         }
         else
         {
            state = "lose";
         }
         timeline.gotoAndStop(state);
         playMessage(state,false,showSpashScreen);
      }
      
      private function showSpashScreen() : void
      {
         if(_won)
         {
            playSound("mini_game_win.mp3");
         }
         else
         {
            playSound("mini_game_loss.mp3");
         }
         clearBoard();
         EntityUtils.visible(_endPopup,true);
         TweenUtils.entityTo(_endPopup,Spatial,2,{
            "y":368,
            "ease":Bounce.easeOut,
            "onComplete":tapToExit
         });
      }
      
      private function tapToExit() : void
      {
         _gameOver = true;
      }
      
      public function setUser(entity:Entity) : void
      {
         var user:CCGUser = entity.get(CCGUser);
         if(user.skip || user.hand.length == 0)
         {
            if(user.hand.length == 0)
            {
               playMessage(user.id + "_out_of_cards");
            }
            user.skip = false;
            turnBaseGroup.actionComplete();
            return;
         }
         if(user.deck.length > 0)
         {
            dealCards(entity);
            SceneUtil.delay(this,2,Command.create(startTurn,user));
         }
         else
         {
            SceneUtil.delay(this,1,Command.create(startTurn,user));
         }
      }
      
      private function startTurn(user:CCGUser) : void
      {
         user.myTurn = true;
         if(user.score.score >= 10)
         {
            if(!this[user.id + "Almost13"])
            {
               playMessage(user.id + "Almost13");
               this[user.id + "Almost13"] = true;
            }
         }
         if(user.id == "player")
         {
            if(_firstTurn)
            {
               playMessage("firstTurn");
               _firstTurn = false;
            }
         }
      }
      
      public function dealCards(userEntity:Entity, cards:uint = 1) : void
      {
         var user:CCGUser = userEntity.get(CCGUser);
         if(user.deck.length < cards)
         {
            return;
         }
         SceneUtil.addTimedEvent(this,new TimedEvent(1,cards,Command.create(animateDrawCard,user)));
      }
      
      private function showHideTray(entity:Entity, user:CCGUser, show:Boolean = true, forceShow:Boolean = false) : void
      {
         if(!canPlayAnotherCard(user) || _tweeningTray)
         {
            return;
         }
         if(!forceShow)
         {
            show = !_trayShowing;
         }
         _tweeningTray = true;
         _trayShowing = show;
         var tray:Entity = getEntityById("player" + "Tray");
         var hand:CCGHand = getEntityById("player" + "Hand").get(CCGHand);
         if(show)
         {
            TweenUtils.entityTo(tray,Spatial,0.5,{
               "y":368 + 60,
               "ease":Quad.easeOut,
               "onComplete":tweenComplete
            });
            takeCurrentSelection(hand,user,false);
         }
         else
         {
            TweenUtils.entityTo(tray,Spatial,1,{
               "y":716,
               "ease":Bounce.easeOut,
               "onComplete":tweenComplete
            });
            takeCurrentSelection(hand,user);
         }
      }
      
      private function tweenComplete() : void
      {
         _tweeningTray = false;
      }
      
      private function canPlayAnotherCard(user:CCGUser) : Boolean
      {
         if(user.hand.length == 0 || !user.myTurn)
         {
            return false;
         }
         if(user.attack.isEmpty && user.bounty.isEmpty)
         {
            return true;
         }
         if(!user.attack.isEmpty && user.bounty.isEmpty)
         {
            if(CCGCard(user.attack.card.get(CCGCard)).effect == "both")
            {
               return true;
            }
         }
         if(user.attack.isEmpty && !user.bounty.isEmpty)
         {
            if(CCGCard(user.bounty.card.get(CCGCard)).effect == "both")
            {
               return true;
            }
         }
         return false;
      }
      
      public function takeCurrentSelection(hand:CCGHand, user:CCGUser, toDock:Boolean = true) : void
      {
         if(user.currentSelection == null && toDock)
         {
            return;
         }
         hand.takeCurrentSelection = toDock;
         if(user.dock.card != null)
         {
            placeCardInHand(user,user.dock.card);
            user.dock.card = null;
         }
         if(!toDock)
         {
            return;
         }
         placeCardInDock(user,user.currentSelection);
      }
      
      private function pickUpSlotCard(card:Entity) : void
      {
         if(card.get(Tween) || _tweeningTray)
         {
            return;
         }
         playSound("pick_card_0",2);
         pickUpSlotName = getSlot();
         Display(card.get(Display)).setContainer(_content);
         card.add(new FollowTarget(shellApi.inputEntity.get(Spatial)));
      }
      
      private function dropOffSlotCard(pickUpCard:Entity, user:CCGUser) : void
      {
         if(pickUpSlotName == null || pickUpCard.get(Tween) || _tweeningTray)
         {
            return;
         }
         var slotName:String = getSlot();
         pickUpCard.remove(FollowTarget);
         var pickUpSlot:Entity = getEntityById(user.id + pickUpSlotName);
         var from:CardSlot = pickUpSlot.get(CardSlot);
         if(slotName == null || slotName == "Dock")
         {
            user.dock.card = from.card;
            if(pickUpSlotName != "Dock")
            {
               from.card = null;
            }
            if(canPlayAnotherCard(user))
            {
               showHideTray(pickUpCard,user,true,true);
            }
            else
            {
               from.card = pickUpCard;
               placeCardInContainer(pickUpCard,pickUpSlot);
            }
            pickUpSlotName = null;
            return;
         }
         if(slotName == pickUpSlotName)
         {
            placeCardInContainer(pickUpCard,pickUpSlot);
            pickUpSlotName = null;
            return;
         }
         var dropOffSlot:Entity = getEntityById(user.id + slotName);
         placeCardInSlot(dropOffSlot,pickUpSlot,user,false);
         pickUpSlotName = null;
      }
      
      private function getSlot() : String
      {
         var spatial:Spatial = shellApi.inputEntity.get(Spatial);
         if(_dockRect.contains(spatial.x,spatial.y))
         {
            return "Dock";
         }
         if(_bountyRect.contains(spatial.x,spatial.y))
         {
            return "Bounty";
         }
         if(_attackRect.contains(spatial.x,spatial.y))
         {
            return "Attack";
         }
         return null;
      }
      
      public function placeCardInSlot(toSlot:Entity, fromSlot:Entity, user:CCGUser, tween:Boolean = true) : void
      {
         var to:CardSlot = toSlot.get(CardSlot);
         var from:CardSlot = fromSlot.get(CardSlot);
         if(CardSlot.canSwapCards(from,to))
         {
            moveCardToSlot(from.card,toSlot,tween,0.6);
            if(to.card != null)
            {
               if(CCGCard(to.card.get(CCGCard)).effect == "both" && from == user.dock)
               {
                  if(to == user.attack)
                  {
                     user.bounty.card = from.card;
                     from.card = null;
                     from = user.bounty;
                     fromSlot = getEntityById(user.id + "Bounty");
                  }
                  else
                  {
                     user.attack.card = from.card;
                     from.card = null;
                     from = user.attack;
                     fromSlot = getEntityById(user.id + "Attack");
                  }
               }
               moveCardToSlot(to.card,fromSlot,0.6);
            }
            CardSlot.swapCards(from,to);
         }
         if(canPlayAnotherCard(user))
         {
            user.state = "pick";
         }
         else
         {
            user.state = "play";
         }
      }
      
      public function moveCardToSlot(card:Entity, slot:Entity, tween:Boolean = true, scale:Number = 1) : void
      {
         var slotSpatial:Spatial = null;
         if(tween)
         {
            playSound("slide_card_01.mp3");
            placeCardIntoContent(card,scale);
            slotSpatial = slot.get(Spatial);
            TweenUtils.entityTo(card,Spatial,0.5,{
               "x":slotSpatial.x,
               "y":slotSpatial.y,
               "scaleX":slotSpatial.scaleX,
               "scaleY":slotSpatial.scaleY,
               "onComplete":Command.create(placeCardInContainer,card,slot)
            });
         }
         else
         {
            playSound("pick_card_0",2);
            placeCardInContainer(card,slot);
         }
      }
      
      public function placeCardInDock(user:CCGUser, card:Entity) : void
      {
         var interaction:Interaction = null;
         moveCardToSlot(card,getEntityById(user.id + "Dock"));
         if(user.id == "player")
         {
            interaction = card.get(Interaction);
            interaction.click.removeAll();
            interaction.down.add(pickUpSlotCard);
            interaction.up.add(Command.create(dropOffSlotCard,user));
            interaction.releaseOutside.add(Command.create(dropOffSlotCard,user));
         }
         user.dock.card = card;
         user.currentSelection = null;
         user.state = "place";
      }
      
      public function placeCardIntoContent(card:Entity, scale:Number = 1) : void
      {
         var spatial:Spatial = card.get(Spatial);
         var display:Display = EntityUtils.getDisplay(card);
         var pos:Point = new Point(spatial.x,spatial.y);
         pos = DisplayUtils.localToLocalPoint(pos,display.container,_content);
         placeCardInContainer(card,getEntityById("content"));
         spatial.x = pos.x;
         spatial.y = pos.y;
         spatial.scale = scale;
      }
      
      public function placeCardInHand(user:CCGUser, card:Entity = null) : void
      {
         var interaction:Interaction = null;
         if(card == null)
         {
            card = user.deck.pop();
         }
         user.hand.push(card);
         placeCardInContainer(card,getEntityById(user.id + "Hand"));
         if(user.id == "player")
         {
            interaction = card.get(Interaction);
            interaction.click.add(Command.create(selectCard,user));
            interaction.up.removeAll();
            interaction.down.removeAll();
         }
         else if(showCards)
         {
            flipCard(user,card,false,true,true,0.7);
         }
         if(user.myTurn)
         {
            user.state = "pick";
         }
      }
      
      private function placeCardInContainer(card:Entity, parent:Entity) : void
      {
         card.remove(Tween);
         var display:Display = card.get(Display);
         var container:DisplayObjectContainer = Display(parent.get(Display)).displayObject;
         var rect:Rectangle = container.getRect(container);
         display.setContainer(container);
         var spatial:Spatial = card.get(Spatial);
         spatial.scale = 1;
         spatial.y = rect.height / 2 + rect.top;
         spatial.x = 0;
      }
      
      public function selectCard(card:Entity, user:CCGUser) : void
      {
         if(user.dock.card != null || _tweeningTray)
         {
            return;
         }
         playSound("pick_card_0",2);
         if(user.currentSelection != card)
         {
            user.currentSelection = card;
         }
         else if(user.id == "player")
         {
            showHideTray(card,user,false,true);
         }
         else
         {
            takeCurrentSelection(getEntityById(user.id + "Hand").get(CCGHand),user);
         }
      }
      
      private function animateDrawCard(user:CCGUser) : void
      {
         playSound("card_flip_01.mp3");
         var card:Entity = user.deck.pop();
         Display(card.get(Display)).setContainer(_content);
         var spatial:Spatial = card.get(Spatial);
         var deckSpatial:Spatial = getEntityById(user.id + "Deck").get(Spatial);
         spatial.x = deckSpatial.x;
         spatial.y = deckSpatial.y;
         spatial.scale = deckSpatial.scaleX;
         var yOffset:int = 20;
         var targetSpatial:Spatial = getEntityById(user.id + "Dock").get(Spatial);
         var onComplete:Function = Command.create(animateCardIntoHand,user,card);
         if(user.id == "player")
         {
            TweenUtils.entityTo(card,Spatial,0.5,{
               "x":targetSpatial.x,
               "y":targetSpatial.y + yOffset,
               "scaleY":0.7,
               "onComplete":Command.create(animateCardIntoHand,user,card)
            });
            flipCard(user,card,true,true,false,0.7);
         }
         else
         {
            TweenUtils.entityTo(card,Spatial,0.5,{
               "x":targetSpatial.x,
               "y":targetSpatial.y - yOffset,
               "scale":0.7,
               "onComplete":Command.create(animateCardIntoHand,user,card)
            });
         }
      }
      
      public function flipCard(user:CCGUser, card:Entity, playerOnly:Boolean = true, faceUp:Boolean = true, force:Boolean = false, scale:Number = 1) : void
      {
         if(user.id != "player" && playerOnly || card == null)
         {
            return;
         }
         var ccgCard:CCGCard = card.get(CCGCard);
         if(force && faceUp == ccgCard.faceUp)
         {
            return;
         }
         if(!force)
         {
            faceUp = !ccgCard.faceUp;
         }
         TweenUtils.entityTo(card,Spatial,0.33,{
            "scaleX":0,
            "ease":Linear.easeNone,
            "onComplete":Command.create(cardFlipped,user,card,faceUp,scale)
         });
      }
      
      private function cardFlipped(user:CCGUser, card:Entity, faceUp:Boolean = true, scale:Number = 1) : void
      {
         var ccgCard:CCGCard = card.get(CCGCard);
         var display:Display = card.get(Display);
         if(faceUp)
         {
            display.swapDisplayObject(ccgCard.frontDisplay);
         }
         else
         {
            display.swapDisplayObject(ccgCard.backDisplay);
         }
         ccgCard.faceUp = faceUp;
         if(user.id == "player")
         {
            InteractionCreator.addToEntity(card,["click","up","down","releaseOutside"]);
         }
         TweenUtils.entityTo(card,Spatial,0.33,{
            "scaleX":scale,
            "ease":Linear.easeNone
         });
      }
      
      private function animateCardIntoHand(user:CCGUser, card:Entity) : void
      {
         var point:Point = this["_" + user.id + "PlaceCardInHand"];
         TweenUtils.entityTo(card,Spatial,1,{
            "x":point.x,
            "y":point.y,
            "ease":Quad.easeOut,
            "onComplete":Command.create(placeCardInHand,user,card)
         });
      }
      
      public function clearBoard(currentUser:Entity = null) : void
      {
         var card:Entity = null;
         var contentEntity:* = null;
         playSound("slide_card_01.mp3");
         var user:CCGUser = turnBaseGroup.getPlayerById("player").get(CCGUser);
         var exitX:int = -200;
         card = user.attack.card;
         if(card != null)
         {
            placeCardIntoContent(card,0.6);
            TweenUtils.entityTo(card,Spatial,1,{
               "x":exitX,
               "onComplete":Command.create(removeCard,card,user.attack)
            });
         }
         card = user.bounty.card;
         if(card != null)
         {
            placeCardIntoContent(card,0.6);
            TweenUtils.entityTo(card,Spatial,1,{
               "x":exitX,
               "onComplete":Command.create(removeCard,card,user.bounty)
            });
         }
         user = turnBaseGroup.getPlayerById("enemy").get(CCGUser);
         card = user.attack.card;
         if(card != null)
         {
            placeCardIntoContent(card,0.6);
            TweenUtils.entityTo(card,Spatial,1,{
               "x":exitX,
               "onComplete":Command.create(removeCard,card,user.attack)
            });
         }
         card = user.bounty.card;
         if(card != null)
         {
            placeCardIntoContent(card,0.6);
            TweenUtils.entityTo(card,Spatial,1,{
               "x":exitX,
               "onComplete":Command.create(removeCard,card,user.bounty)
            });
         }
         if(currentUser != null)
         {
            SceneUtil.delay(this,1.5,Command.create(setUser,currentUser));
         }
      }
      
      private function removeCard(card:Entity, slot:CardSlot) : void
      {
         if(slot.card == null)
         {
            return;
         }
         var group:Group = card.group;
         group.removeEntity(card);
         removeGroup(group);
         slot.card = null;
      }
      
      override public function remove() : void
      {
         gameComplete.dispatch(_npcId,_reward,_won);
         super.remove();
      }
      
      public function hasDialog(dialogId:String, isPlayer:Boolean) : Boolean
      {
         dialogWindow = isPlayer ? _dialogPlayer : _dialogOpponent;
         var dialog:Dialog = dialogWindow.charEntity.get(Dialog);
         return dialog.getDialog(dialogId) != null;
      }
      
      public function playMessage(dialogId:String, isPlayer:Boolean = false, callback:Function = null) : void
      {
         dialogWindow = isPlayer ? _dialogPlayer : _dialogOpponent;
         dialogWindow.playMessage(dialogId,true,true);
         if(Boolean(callback))
         {
            dialogWindow.messageComplete.addOnce(callback);
         }
      }
      
      private function createDialogWindows() : void
      {
         var overlayContainer:MovieClip = new MovieClip();
         super.groupContainer.addChild(overlayContainer);
         super.shellApi.triggerEvent(_npcId,true);
         _dialogOpponent = createCharacterDialogWindow(overlayContainer,_npcId,false);
      }
      
      private function createCharacterDialogWindow(overlayContainer:MovieClip, charId:String = "", isPlayer:Boolean = true) : CharacterDialogWindow
      {
         var dialogWindow:CharacterDialogWindow = new CharacterDialogWindow(overlayContainer);
         dialogWindow.config(null,null,false,false,false,false);
         dialogWindow.configData(groupPrefix,"dialog_window.swf",true,true);
         dialogWindow.ready.addOnce(Command.create(characterDialogWindowReady,charId));
         dialogWindow.messageComplete.add(messageCompleteHandler);
         super.addChildGroup(dialogWindow);
         return dialogWindow;
      }
      
      protected function characterDialogWindowReady(dialogWindow:CharacterDialogWindow = null, charId:String = "") : void
      {
         dialogWindow.screen.x = super.shellApi.viewportWidth / 2 - dialogWindow.screen.width / 2;
         dialogWindow.screen.y = 0;
         super.shellApi.removeEvent(_npcId,null,false);
         dialogWindow.adjustChar(charId,dialogWindow.screen.content.charContainer,DIALOG_HEAD_POSITION);
         super.convertToBitmap(dialogWindow.screen.content.background);
         dialogWindow.textField = TextUtils.refreshText(dialogWindow.screen.content.tf);
         dialogWindow.textField.embedFonts = true;
         dialogWindow.textField.defaultTextFormat = FORMAT_DIALOG;
         var buffer:int = 10;
         var transitionIn:TransitionData = new TransitionData();
         transitionIn.duration = 0.2;
         if(charId == "player")
         {
            transitionIn.startPos = new Point(dialogWindow.screen.x,super.shellApi.viewportHeight);
            transitionIn.endPos = new Point(dialogWindow.screen.x,super.shellApi.viewportHeight - (dialogWindow.screen.height + buffer));
         }
         else
         {
            transitionIn.startPos = new Point(dialogWindow.screen.x,-dialogWindow.screen.height);
            transitionIn.endPos = new Point(dialogWindow.screen.x,buffer);
         }
         transitionIn.ease = Back.easeOut;
         var transitionOut:TransitionData = transitionIn.duplicateSwitch(Sine.easeIn);
         transitionOut.duration = 0.15;
         dialogWindow.transitionIn = transitionIn;
         dialogWindow.transitionOut = transitionOut;
         if(_cardsReady)
         {
            startGame();
         }
      }
      
      private function playSound(prefix:String, range:uint = 0) : void
      {
         var url:String = "effects/" + prefix;
         if(range > 0)
         {
            url += Math.ceil(Math.random() * range) + ".mp3";
         }
         AudioUtils.play(this,url);
      }
      
      override public function close(removeOnClose:Boolean = true, onClosedHandler:Function = null) : void
      {
         AudioUtils.getAudio(parent,"sceneSound").setVolume(shellApi.profileManager.active.musicVolume,"music");
         super.close(removeOnClose,onClosedHandler);
      }
   }
}

