package game.ui.inventory
{
   import ash.core.Entity;
   import com.greensock.easing.Back;
   import com.greensock.easing.Bounce;
   import com.greensock.easing.Sine;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.MotionBounds;
   import engine.components.OwningGroup;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.systems.MotionSystem;
   import engine.systems.RenderSystem;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.motion.Draggable;
   import game.components.ui.CardItem;
   import game.components.ui.GridControlScrollable;
   import game.components.ui.GridSlot;
   import game.components.ui.Ratio;
   import game.components.ui.ScrollBox;
   import game.components.ui.Slider;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.GridScrollableCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.display.BitmapWrapper;
   import game.data.ui.TransitionData;
   import game.data.ui.card.CardAction;
   import game.data.ui.card.CardSet;
   import game.managers.LanguageManager;
   import game.scene.template.ui.CardGroup;
   import game.systems.motion.DraggableSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.PositionSmoothingSystem;
   import game.systems.ui.ScrollBoxSystem;
   import game.systems.ui.SliderSystem;
   import game.ui.card.CardView;
   import game.ui.elements.BasicButton;
   import game.ui.elements.MultiStateToggleButton;
   import game.ui.elements.TabElement;
   import game.ui.elements.TabView;
   import game.ui.popup.Popup;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.ScreenEffects;
   import game.util.TextUtils;
   import game.util.Utils;
   import org.osflash.signals.Signal;
   import org.osflash.signals.natives.NativeSignal;
   
   public class Inventory extends Popup
   {
      
      public static const GROUP_ID:String = "inventory";
      
      public static const ISLAND:String = "island";
      
      public static const STORE:String = "store";
      
      public static const CUSTOM:String = "custom";
      
      public static const ISLAND_TAB:String = "Island";
      
      public static const STORE_TAB:String = "Store";
      
      public static const CUSTOM_TAB:String = "Prizes";
      
      public static const EMPTY_ISLAND_CARDS_MESSAGE:String = "Your inventory is empty.\nExplore the island and see what you can find!";
      
      public static const EMPTY_STORE_CARDS_MESSAGE:String = "You don\'t have any store items yet.\nVisit the store to get the\nlatest costumes and cool stuff.";
      
      public static const EMPTY_CUSTOM_CARDS_MESSAGE:String = "You don\'t have any sponsored items.\nVisit the sponsor quests to get\ncustom costumes and other prizes.";
      
      public static const OPEN_SATCHEL_AUDIO:String = "ui_open_bag.mp3";
      
      public static const THUMB_ID:String = "scrollerThumb";
      
      public static const SLIDER_ID:String = "sliderControl";
      
      public static const TABLEAU_ID:String = "cardTableau";
      
      public static const LAYOUT_FLOW_STYLE:uint = 0;
      
      public static const LAYOUT_GRID_STYLE:uint = 1;
      
      private static const TAB_HEIGHT:Number = 73;
      
      public static const INVENTORY_OPENED:String = "InventoryOpened";
      
      public static const INVENTORY_CLOSED:String = "InventoryClosed";
      
      public static const INVENTORY_REORGANIZED:String = "InventoryReorganized";
      
      protected var _currentType:String = "island";
      
      private var _currentSubType:String;
      
      private var _activePage:InventoryPage;
      
      private var _layout:uint;
      
      public const LAYOUT_GUTTER:Number = 10;
      
      public const MAX_ROWS:uint = 2;
      
      public const MIN_CARDS_VISIBLE:uint = 3;
      
      public const CARD_DISPLAY_SCALE:Number = 1.4;
      
      private const LOADING_CARD_PATH:String = "items/ui/background_loading.swf";
      
      private const LOADING_WHEEL_PATH:String = "ui/general/load_wheel.swf";
      
      private const CONSTRUCTION_CARD:String = "_under_construction";
      
      private const CREDITS_CARD:String = "_credits_card";
      
      public var itemClicked:Signal;
      
      public var makeCloseButton:Boolean = true;
      
      private var _cardGroup:CardGroup;
      
      private var _inventoryPages:Vector.<InventoryPage>;
      
      private var _gridCreator:GridScrollableCreator;
      
      private var _loadingCardWrapper:BitmapWrapper;
      
      private var _loadingWheelWrapper:BitmapWrapper;
      
      private var _portHole:Rectangle;
      
      private var _itemHolder:Sprite;
      
      private var _selectionCardView:CardView;
      
      private var _hiddenCardView:CardView;
      
      private var _darkenEffect:ScreenEffects;
      
      private var _darkenSignal:NativeSignal;
      
      private var _cardScale:Number;
      
      private var _gridControl:GridControlScrollable;
      
      private var _rows:uint;
      
      private var _layoutButton:MultiStateToggleButton;
      
      private var _messageText:TextField;
      
      private var _grid:Entity;
      
      private var _slider:Entity;
      
      private var _bar:Entity;
      
      private var _scroll:Entity;
      
      private var _ratio:Ratio;
      
      private var _tabView:TabView;
      
      public function Inventory(param1:DisplayObjectContainer = null)
      {
         super(param1);
         super.id = "inventory";
         itemClicked = new Signal(CardView);
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "ui/inventory/";
         super.screenAsset = "inventory.swf";
         var _loc3_:TransitionData = new TransitionData();
         _loc3_.duration = 0.9;
         _loc3_.startPos = new Point(0,-super.shellApi.viewportHeight);
         _loc3_.endPos = new Point(0,0);
         _loc3_.ease = Bounce.easeOut;
         var _loc2_:TransitionData = _loc3_.duplicateSwitch(Sine.easeIn);
         _loc2_.duration = 0.3;
         super.config(_loc3_,_loc2_,false,true,true,false);
         this.currentType = shellApi.profileManager.inventoryType;
         this.currentSubType = shellApi.profileManager.inventorySubType;
         super.shellApi.track("InventoryOpened",null,null,"uiEvent");
         super.init(param1);
         super.load();
      }
      
      override public function destroy() : void
      {
         var _loc3_:InventoryPage = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(_loadingCardWrapper)
         {
            _loadingCardWrapper.destroy();
         }
         if(_loadingWheelWrapper)
         {
            _loadingWheelWrapper.destroy();
         }
         itemClicked.removeAll();
         itemClicked = null;
         if(_darkenSignal)
         {
            _darkenSignal.removeAll();
            _darkenSignal = null;
         }
         if(_inventoryPages && _inventoryPages.length > 0)
         {
            _loc1_ = 0;
            while(_loc1_ < _inventoryPages.length)
            {
               _loc3_ = _inventoryPages[_loc1_];
               if(_loc3_.cards && _loc3_.cards.length > 0)
               {
                  _loc2_ = 0;
                  while(_loc2_ < _loc3_.cards.length)
                  {
                     _loc3_.cards[_loc2_].manualDestroy();
                     _loc2_++;
                  }
               }
               _loc1_++;
            }
         }
         super.destroy();
      }
      
      override public function loaded() : void
      {
         var _loc3_:int = 0;
         var _loc7_:CardView = null;
         var _loc13_:Entity = null;
         var _loc9_:Rectangle = null;
         var _loc4_:int = 0;
         super.autoOpen = false;
         super.preparePopup();
         super.addSystem(new FollowTargetSystem());
         super.addSystem(new RenderSystem());
         super.addSystem(new MotionSystem());
         super.addSystem(new PositionSmoothingSystem(),81);
         this.addSystem(new DraggableSystem());
         this.addSystem(new SliderSystem());
         this.addSystem(new ScrollBoxSystem());
         var _loc5_:LanguageManager = LanguageManager(shellApi.getManager(LanguageManager));
         var _loc12_:MovieClip = this.screen.content;
         _loc12_.bottom_bar.width = _loc12_.middle_canvas.width = _loc12_.border_R.x = shellApi.viewportWidth;
         _loc12_.top_bar.width = _loc12_.bottom_bar.width + 2;
         _loc12_.top_bar.y = 73;
         _loc12_.middle_canvas.y = _loc12_.border_L.y = _loc12_.border_R.y = _loc12_.top_bar.y + _loc12_.top_bar.height - 1;
         _loc12_.bottom_bar.y = shellApi.viewportHeight - _loc12_.bottom_bar.height;
         _loc12_.middle_canvas.height = _loc12_.border_L.height = _loc12_.border_R.height = _loc12_.bottom_bar.y - _loc12_.middle_canvas.y + 1;
         _loc12_.layoutBtn.x = shellApi.viewportWidth - (_loc12_.layoutBtn.width + _loc12_.goldCardsBtn.x);
         _loc12_.tfMessage.x = (shellApi.viewportWidth - _loc12_.tfMessage.width) * 0.5;
         _loc12_.tfMessage.y = _loc12_.middle_canvas.y + (_loc12_.middle_canvas.height - _loc12_.tfMessage.height) * 0.5;
         TextUtils.refreshText(_loc12_.goldCardsBtn.textField).text = _loc5_.get("shared.inventory.goldCards","Gold Cards");
         TextUtils.refreshText(_loc12_.costumesBtn.textField).text = _loc5_.get("shared.inventory.costumes","Costumes");
         var _loc11_:int = int(_loc12_.border_L.width);
         _portHole = new Rectangle(0,_loc12_.middle_canvas.y + 10 * 2,shellApi.viewportWidth,_loc12_.middle_canvas.height - 10 * 3);
         _cardGroup = super.addChildGroup(new shellApi.itemManager.cardGroupClass()) as CardGroup;
         _cardGroup.cardActivated.add(onCardAction);
         createPages();
         var _loc10_:TextFormat = new TextFormat("GhostKid AOE");
         var _loc8_:TextField = TextUtils.convertText(_loc12_.islandTitle.tf,_loc10_,shellApi.islandName);
         TextUtils.addShadow(_loc8_);
         _messageText = TextUtils.convertText(_loc12_.tfMessage,new TextFormat("CreativeBlock BB",32));
         _loc12_.goldCardsBtn.stop();
         _loc12_.costumesBtn.stop();
         _loc12_.goldCardsBtn.visible = _loc12_.costumesBtn.visible = false;
         if(makeCloseButton)
         {
            super.loadCloseButton("topRight",50,40);
         }
         _loc12_.layoutBtn.stop();
         _layoutButton = ButtonCreator.createMultiStateToggleButton(_loc12_.layoutBtn,switchLayout,null,this);
         BasicButton.addPressAction(_layoutButton,super.playClick);
         _layoutButton.selected = true;
         _itemHolder = new Sprite();
         _itemHolder.name = "cards_container";
         _loc12_.addChild(_itemHolder);
         DisplayUtils.moveToTop(_loc12_.border_L);
         DisplayUtils.moveToTop(_loc12_.border_R);
         _gridCreator = new GridScrollableCreator();
         _grid = _gridCreator.create(_portHole.clone(),CardGroup.CARD_BOUNDS,3,1,this,10,true,onGridShift,_loc11_,"cardTableau");
         _gridControl = _grid.get(GridControlScrollable);
         _ratio = _grid.get(Ratio);
         _grid.add(new ScrollBox(this.screen.content,_portHole,100,50));
         var _loc1_:uint = GeomUtils.getLayoutCapacity(_portHole,GeomUtils.getLayoutCellRect(_portHole,CardGroup.CARD_BOUNDS,0,2,10),0,2,10);
         _loc1_ += 2 * 3;
         var _loc6_:Array = ["click"];
         _loc3_ = 0;
         while(_loc3_ < _loc1_)
         {
            _loc7_ = _cardGroup.createCardView(this);
            _loc13_ = _loc7_.createCardEntity(null,_itemHolder);
            InteractionCreator.addToEntity(_loc13_,_loc6_);
            _loc9_ = CardGroup.CARD_BOUNDS.clone();
            _gridCreator.addSlotEntity(_grid,_loc13_,_loc9_,onCardActivated,onCardDeactivated);
            _loc13_.add(new OwningGroup(_loc7_));
            _loc13_.add(new Id("inventory_card_" + _loc3_));
            _loc3_++;
         }
         setupSlider();
         lockSlide(true);
         _tabView = super.addChildGroup(new TabView(super.screen.content)) as TabView;
         var _loc2_:Vector.<TabElement> = new Vector.<TabElement>();
         _loc4_ = 0;
         while(_loc4_ < _inventoryPages.length)
         {
            _loc2_.push(new InventoryTab(_inventoryPages[_loc4_].id,_inventoryPages[_loc4_].tabTitle) as TabElement);
            _loc4_++;
         }
         _tabView.ready.addOnce(onTabsLoaded);
         _tabView.tabSelected.add(changePage);
         _tabView.create(super.groupPrefix + "tab.swf",_loc2_);
      }
      
      protected function createPages() : void
      {
         var _loc1_:LanguageManager = LanguageManager(shellApi.getManager(LanguageManager));
         createInventoryPage("island",0,_loc1_.get("shared.inventory.noIslandCards","Your inventory is empty.\nExplore the island and see what you can find!"),"Island");
         createInventoryPage("custom",2,_loc1_.get("shared.inventory.noCustomCards","You don\'t have any sponsored items.\nVisit the sponsor quests to get\ncustom costumes and other prizes."),"Prizes");
         createInventoryPage("store",1,_loc1_.get("shared.inventory.noStoreCards","You don\'t have any store items yet.\nVisit the store to get the\nlatest costumes and cool stuff."),"Store");
      }
      
      private function onTabsLoaded(param1:TabView) : void
      {
         _tabView.getTabById(_currentType,true);
         shellApi.loadFiles([shellApi.assetPrefix + "items/ui/background_loading.swf",shellApi.assetPrefix + "ui/general/load_wheel.swf"],openPopup);
      }
      
      private function openPopup() : void
      {
         var _loc1_:Rectangle = GeomUtils.getLayoutCellRect(_portHole,CardGroup.CARD_BOUNDS,3,1,10);
         _cardScale = _loc1_.width / CardGroup.CARD_BOUNDS.width;
         var _loc2_:MovieClip = shellApi.getFile(shellApi.assetPrefix + "ui/general/load_wheel.swf") as MovieClip;
         _loadingWheelWrapper = DisplayUtils.convertToBitmapSprite(_loc2_,_loc2_.getBounds(_loc2_),_cardScale,false);
         var _loc3_:MovieClip = shellApi.getFile(shellApi.assetPrefix + "items/ui/background_loading.swf") as MovieClip;
         _loadingCardWrapper = DisplayUtils.convertToBitmapSprite(_loc3_,CardGroup.CARD_BOUNDS,_cardScale);
         _darkenEffect = new ScreenEffects(super.groupContainer,shellApi.viewportWidth,shellApi.viewportHeight,0.5);
         _darkenEffect.hide();
         _selectionCardView = _cardGroup.createCardView(this);
         var _loc4_:Entity = _selectionCardView.createCardEntity(null,super.groupContainer);
         _selectionCardView.cardEntity.add(new Tween());
         this._isOpen = false;
         super.open(onInventoryOpen);
         this.groupReady();
         changePage(_currentType);
      }
      
      private function onInventoryOpen() : void
      {
         this._isOpen = true;
         lockSlide(!_gridControl.canScroll);
      }
      
      private function onCardAction(param1:Vector.<CardAction> = null, param2:Boolean = false) : void
      {
         if(param2)
         {
            closeSelectionCard();
         }
         else
         {
            handleCloseClicked();
         }
      }
      
      override protected function handleCloseClicked(... rest) : void
      {
         closeSelectionCard();
         lockSlide(true);
         super.shellApi.profileManager.inventoryType = this.currentType;
         super.shellApi.profileManager.inventorySubType = this.currentSubType;
         shellApi.track("InventoryClosed",null,null,"uiEvent");
         super.handleCloseClicked(rest);
      }
      
      private function switchLayout(param1:MouseEvent = null) : void
      {
         hideSelectionCard();
         shellApi.track("InventoryReorganized",null,null,"uiEvent");
         layoutStyle = layoutStyle == 0 ? 1 : 0;
         var _loc3_:int = int(_rows == 1 ? 3 : 0);
         var _loc2_:Rectangle = GeomUtils.getLayoutCellRect(_gridControl.frameRect,CardGroup.CARD_BOUNDS,_loc3_,_rows,10);
         _gridControl.reconfigSlots(_rows,NaN,_loc2_);
         _ratio.decimal = activePage.savedGridPercent;
         lockSlide(!_gridControl.canScroll);
      }
      
      private function getPageById(param1:String) : InventoryPage
      {
         var _loc3_:InventoryPage = null;
         var _loc2_:int = 0;
         if(_inventoryPages)
         {
            _loc2_ = 0;
            while(_loc2_ < _inventoryPages.length)
            {
               _loc3_ = _inventoryPages[_loc2_];
               if(_loc3_.id == param1)
               {
                  return _loc3_;
               }
               _loc2_++;
            }
         }
         return null;
      }
      
      protected function createInventoryPage(param1:String, param2:uint, param3:String, param4:String) : InventoryPage
      {
         var _loc5_:InventoryPage = new InventoryPage();
         _loc5_.id = param1;
         _loc5_.tabIndex = param2;
         _loc5_.emptyMessage = param3;
         _loc5_.tabTitle = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.inventory." + param1,param4);
         if(!_inventoryPages)
         {
            _inventoryPages = new Vector.<InventoryPage>();
         }
         _inventoryPages.push(_loc5_);
         return _loc5_;
      }
      
      public function changePage(param1:String) : void
      {
         if(!activePage)
         {
            activePage = getPageById(param1);
         }
         else
         {
            if(activePage.id == param1)
            {
               trace("Inventory :: displayPage : Won\'t redisplay the same card set");
               return;
            }
            if(_gridControl.canScroll)
            {
               activePage.savedGridPercent = _ratio.decimal;
            }
            activePage = getPageById(param1);
         }
         screen.content.islandTitle.visible = param1 == "island";
         if(activePage.cardSets.length == 0)
         {
            loadCardSet(activePage.id);
         }
         prepareCardSet();
         layoutStyle = activePage.numCards() > 3 ? 1 : 0;
         var _loc3_:int = int(_rows == 1 ? 3 : 0);
         var _loc2_:Rectangle = GeomUtils.getLayoutCellRect(_gridControl.frameRect,CardGroup.CARD_BOUNDS,_loc3_,_rows,10);
         _gridControl.createSlots(activePage.numCards(),_rows,0,_loc2_);
         _ratio.decimal = activePage.savedGridPercent;
         if(super.isOpened)
         {
            lockSlide(!_gridControl.canScroll);
         }
      }
      
      private function loadCardSet(param1:String) : void
      {
         var _loc2_:CardSet = null;
         var _loc3_:CardSet = null;
         trace("Inventory :: loadCardSet :: type = " + param1);
         if(param1 == "island")
         {
            _loc3_ = super.shellApi.getCardSet("custom",true);
            if(_loc3_.cardIds.length > 0)
            {
               _loc2_ = _loc3_.duplicate();
               _loc2_.cardIds.reverse();
               getPageById(param1).cardSets.push(_loc2_);
            }
            if(super.shellApi.island != "custom")
            {
               getPageById(param1).cardSets.push(super.shellApi.getCardSet(super.shellApi.island).duplicate());
            }
         }
         else
         {
            _loc2_ = super.shellApi.getCardSet(param1,true).duplicate();
            _loc2_.cardIds.reverse();
            if(param1 == "store" && !AppConfig.mobile)
            {
               if(_loc2_.cardIds.length > 0)
               {
                  if(_loc2_.cardIds[0] != "_under_construction")
                  {
                     _loc2_.cardIds.unshift("_credits_card");
                     if(!shellApi.profileManager.active.isGuest)
                     {
                        _loc2_.cardIds.unshift("_under_construction");
                     }
                  }
               }
               else
               {
                  _loc2_.cardIds.push("_under_construction");
                  if(!shellApi.profileManager.active.isGuest)
                  {
                     _loc2_.cardIds.push("_credits_card");
                  }
               }
            }
            getPageById(param1).cardSets.push(_loc2_);
         }
      }
      
      private function prepareCardSet() : void
      {
         var _loc6_:CardItem = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:CardSet = null;
         var _loc7_:Boolean = 0 == activePage.numCards();
         _messageText.htmlText = _loc7_ ? activePage.emptyMessage : "";
         _layoutButton.activated = !_loc7_;
         if(!activePage.cards)
         {
            activePage.cards = new Vector.<CardItem>();
            _loc1_ = 0;
            _loc4_ = 0;
            while(_loc4_ < activePage.cardSets.length)
            {
               _loc2_ = activePage.cardSets[_loc4_];
               _loc3_ = _loc2_.id == "store" || _loc2_.id == "custom" ? "item" : "";
               _loc5_ = 0;
               while(_loc5_ < _loc2_.cardIds.length)
               {
                  _loc6_ = new CardItem();
                  _loc6_.itemId = _loc3_ + _loc2_.cardIds[_loc5_];
                  _loc6_.listIndex = _loc1_++;
                  if(_loc2_.id == "custom")
                  {
                     _loc6_.pathPrefix = "items/limited/" + _loc6_.itemId;
                  }
                  else
                  {
                     _loc6_.pathPrefix = "items/" + _loc2_.id + "/" + _loc6_.itemId;
                  }
                  activePage.cards.push(_loc6_);
                  _loc5_++;
               }
               _loc4_++;
            }
         }
      }
      
      private function onCardDeactivated(param1:Entity) : void
      {
         (param1.group as CardView).deactivate();
      }
      
      private function onCardActivated(param1:Entity) : void
      {
         var _loc2_:CardView = param1.group as CardView;
         var _loc3_:CardItem = activePage.cards[GridSlot(param1.get(GridSlot)).index];
         _loc2_.activate();
         _loc2_.addCardItem(_loc3_);
         if(!_loc3_.displayLoaded)
         {
            if(!_loc3_.isLoading)
            {
               _loc2_.showLoading(_loadingCardWrapper);
               _cardGroup.loadCardItem(_loc3_,true,Command.create(cardItemLoaded,_loc2_));
            }
         }
         else
         {
            cardItemLoaded(_loc3_,_loc2_);
         }
      }
      
      private function cardItemLoaded(param1:CardItem, param2:CardView) : void
      {
         if(param1.cardData != null)
         {
            if(param2.cardEntity.get(CardItem) == param1)
            {
               param2.loadCardContent(null,_loadingWheelWrapper);
               if(!param1.bitmapWrapper)
               {
                  param2.bitmapCardBack(CardGroup.CARD_BOUNDS,_cardScale);
               }
               param2.displayCardItem();
               param2.hide(false);
               enableInteraction(param2);
               param1.cardReady.dispatch();
            }
            else
            {
               trace("Error :: Inventory : cardItemLoaded : loading race condition.");
            }
         }
         else
         {
            trace("Error :: Inventory : cardItemLoaded : loading failed.");
         }
      }
      
      private function enableInteraction(param1:CardView) : void
      {
         var _loc2_:Interaction = param1.cardEntity.get(Interaction);
         _loc2_.click.add(Command.create(cardClicked,param1));
      }
      
      private function cardClicked(param1:Entity, param2:CardView) : void
      {
         var _loc5_:String = null;
         var _loc3_:Entity = null;
         var _loc6_:Spatial = null;
         var _loc4_:Tween = null;
         if(super.isOpened)
         {
            if(CardItem(param1.get(CardItem)).displayLoaded)
            {
               if(CardItem(param1.get(CardItem)).cardData.campaignId)
               {
                  shellApi.adManager.track(CardItem(param1.get(CardItem)).cardData.campaignId,"CardEnlarged",CardItem(param1.get(CardItem)).cardData.name);
                  if(CardItem(param1.get(CardItem)).cardData.campaignData != null && CardItem(param1.get(CardItem)).cardData.campaignData.impressionUrls != null)
                  {
                     _loc5_ = CardItem(param1.get(CardItem)).cardData.campaignData.impressionUrls.byIndex(0);
                     if(_loc5_ != null)
                     {
                        shellApi.adManager.sendTrackingPixels(_loc5_);
                     }
                  }
               }
               _hiddenCardView = param2;
               _hiddenCardView.startCardContent();
               _darkenEffect.fadeToBlack(0.2);
               if(!_darkenSignal)
               {
                  _darkenSignal = InteractionCreator.create(_darkenEffect.box,"click");
               }
               _darkenSignal.add(onDarkenClicked);
               _loc3_ = _selectionCardView.cardEntity;
               _loc6_ = _loc3_.get(Spatial);
               EntityUtils.positionByEntity(_loc3_,_hiddenCardView.cardEntity,true);
               _loc6_.x += _itemHolder.x;
               _loc6_.y += _itemHolder.y;
               _selectionCardView.transferDisplay(_hiddenCardView);
               Display(_selectionCardView.cardEntity.get(Display)).visible = true;
               Display(_hiddenCardView.cardEntity.get(Display)).visible = false;
               _loc4_ = _loc3_.get(Tween);
               _loc4_.to(_loc6_,0.3,{
                  "scaleX":1.4,
                  "scaleY":1.4,
                  "x":shellApi.viewportWidth / 2,
                  "y":shellApi.viewportHeight / 2,
                  "ease":Back.easeOut,
                  "onComplete":onSelectionOpened
               });
               lockSlide(true);
               itemClicked.dispatch(_hiddenCardView);
            }
         }
      }
      
      private function onSelectionOpened() : void
      {
         lockSlide(!_gridControl.canScroll);
      }
      
      private function onDarkenClicked(param1:Event) : void
      {
         closeSelectionCard();
      }
      
      private function closeSelectionCard() : void
      {
         var _loc1_:Display = null;
         if(_selectionCardView.cardEntity)
         {
            _loc1_ = _selectionCardView.cardEntity.get(Display);
            if(_loc1_.visible)
            {
               _loc1_.visible = false;
               unhideSelected();
               _darkenEffect.fadeFromBlack(0.25);
            }
         }
      }
      
      private function hideSelectionCard() : void
      {
         _selectionCardView.hide();
         _darkenEffect.hide();
         if(_darkenSignal)
         {
            _darkenSignal.removeAll();
         }
      }
      
      private function unhideSelected() : void
      {
         if(_hiddenCardView)
         {
            _hiddenCardView.refreshDisplay();
            _hiddenCardView.hide(false);
            _hiddenCardView.stopCardContent();
            _hiddenCardView = null;
         }
      }
      
      private function setupSlider() : void
      {
         var _loc1_:MovieClip = this.screen.content.sliderContainer;
         _loc1_.x = this.shellApi.viewportWidth / 2;
         _loc1_.y = this.shellApi.viewportHeight - 18;
         this._slider = EntityUtils.createSpatialEntity(this,_loc1_.slider);
         InteractionCreator.addToEntity(this._slider,["down","up","releaseOutside"]);
         var _loc2_:Draggable = new Draggable("x");
         this._slider.add(_loc2_);
         this._slider.add(new Slider());
         this._slider.add(new MotionBounds(new Rectangle(-136,-5,272,10)));
         this._slider.add(this._ratio);
         ToolTipCreator.addToEntity(this._slider);
         _loc2_.drop.add(onSliderRelease);
         this._bar = EntityUtils.createSpatialEntity(this,_loc1_.bar);
         var _loc3_:Interaction = InteractionCreator.addToEntity(this._bar,["click"]);
         _loc3_.click.add(this.onBarClicked);
         ToolTipCreator.addToEntity(this._bar);
      }
      
      private function onBarClicked(param1:Entity) : void
      {
         var _loc2_:DisplayObject = this._bar.get(Display).displayObject;
         var _loc3_:Rectangle = this._slider.get(MotionBounds).box;
         this._ratio.decimal = Utils.toDecimal(_loc2_.mouseX,_loc3_.left,_loc3_.right);
      }
      
      private function onSliderRelease(param1:Entity = null) : void
      {
         if(_gridControl.canScroll)
         {
            activePage.savedGridPercent = _ratio.decimal;
         }
      }
      
      private function lockSlide(param1:Boolean = true) : void
      {
         _gridControl.lock = param1;
         Draggable(_slider.get(Draggable)).disable = param1;
         ScrollBox(_grid.get(ScrollBox)).disable = param1;
         var _loc2_:Boolean = !_gridControl.canScroll;
         MovieClip(super.screen.content.border_R).visible = MovieClip(super.screen.content.border_L).visible = !_loc2_;
         MovieClip(super.screen.content.sliderContainer).visible = !_loc2_;
      }
      
      private function onGridShift() : void
      {
         closeSelectionCard();
      }
      
      public function get currentType() : String
      {
         return _currentType;
      }
      
      public function set currentType(param1:String) : void
      {
         if(param1 == "island" || param1 == "store" || param1 == "custom")
         {
            _currentType = param1;
         }
         else
         {
            _currentType = "island";
         }
      }
      
      public function get currentSubType() : String
      {
         return _currentSubType;
      }
      
      public function set currentSubType(param1:String) : void
      {
         _currentSubType = param1;
      }
      
      public function get activePage() : InventoryPage
      {
         return _activePage;
      }
      
      public function set activePage(param1:InventoryPage) : void
      {
         _activePage = param1;
         _currentType = param1.id;
      }
      
      private function get layoutStyle() : uint
      {
         return _layout;
      }
      
      private function set layoutStyle(param1:uint) : void
      {
         _layout = param1;
         if(_layout == 0)
         {
            _rows = 1;
         }
         else if(_layout == 1)
         {
            _rows = 2;
         }
      }
   }
}

