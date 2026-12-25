package game.scenes.hub.bundleShop
{
   import ash.core.Entity;
   import com.greensock.easing.Back;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.OwningGroup;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import game.components.ui.Button;
   import game.components.ui.CardItem;
   import game.components.ui.GridControlScrollable;
   import game.components.ui.GridSlot;
   import game.components.ui.Ratio;
   import game.components.ui.ScrollBox;
   import game.components.ui.ToolTipActive;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.GridScrollableCreator;
   import game.data.bundles.BundleData;
   import game.data.display.BitmapWrapper;
   import game.data.dlc.DLCContentData;
   import game.data.ui.TransitionData;
   import game.data.ui.card.CardSet;
   import game.managers.BundleManager;
   import game.scene.template.ContentRetrievalGroup;
   import game.scene.template.ItemGroup;
   import game.scene.template.ui.CardGroup;
   import game.scene.template.ui.CardGroupPop;
   import game.scenes.hub.bundleShop.components.Bundle;
   import game.systems.ui.ScrollBoxSystem;
   import game.ui.card.CardView;
   import game.ui.popup.Popup;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.PlatformUtils;
   import game.util.ScreenEffects;
   import game.util.SkinUtils;
   import game.util.TextUtils;
   import game.util.TweenUtils;
   import org.osflash.signals.Signal;
   import org.osflash.signals.natives.NativeSignal;
   
   public class BundleShowcase extends Popup
   {
      
      public static const GROUP_ID:String = "bundleStoreGroup";
      
      public const CARD_GUTTER:Number = 10;
      
      public const BUNDLE_GUTTER:Number = 5;
      
      public const MIN_CARDS_VISIBLE:uint = 4;
      
      public const CARD_DISPLAY_SCALE:Number = 1;
      
      public const MAX_CARDVIEWS:int = 6;
      
      public const MAX_BUNDLEVIEWS:int = 6;
      
      public const BUNDLE_BOUNDS:Rectangle = new Rectangle(-60,-40,120,80);
      
      private const SCROLL_RATE:int = 10;
      
      private const LOADING_CARD_PATH:String = "items/ui/background_loading.swf";
      
      private const LOADING_WHEEL_PATH:String = "ui/general/load_wheel.swf";
      
      private const BUTTON_BUY:String = "buy";
      
      private const BUTTON_RETRIEVE:String = "retrieve";
      
      public var onBundlePurchased:Signal;
      
      private var _activeBundleLocked:Boolean = false;
      
      private var _activeBundle:BundleData;
      
      private const CONTENT_TYPE:String = "Bundle";
      
      private var _activeBundleEntity:Entity;
      
      private var _bundleName:TextField;
      
      private var _bundleStatus:TextField;
      
      private var _cardGrid:Entity;
      
      private var _cardGridControl:GridControlScrollable;
      
      private var _loadingCardWrapper:BitmapWrapper;
      
      private var _loadingWheelWrapper:BitmapWrapper;
      
      private var _selectionCardView:CardView;
      
      private var _cardScale:Number;
      
      private var _cardRatio:Ratio;
      
      private var _hiddenCardView:CardView;
      
      private var _darkenEffect:ScreenEffects;
      
      private var _darkenSignal:NativeSignal;
      
      private var _buttonCreator:ButtonCreator;
      
      private var _buyPanel:Entity;
      
      private var _buyPanelHidden:Boolean;
      
      private var _buyPanelInX:int;
      
      private var _buyPanelOutX:int;
      
      private var _buyButton:Entity;
      
      private var _cardGroup:CardGroupPop;
      
      private var _gridCreator:GridScrollableCreator;
      
      private var _view:CardView;
      
      private var _bundleManager:BundleManager;
      
      private var _contentRetrievalGroup:ContentRetrievalGroup;
      
      private var allBundlesPurchased:Boolean = false;
      
      private var _bundlesTotal:int = 0;
      
      public function BundleShowcase(container:DisplayObjectContainer = null, content:MovieClip = null)
      {
         super(container);
         super.screen = content;
         super.id = "bundleStoreGroup";
         onBundlePurchased = new Signal(BundleData);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.config(null,null,false,false,true,false);
         if(super.screen == null)
         {
            super.screenAsset = "bundle_showcase.swf";
            super.groupPrefix = "scenes/hub/bundleShop/";
            super.init(container);
            super.load();
         }
         else
         {
            super.init(container);
            this.loaded();
         }
      }
      
      override public function destroy() : void
      {
         if(_bundleManager)
         {
            _bundleManager.clearBundleData();
            _bundleManager = null;
         }
         if(_loadingCardWrapper)
         {
            _loadingCardWrapper.destroy();
         }
         if(_loadingWheelWrapper)
         {
            _loadingWheelWrapper.destroy();
         }
         if(_darkenSignal)
         {
            _darkenSignal.removeAll();
            _darkenSignal = null;
         }
         super.destroy();
      }
      
      override public function loaded() : void
      {
         super.preparePopup();
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.5;
         super.transitionIn.startPos = new Point(0,-DisplayObject(super.screen).height);
         super.transitionIn.endPos = new Point(0,0);
         super.transitionIn.ease = Back.easeOut;
         DisplayObjectContainer(super.groupContainer).mouseEnabled = false;
         var clip:MovieClip = this.screen["bundle_panel"];
         super.createBitmap(clip,super.shellApi.camera.scale);
         clip = this.screen["buy_panel"];
         super.convertContainer(clip,super.shellApi.camera.scale);
         if(_bundleManager == null)
         {
            _bundleManager = super.shellApi.getManager(BundleManager) as BundleManager;
         }
         if(PlatformUtils.isMobileOS)
         {
            _bundleManager.clearBundleData();
            _bundleManager.setup(this.setup,true,true);
         }
         else
         {
            if(!_bundleManager)
            {
               _bundleManager = new BundleManager();
               this.shellApi.addManager(_bundleManager);
            }
            _bundleManager.clearBundleData();
            _bundleManager.setup(Command.create(_bundleManager.loadActiveBundleDatas,this.setup));
         }
         _contentRetrievalGroup = new ContentRetrievalGroup();
         _contentRetrievalGroup.setupGroup(this.parent,true,Scene(this.parent).overlayContainer);
      }
      
      private function setup() : void
      {
         var i:int = 0;
         var bundleEntity:Entity = null;
         var cardView:CardView = null;
         var cardEntity:Entity = null;
         this._cardGroup = CardGroupPop(this.getGroupById("cardGroup"));
         if(!this._cardGroup)
         {
            this._cardGroup = this.addChildGroup(new shellApi.itemManager.cardGroupClass()) as CardGroupPop;
         }
         _gridCreator = new GridScrollableCreator();
         this.setupBuyButton();
         this.setupBundles();
         var clip:MovieClip = super.screen["bundleFrame_ref"];
         var bundleFrameRect:Rectangle = clip.getBounds(clip.parent);
         bundleFrameRect.x = bundleFrameRect.y = 0;
         clip.parent.removeChild(clip);
         var bundleGrid:Entity = _gridCreator.create(bundleFrameRect.clone(),BUNDLE_BOUNDS,1,0,this,5,false,null,5,"bundle_grid");
         var bundleGridControl:GridControlScrollable = bundleGrid.get(GridControlScrollable);
         var ratio:Ratio = bundleGrid.get(Ratio);
         bundleGridControl.createSlots(_bundleManager.totalActiveBundles,0,1);
         var bundleContainer:MovieClip = super.screen["bundleContainer"];
         bundleContainer.mouseChildren = bundleContainer.mouseEnabled = true;
         var box:ScrollBox = new ScrollBox(bundleContainer,bundleFrameRect.clone(),100,10,false,50);
         bundleGrid.add(box);
         var maxBundles:int = Math.min(_bundleManager.totalActiveBundles,6);
         for(i = 0; i < 6; )
         {
            bundleEntity = EntityUtils.createMovingEntity(this,null,bundleContainer);
            bundleEntity.add(new Bundle());
            _gridCreator.addSlotEntity(bundleGrid,bundleEntity,BUNDLE_BOUNDS,onBundleActivated,onBundleDeactivated);
            bundleEntity.add(new Id("bundle_" + i));
            bundleEntity.sleeping = true;
            i++;
         }
         this._bundleName = TextUtils.refreshText(super.screen["bundleName"]);
         this._bundleName.autoSize = "center";
         this._bundleStatus = TextUtils.refreshText(super.screen["bundleStatus"]);
         this._bundleStatus.autoSize = "center";
         var cardContainer:MovieClip = super.screen["cardContainer"];
         cardContainer.mouseChildren = cardContainer.mouseEnabled = true;
         clip = super.screen["cardFrame_ref"];
         var cardFrameRect:Rectangle = clip.getBounds(clip.parent);
         cardContainer.x = clip.x;
         cardContainer.y = clip.y;
         cardFrameRect.x = cardFrameRect.y = 0;
         clip.parent.removeChild(clip);
         _cardGrid = _gridCreator.create(cardFrameRect,CardGroup.CARD_BOUNDS,4,1,this,10,true,onCardGridShift,10,"card_grid");
         _cardGridControl = _cardGrid.get(GridControlScrollable);
         _cardRatio = _cardGrid.get(Ratio);
         _cardScale = 1;
         _cardGrid.add(new ScrollBox(cardContainer,_cardGridControl.frameRect,100,50,true));
         var interactions:Array = ["click"];
         for(i = 0; i < 6; )
         {
            cardView = _cardGroup.createCardView(this);
            cardEntity = cardView.createCardEntity(null,cardContainer);
            InteractionCreator.addToEntity(cardEntity,interactions);
            _gridCreator.addSlotEntity(_cardGrid,cardEntity,CardGroup.CARD_BOUNDS,onCardActivated,onCardDeactivated);
            cardEntity.add(new OwningGroup(cardView));
            cardEntity.add(new Id("bundle_card_" + i));
            i++;
         }
         this.addSystem(new ScrollBoxSystem());
         shellApi.loadFiles([shellApi.assetPrefix + "items/ui/background_loading.swf",shellApi.assetPrefix + "ui/general/load_wheel.swf"],onCardDefaultsLoaded);
      }
      
      private function setupBundles() : void
      {
         var cardSet:CardSet = null;
         var bundleData:BundleData = null;
         var i:int = 0;
         var j:int = 0;
         var k:int = 0;
         var gender:String = this.shellApi.profileManager.active.gender;
         if(!DataUtils.validString(gender))
         {
            gender = SkinUtils.getLookAspect(shellApi.player,"gender").value;
         }
         for(i = 0; i < _bundleManager.bundleDatas.length; )
         {
            bundleData = _bundleManager.bundleDatas[i];
            if(bundleData.cardSetActive == null)
            {
               bundleData.cardSetActive = new CardSet("active");
            }
            for(j = 0; j < bundleData.cardSets.length; )
            {
               cardSet = bundleData.cardSets[j];
               if(cardSet.id == "shared" || cardSet.id == gender)
               {
                  for(k = 0; k < cardSet.cardIds.length; )
                  {
                     bundleData.cardSetActive.add(cardSet.cardIds[k]);
                     k++;
                  }
               }
               j++;
            }
            i++;
         }
      }
      
      private function setupBuyButton() : void
      {
         var clip:MovieClip = super.screen["buy_panel"];
         _buyPanelInX = clip.x;
         _buyPanelOutX = clip.x + clip.width;
         _buyPanel = EntityUtils.createMovingEntity(this,clip);
         _buyPanel.add(new Tween());
         _buyPanelHidden = false;
         clip = clip["buy_btn"];
         this._buyButton = ButtonCreator.createButtonEntity(clip,this,this.getBundle);
         (_buyPanel.get(Spatial) as Spatial).x = _buyPanelOutX;
         _buyPanelHidden = true;
      }
      
      private function onCardDefaultsLoaded() : void
      {
         var loadWheel:MovieClip = shellApi.getFile(shellApi.assetPrefix + "ui/general/load_wheel.swf") as MovieClip;
         _loadingWheelWrapper = DisplayUtils.convertToBitmapSprite(loadWheel,loadWheel.getBounds(loadWheel),_cardScale,false);
         var loadingCard:MovieClip = shellApi.getFile(shellApi.assetPrefix + "items/ui/background_loading.swf") as MovieClip;
         _loadingCardWrapper = DisplayUtils.convertToBitmapSprite(loadingCard,CardGroup.CARD_BOUNDS,_cardScale);
         _darkenEffect = new ScreenEffects(Scene(this.parent).overlayContainer,shellApi.viewportWidth,shellApi.viewportHeight,0.5,0);
         _darkenEffect.hide();
         _selectionCardView = _cardGroup.createCardView(this);
         var cardEntity:Entity = _selectionCardView.createCardEntity(null,Scene(this.parent).overlayContainer);
         _selectionCardView.cardEntity.add(new Tween());
         changeBundle(_bundleManager.bundleDatas[0]);
         super.open();
         super.groupReady();
      }
      
      private function getBundle(entity:Entity = null) : void
      {
         var dlcData:DLCContentData = null;
         if(activeBundle && !_activeBundleLocked)
         {
            if(checkPurchased(activeBundle.id) || activeBundle.free)
            {
               if(checkOwned(activeBundle.id))
               {
                  return;
               }
            }
            if(AppConfig.iapOn && shellApi.dlcManager != null)
            {
               dlcData = shellApi.dlcManager.getDLCContentData(activeBundle.id);
               if(dlcData)
               {
                  unlockActiveBundle(false);
                  _contentRetrievalGroup.processComplete.addOnce(retrievalResponse);
                  _contentRetrievalGroup.purchaseContent(activeBundle.id,"Bundle",false);
               }
               else
               {
                  trace(this," : WARNING :: getBundle :: content could not be found for: " + activeBundle.id);
               }
            }
            if(AppConfig.debug)
            {
               if(!AppConfig.production)
               {
                  getBundleCards();
               }
            }
         }
      }
      
      private function retrievalResponse(success:Boolean = false, content:String = "") : void
      {
         if(success)
         {
            getBundleCards();
         }
         else
         {
            unlockActiveBundle(true);
         }
      }
      
      private function getBundleCards() : void
      {
         var index:int = 0;
         var cardItem:CardItem = null;
         if(_contentRetrievalGroup)
         {
            _contentRetrievalGroup.closePopup();
         }
         var itemGroup:ItemGroup = super.parent.getGroupById("itemGroup") as ItemGroup;
         if(itemGroup == null)
         {
            itemGroup = new ItemGroup();
            itemGroup.setupScene(Scene(super.parent));
         }
         var cardShown:Boolean = false;
         if(activeBundle.cards.length > 0)
         {
            index = activeBundle.cards.length - 1;
            index;
            while(index >= 0)
            {
               cardItem = activeBundle.cards[index];
               if(super.shellApi.getItem(cardItem.itemIdNoPrefix,"store"))
               {
                  cardShown = true;
                  if(index > 0)
                  {
                     itemGroup.showItem(cardItem.itemId,"store");
                  }
                  else
                  {
                     itemGroup.showItem(cardItem.itemId,"store",unlockActiveBundle);
                  }
               }
               index--;
            }
         }
         else
         {
            trace(this," :: Error : getBundleCards : bundle should always have list of cards, activebundle did not: " + activeBundle.id);
         }
         if(!cardShown)
         {
            unlockActiveBundle();
         }
         setOwned(activeBundle);
         this.shellApi.saveGame();
         this.setBundleStatus();
         onBundlePurchased.dispatch(activeBundle);
      }
      
      private function unlockActiveBundle(unlock:Boolean = true) : void
      {
         _activeBundleLocked = !unlock;
      }
      
      private function changeBundle(bundleData:BundleData) : void
      {
         if(_activeBundleLocked)
         {
            return;
         }
         if(activeBundle == null)
         {
            activeBundle = bundleData;
         }
         else
         {
            if(activeBundle.id == bundleData.id)
            {
               trace("BundleStore :: changeBundle : Won\'t redisplay the same bundle set");
               return;
            }
            activeBundle = bundleData;
         }
         this._bundleName.text = activeBundle.title;
         this.setBundleStatus();
         prepareCardSet();
         var slotRect:Rectangle = GeomUtils.getLayoutCellRect(_cardGridControl.frameRect,CardGroup.CARD_BOUNDS,4,1,10);
         _cardGridControl.createSlots(activeBundle.numCards(),1,0,slotRect);
         _cardRatio.decimal = 0;
         lockCardSlide(!_cardGridControl.canScroll);
      }
      
      private function setBuyBundleButton(state:String = "", disable:Boolean = false) : void
      {
         var clip:MovieClip = null;
         if(state != "")
         {
            clip = MovieClip(EntityUtils.getDisplayObject(_buyButton)["button"]);
            if(state == "buy")
            {
               DisplayObject(clip["buy"]).visible = true;
               DisplayObject(clip["retrieve"]).visible = false;
            }
            else if(state == "retrieve")
            {
               DisplayObject(clip["buy"]).visible = false;
               DisplayObject(clip["retrieve"]).visible = true;
            }
         }
         if(disable)
         {
            if(!_buyPanelHidden)
            {
               TweenUtils.entityTo(_buyPanel,Spatial,0.5,{
                  "x":_buyPanelOutX,
                  "ease":Back.easeIn
               });
               (_buyButton.get(Button) as Button).isDisabled = true;
               _buyPanelHidden = true;
            }
         }
         else if(_buyPanelHidden)
         {
            TweenUtils.entityTo(_buyPanel,Spatial,0.5,{
               "x":_buyPanelInX,
               "ease":Back.easeOut
            });
            (_buyButton.get(Button) as Button).isDisabled = false;
            _buyPanelHidden = false;
         }
      }
      
      private function setBundleStatus() : void
      {
         if(checkPurchased(activeBundle.id))
         {
            if(checkOwned(activeBundle.id))
            {
               this._bundleStatus.text = "Purchased & Available in Inventory!";
               setBuyBundleButton("",true);
            }
            else
            {
               this._bundleStatus.text = "Purchased! Click below to add to Inventory.";
               setBuyBundleButton("retrieve");
            }
         }
         else
         {
            this._bundleStatus.text = activeBundle.free ? "FREE" : "Buy Now";
            setBuyBundleButton("buy");
         }
      }
      
      private function checkPurchased(bundleId:String) : Boolean
      {
         var dlcContent:DLCContentData = null;
         var ownedBundleIds:Array = null;
         var index:int = 0;
         if(shellApi.dlcManager)
         {
            dlcContent = shellApi.dlcManager.getDLCContentData(activeBundle.id);
            if(dlcContent != null)
            {
               return dlcContent.purchased;
            }
         }
         else
         {
            ownedBundleIds = this.shellApi.profileManager.active.bundlesOwned;
            for(index = ownedBundleIds.length - 1; index > -1; )
            {
               if(String(ownedBundleIds[index]) == activeBundle.id)
               {
                  return true;
               }
               index--;
            }
         }
         return false;
      }
      
      private function checkOwned(bundleId:String) : Boolean
      {
         var index:int = 0;
         var ownedBundleIds:Array = this.shellApi.profileManager.active.bundlesOwned;
         for(index = ownedBundleIds.length - 1; index > -1; )
         {
            if(String(ownedBundleIds[index]) == bundleId)
            {
               return true;
            }
            index--;
         }
         return false;
      }
      
      private function setOwned(bundleData:BundleData) : void
      {
         if(this.shellApi.profileManager.active.bundlesOwned.indexOf(bundleData.id) == -1)
         {
            this.shellApi.profileManager.active.bundlesOwned.push(bundleData.id);
         }
      }
      
      private function onBundleDeactivated(bundleEntity:Entity) : void
      {
         bundleEntity.sleeping = true;
         EntityUtils.visible(bundleEntity,false);
      }
      
      private function onBundleActivated(bundleEntity:Entity) : void
      {
         var bundleData:BundleData = null;
         EntityUtils.visible(bundleEntity,true);
         bundleEntity.sleeping = false;
         var slot:GridSlot = bundleEntity.get(GridSlot);
         if(slot.index < _bundleManager.totalActiveBundles)
         {
            trace("Slot :",slot.index,"/",_bundleManager.totalActiveBundles);
            bundleData = _bundleManager.bundleDatas[slot.index];
            Bundle(bundleEntity.get(Bundle)).bundleData = bundleData;
            trace("BundleData :: ID =",bundleData.id,", Clip =",bundleData.clip,", Loading =",bundleData.isLoading);
            if(bundleData.clip == null)
            {
               if(!bundleData.isLoading)
               {
                  EntityUtils.visible(bundleEntity,false);
                  _bundleManager.loadBundleAssets(bundleEntity,bundleData,Command.create(this.onBundleAssetsLoaded,bundleEntity,bundleData));
               }
            }
            else
            {
               showBundleIcon(bundleEntity,bundleData);
            }
         }
      }
      
      private function onBundleAssetsLoaded(bundleEntity:Entity, bundleData:BundleData) : void
      {
         EntityUtils.visible(bundleEntity,true);
         bundleData.isLoading = false;
         var display:Display = bundleEntity.get(Display);
         display.refresh(bundleData.clip,display.container);
         ButtonCreator.assignButtonEntity(bundleEntity,bundleData.clip,this,bundleClicked,null,null,null,false);
         if(bundleData == activeBundle)
         {
            _activeBundleEntity = bundleEntity;
            Button(_activeBundleEntity.get(Button)).isSelected = true;
         }
         GridControlScrollable(super.getEntityById("bundle_grid").get(GridControlScrollable)).refreshPositions = true;
      }
      
      private function showBundleIcon(bundleEntity:Entity, bundleData:BundleData) : void
      {
         (bundleEntity.get(Button) as Button).isSelected = bundleData == activeBundle;
         EntityUtils.replaceDisplayObject(bundleEntity,bundleData.clip);
         enableBundleInteraction(bundleEntity);
      }
      
      private function enableBundleInteraction(bundleEntity:Entity) : void
      {
         var interaction:Interaction = bundleEntity.get(Interaction);
         interaction.click.add(bundleClicked);
      }
      
      private function bundleClicked(bundleEntity:Entity) : void
      {
         if(!_activeBundleLocked)
         {
            Button(_activeBundleEntity.get(Button)).isSelected = false;
            Button(bundleEntity.get(Button)).isSelected = true;
            _activeBundleEntity = bundleEntity;
            changeBundle(Bundle(bundleEntity.get(Bundle)).bundleData);
         }
      }
      
      private function lockCardSlide(lock:Boolean = true) : void
      {
         _cardGridControl.lock = lock;
         ScrollBox(_cardGrid.get(ScrollBox)).disable = lock;
         var disabled:Boolean = !_cardGridControl.canScroll;
      }
      
      private function onCardGridShift() : void
      {
         if(super.isReady)
         {
            closeSelectionCard();
         }
      }
      
      private function prepareCardSet() : void
      {
         var cardItem:CardItem = null;
         var idPrefix:* = null;
         var listIndex:int = 0;
         var j:int = 0;
         if(this.activeBundle.cards == null)
         {
            this.activeBundle.cards = new Vector.<CardItem>();
            listIndex = 0;
            for(j = 0; j < this.activeBundle.cardSetActive.cardIds.length; )
            {
               cardItem = new CardItem();
               cardItem.disableButtons = true;
               cardItem.itemIdNoPrefix = this.activeBundle.cardSetActive.cardIds[j];
               cardItem.itemId = "item" + cardItem.itemIdNoPrefix;
               cardItem.listIndex = listIndex++;
               cardItem.pathPrefix = "items/store/" + cardItem.itemId;
               this.activeBundle.cards.push(cardItem);
               j++;
            }
         }
      }
      
      private function onCardDeactivated(cardEntity:Entity) : void
      {
         (cardEntity.group as CardView).deactivate();
      }
      
      private function onCardActivated(cardEntity:Entity) : void
      {
         var cardView:CardView = cardEntity.group as CardView;
         var cardItem:CardItem = this.activeBundle.cards[GridSlot(cardEntity.get(GridSlot)).index];
         cardView.activate();
         cardView.addCardItem(cardItem);
         if(!cardItem.displayLoaded)
         {
            if(!cardItem.isLoading)
            {
               _cardGroup.loadCardItem(cardItem,true,Command.create(cardItemLoaded,cardView));
            }
         }
         else
         {
            cardItemLoaded(cardItem,cardView);
         }
      }
      
      private function cardItemLoaded(cardItem:CardItem, cardView:CardView) : void
      {
         if(cardItem != null && cardView != null)
         {
            if(cardItem.cardData)
            {
               if(cardView.cardEntity.get(CardItem) == cardItem)
               {
                  cardView.loadCardContent(null,_loadingWheelWrapper);
                  if(!cardItem.bitmapWrapper)
                  {
                     cardView.bitmapCardBack(CardGroup.CARD_BOUNDS,_cardScale);
                  }
                  cardView.displayCardItem();
                  cardView.hide(false);
                  enableCardInteraction(cardView);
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
      }
      
      private function enableCardInteraction(cardView:CardView) : void
      {
         var interaction:Interaction = cardView.cardEntity.get(Interaction);
         interaction.click.add(Command.create(cardClicked,cardView));
      }
      
      private function cardClicked(cardEntity:Entity, cardView:CardView) : void
      {
         var selectionCardEntity:Entity = null;
         var spatial:Spatial = null;
         var hiddenSpatial:Spatial = null;
         var point:Point = null;
         var tweenDuration:Number = NaN;
         if(CardItem(cardEntity.get(CardItem)).displayLoaded)
         {
            _hiddenCardView = cardView;
            _hiddenCardView.startCardContent();
            _darkenEffect.fadeToBlack(0.2);
            if(!_darkenSignal)
            {
               _darkenSignal = InteractionCreator.create(_darkenEffect.box,"click");
            }
            _darkenSignal.add(onDarkenClicked);
            selectionCardEntity = _selectionCardView.cardEntity;
            spatial = selectionCardEntity.get(Spatial);
            hiddenSpatial = _hiddenCardView.cardEntity.get(Spatial);
            point = DisplayUtils.localToLocal(_hiddenCardView.container,super.groupContainer);
            spatial.x = point.x;
            spatial.y = point.y;
            spatial.scaleX = hiddenSpatial.scaleX;
            spatial.scaleY = hiddenSpatial.scaleY;
            _selectionCardView.transferDisplay(_hiddenCardView);
            Display(_selectionCardView.cardEntity.get(Display)).visible = true;
            Display(_hiddenCardView.cardEntity.get(Display)).visible = false;
            this._buyButton.remove(ToolTipActive);
            tweenDuration = 0.3;
            selectionCardEntity.get(Tween).to(spatial,tweenDuration,{
               "scaleX":1,
               "scaleY":1,
               "x":shellApi.viewportWidth / 2,
               "y":shellApi.viewportHeight / 2,
               "ease":Back.easeOut,
               "onComplete":onSelectionOpened
            });
            lockCardSlide(true);
         }
      }
      
      private function onSelectionOpened() : void
      {
         lockCardSlide(!_cardGridControl.canScroll);
      }
      
      private function onDarkenClicked(e:Event) : void
      {
         closeSelectionCard();
      }
      
      private function closeSelectionCard() : void
      {
         var display:Display = null;
         this._buyButton.add(new ToolTipActive());
         if(_selectionCardView.cardEntity)
         {
            display = _selectionCardView.cardEntity.get(Display);
            if(display.visible)
            {
               display.visible = false;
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
      
      public function set activeBundle(bundleData:BundleData) : void
      {
         if(!_activeBundleLocked)
         {
            _activeBundle = bundleData;
         }
      }
      
      public function get activeBundle() : BundleData
      {
         return _activeBundle;
      }
   }
}

