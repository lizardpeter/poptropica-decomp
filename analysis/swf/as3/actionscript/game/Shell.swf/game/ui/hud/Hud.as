package game.ui.hud
{
   import ash.core.Entity;
   import com.greensock.easing.Back;
   import com.greensock.easing.Linear;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import engine.group.UIView;
   import engine.managers.SoundManager;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.ColorTransform;
   import game.components.entity.Sleep;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineClip;
   import game.components.ui.Button;
   import game.components.ui.HUDIcon;
   import game.creators.ui.ButtonCreator;
   import game.data.character.LookData;
   import game.data.display.BitmapWrapper;
   import game.managers.LanguageManager;
   import game.systems.ui.HUDIconSystem;
   import game.ui.costumizer.Costumizer;
   import game.ui.costumizer.CostumizerDelegate;
   import game.ui.elements.ConfirmationDialogBox;
   import game.ui.inventory.Inventory;
   import game.ui.popup.Popup;
   import game.ui.settings.SettingsPopup;
   import game.util.AudioUtils;
   import game.util.DataUtils;
   import game.util.DisplayAlignment;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   import org.osflash.signals.Signal;
   
   public class Hud extends UIView
   {
      
      public static const GROUP_ID:String = "hud";
      
      public static const HUD:String = "Hud";
      
      public static const INVENTORY:String = "Inventory";
      
      public static const COSTUMIZER:String = "Costumizer";
      
      public static const REALMS:String = "Realms";
      
      public static const FRIENDS:String = "Friends";
      
      public static const MAP:String = "Map";
      
      public static const STORE:String = "Store";
      
      public static const HOME:String = "Home";
      
      public static const AUDIO:String = "Audio";
      
      public static const SETTINGS:String = "Settings";
      
      public static const SAVE:String = "Save";
      
      public static const ACTION:String = "Action";
      
      private static const ASSETS_PREFIX:String = "ui/hud/";
      
      private static const SCREEN_ASSET:String = "hud.swf";
      
      private static const SPILLING_SOUND:String = "ui_knock_over_items.mp3";
      
      protected static const SOUND_MUTED:String = "SoundMuted";
      
      protected static const SOUND_UNMUTED:String = "SoundUnmuted";
      
      protected static const OPENED:String = "Opened";
      
      protected static const CLOSED:String = "Closed";
      
      protected static const BUTTON:String = "_button";
      
      private static const GO_TO_THE_MAP:String = "go to the Map?";
      
      private static const GO_HOME:String = "go Home?";
      
      private static const GO_TO_STORE:String = "go to the Store?";
      
      protected static const BUTTON_OFFSET:int = 10;
      
      protected static const BUTTON_BUFFER:int = 80;
      
      private var _isTransition:Boolean = false;
      
      private var _isHudOpen:Boolean = false;
      
      protected var _topRow:Entity;
      
      protected var _bottomRow:Entity;
      
      protected var _buttons:Vector.<Entity> = new Vector.<Entity>();
      
      protected var _hudBtnEntity:Entity;
      
      protected var _inventoryBtn:Entity;
      
      protected var _costumizerBtn:Entity;
      
      protected var _mapBtn:Entity;
      
      protected var _friendsBtn:Entity;
      
      protected var _homeBtn:Entity;
      
      protected var _audioButton:Entity;
      
      protected var _settingsBtn:Entity;
      
      protected var _storeBtn:Entity;
      
      protected var _background:Entity;
      
      protected var _backgroundTint:BitmapWrapper;
      
      protected var _saveBtn:Entity;
      
      protected var _actionBtn:Entity;
      
      protected var _actionBtnClip:MovieClip;
      
      protected var _debugConsoleButton:Entity;
      
      protected var _inventoryGlint:Entity;
      
      protected var _settingsPanel:Popup;
      
      protected var _hudSystem:HUDIconSystem;
      
      private var _currentPopup:Popup;
      
      [Inject]
      public var soundManager:SoundManager;
      
      public var darkenAlpha:Number = 0.4;
      
      public var photoNotificationCompleted:Signal;
      
      public var openingHudElement:Signal;
      
      public var openingHud:Signal;
      
      public function Hud(param1:DisplayObjectContainer = null)
      {
         super(param1);
         super.id = "hud";
         photoNotificationCompleted = new Signal();
         openingHudElement = new Signal(String);
         openingHud = new Signal(Boolean);
      }
      
      public function get isOpen() : Boolean
      {
         return _isHudOpen;
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "ui/hud/";
         super.screenAsset = "hud.swf";
         super.init(param1);
         super.load();
      }
      
      override public function destroy() : void
      {
         this.shellApi.eventTriggered.remove(onEventTriggered);
         if(_backgroundTint)
         {
            _backgroundTint.destroy();
         }
         if(photoNotificationCompleted)
         {
            photoNotificationCompleted.removeAll();
            photoNotificationCompleted = null;
         }
         super.destroy();
      }
      
      override public function loaded() : void
      {
         super.setupScreen();
         this.shellApi.eventTriggered.add(this.onEventTriggered);
         initHud();
         reset();
         super.groupReady();
      }
      
      private function onEventTriggered(param1:String, param2:Boolean = true, param3:Boolean = false, param4:String = null) : void
      {
         if(param1 == "debug_mode_unlocked")
         {
            this.createDebugConsoleButton();
         }
      }
      
      protected function initHud() : void
      {
         var _loc6_:MovieClip = null;
         var _loc4_:MovieClip = screen.topRow as MovieClip;
         _topRow = EntityUtils.createSpatialEntity(this,_loc4_);
         _topRow.add(new Tween());
         this.setupBottomRow();
         _hudBtnEntity = ButtonCreator.createButtonEntity(_loc4_.hudBtn,this,onHudBtnClick,null,null,null,false);
         _hudBtnEntity.name = "Hud" + "_button";
         _hudBtnEntity.add(new Motion());
         _hudBtnEntity.add(new Sleep(false,false));
         TimelineUtils.convertClip(_loc4_.hudBtn.hudClosedBtn,this,_hudBtnEntity,null,false);
         var _loc2_:Spatial = _hudBtnEntity.get(Spatial);
         _loc2_.x = super.shellApi.viewportWidth - (80 / 2 + 10);
         var _loc5_:int = 0;
         _settingsBtn = createHudButton(_loc4_.settingsBtn,_loc5_,"Settings",_loc2_,onSettingsClick);
         _audioButton = createHudButton(_loc4_.audioBtn,_loc5_++,"Audio",_loc2_,onAudioClicked);
         updateAudioBtn(_audioButton);
         createHomeButton(_loc4_.homeBtn as MovieClip,_loc5_,"Home",_loc2_);
         createRealmsButton(_loc4_.realmsBtn as MovieClip,_loc5_,"Realms",_loc2_);
         createFriendsButton(_loc4_.friendsBtn as MovieClip,_loc5_,"Friends",_loc2_);
         _loc6_ = _loc4_.storeBtn;
         _loc6_.x = _loc2_.x - (80 * 4 - 10);
         createHudButton(_loc6_,_loc5_++,"Store",_loc2_,onStoreClick);
         _loc6_ = _loc4_.mapBtn;
         _loc6_.x = _loc2_.x - (80 * 3 - 10);
         createHudButton(_loc6_,_loc5_++,"Map",_loc2_,onMapClick);
         _loc6_ = _loc4_.costumizerBtn;
         _loc6_.x = _loc2_.x - (80 * 2 - 10);
         createHudButton(_loc6_,_loc5_++,"Costumizer",_loc2_,onCostumizerClick);
         _loc6_ = _loc4_.inventoryBtn;
         _loc6_.x = _loc2_.x - (80 - 10);
         _inventoryBtn = createHudButton(_loc6_,_loc5_++,"Inventory",_loc2_,onInventoryClick,false);
         _inventoryGlint = TimelineUtils.convertClip(_loc6_.glint_mc,this,null,_inventoryBtn,false);
         _inventoryGlint.name = "inventoryButtonGlint";
         _hudSystem = addSystem(new HUDIconSystem(),10) as HUDIconSystem;
         setupSaveButton(screen.bottomRow.saveBtn);
         setupActionButton(screen.bottomRow.actionButton,!PlatformUtils.isMobileOS);
         setupPhotoIcon(screen.cameraIcon);
         _background = new Entity();
         var _loc1_:MovieClip = new MovieClip();
         _loc1_.graphics.beginFill(0);
         _loc1_.graphics.drawRect(0,0,shellApi.viewportWidth,shellApi.viewportHeight);
         _loc1_.graphics.endFill();
         _backgroundTint = super.convertToBitmap(_loc1_);
         _loc1_.alpha = darkenAlpha;
         super.groupContainer.addChildAt(_loc1_,0);
         _background.add(new Display(_loc1_));
         _loc1_.visible = false;
         var _loc3_:Interaction = InteractionCreator.addToEntity(_background,["click"],_loc1_);
         _loc3_.click.add(onBGClicked);
         super.addEntity(_background);
         this.createDebugConsoleButton();
      }
      
      public function createDebugConsoleButton() : void
      {
         var _loc1_:DisplayObject = this.screen.bottomRow.getChildByName("debugConsole");
         if(_loc1_)
         {
            if(AppConfig.debug)
            {
               if(!this._debugConsoleButton)
               {
                  DisplayAlignment.alignToSide(_loc1_,0,null,"min_x");
                  DisplayAlignment.alignToSide(_loc1_,0,null,"max_y");
                  this._debugConsoleButton = ButtonCreator.createButtonEntity(_loc1_ as MovieClip,this,onDebugConsoleButtonClicked);
                  this._debugConsoleButton.add(new Id("debugConsole"));
                  this._debugConsoleButton.add(new Sleep(this._isHudOpen,true));
                  Display(this._debugConsoleButton.get(Display)).visible = this._isHudOpen;
                  Sleep(this._debugConsoleButton.get(Sleep)).sleeping = !this._isHudOpen;
               }
            }
            else
            {
               _loc1_.visible = false;
            }
         }
      }
      
      private function onDebugConsoleButtonClicked(param1:Entity) : void
      {
         this.shellApi.toggleConsole();
      }
      
      protected function createHudButton(param1:DisplayObjectContainer, param2:int, param3:String, param4:Spatial, param5:Function = null, param6:Boolean = true) : Entity
      {
         var _loc8_:HUDIcon = new HUDIcon();
         _loc8_.index = param2;
         _loc8_.targetX = param1.x;
         _loc8_.startX = param4.x;
         _loc8_.ground = param4.y;
         _loc8_.calculateVars();
         var _loc7_:Entity = ButtonCreator.createButtonEntity(param1,this,param5,null,null,null,false,param6);
         _loc7_.name = param3 + "_button";
         EntityUtils.position(_loc7_,param4.x,param4.y);
         _loc7_.add(new Motion()).add(_loc8_).add(new Sleep(true,true));
         _buttons.push(_loc7_);
         return _loc7_;
      }
      
      public function reset(param1:Boolean = false) : void
      {
         var _loc2_:Entity = null;
         var _loc4_:int = 0;
         if(_isHudOpen)
         {
            super.shellApi.currentScene.unpause();
            super.updateDefaultCursor(true);
            EntityUtils.getDisplayObject(_background).visible = false;
            disableBottomBtns(param1);
         }
         if(this._debugConsoleButton)
         {
            Display(this._debugConsoleButton.get(Display)).visible = false;
            Sleep(this._debugConsoleButton.get(Sleep)).sleeping = true;
         }
         Spatial(_hudBtnEntity.get(Spatial)).rotation = 0;
         Button(_hudBtnEntity.get(Button)).isDisabled = param1;
         setHudButtonDisplay(false);
         _isTransition = false;
         _isHudOpen = false;
         _hudSystem.reset();
         var _loc3_:Spatial = _hudBtnEntity.get(Spatial);
         _loc4_ = 0;
         while(_loc4_ < _buttons.length)
         {
            _loc2_ = _buttons[_loc4_];
            EntityUtils.visible(_loc2_,false);
            EntityUtils.position(_loc2_,_loc3_.x,_loc3_.y);
            Sleep(_loc2_.get(Sleep)).sleeping = true;
            Spatial(_loc2_.get(Spatial)).scale = 0.3;
            Interaction(_loc2_.get(Interaction)).lock = false;
            _loc4_++;
         }
         openingHud.dispatch(false);
      }
      
      public function show(param1:Boolean = true) : void
      {
         enableHUDButtons(param1,true);
         movenOffScreen(!param1);
      }
      
      public function hideDarken(param1:Boolean = true) : void
      {
         EntityUtils.getDisplayObject(_background).visible = !param1;
      }
      
      public function movenOffScreen(param1:Boolean = true, param2:Function = null) : void
      {
         var _loc3_:Spatial = null;
         if(param1)
         {
            _loc3_ = _topRow.get(Spatial);
            if(param2 != null)
            {
               TweenUtils.entityTo(_topRow,Spatial,0.3,{
                  "y":-(_loc3_.height + 5),
                  "ease":Back.easeIn,
                  "onComplete":param2
               });
            }
            else
            {
               TweenUtils.entityTo(_topRow,Spatial,0.3,{
                  "y":-(_loc3_.height + 5),
                  "ease":Back.easeIn
               });
            }
            if(_bottomRow)
            {
               _loc3_ = _bottomRow.get(Spatial);
               TweenUtils.entityTo(_bottomRow,Spatial,0.3,{
                  "y":super.shellApi.viewportHeight + _loc3_.height + 10,
                  "ease":Back.easeIn
               });
            }
         }
         else
         {
            _loc3_ = _topRow.get(Spatial);
            if(param2 != null)
            {
               TweenUtils.entityTo(_topRow,Spatial,0.3,{
                  "y":0,
                  "ease":Back.easeOut,
                  "onComplete":param2
               });
            }
            else
            {
               TweenUtils.entityTo(_topRow,Spatial,0.3,{
                  "y":0,
                  "ease":Back.easeOut
               });
            }
            if(_bottomRow)
            {
               _loc3_ = _bottomRow.get(Spatial);
               TweenUtils.entityTo(_bottomRow,Spatial,0.3,{
                  "y":super.shellApi.viewportHeight,
                  "ease":Back.easeOut
               });
            }
         }
      }
      
      public function enableHUDButtons(param1:Boolean = true, param2:Boolean = false, param3:Entity = null) : void
      {
         var _loc5_:Entity = null;
         var _loc4_:HUDIcon = null;
         var _loc6_:int = 0;
         disableBottomBtns(!param1);
         if(param2 && _background)
         {
            EntityUtils.getDisplayObject(_background).mouseEnabled = param1;
         }
         if(_hudBtnEntity)
         {
            Button(_hudBtnEntity.get(Button)).isDisabled = !param1;
         }
         _loc6_ = 0;
         while(_loc6_ < _buttons.length)
         {
            _loc5_ = _buttons[_loc6_];
            _loc4_ = _loc5_.get(HUDIcon);
            if(_loc5_ != param3)
            {
               if(_loc4_ && !_loc4_.disabled)
               {
                  Button(_loc5_.get(Button)).isDisabled = !param1;
                  Interaction(_loc5_.get(Interaction)).lock = !param1;
               }
            }
            _loc6_++;
         }
      }
      
      protected function onBGClicked(param1:Entity = null) : void
      {
         super.playCancel();
         openHud(false);
      }
      
      public function openHud(param1:Boolean = true) : void
      {
         var _loc2_:* = null;
         var _loc5_:Entity = null;
         var _loc6_:int = 0;
         var _loc4_:HUDIcon = null;
         var _loc3_:DisplayObjectContainer = null;
         if(param1)
         {
            if(!_isHudOpen)
            {
               openingHud.dispatch(true);
               if(!_isTransition)
               {
                  _isHudOpen = true;
                  _isTransition = true;
                  super.shellApi.sceneManager.currentScene.pause(true,true);
                  this.unpause(true,true);
                  rotateHudIcon(startHudTransition);
                  _loc6_ = 0;
                  while(_loc6_ < _buttons.length)
                  {
                     _loc5_ = _buttons[_loc6_];
                     _loc4_ = _loc5_.get(HUDIcon);
                     if(!_loc4_.hidden)
                     {
                        if(_loc4_.disabled)
                        {
                           Display(_loc5_.get(Display)).visible = true;
                           Sleep(_loc5_.get(Sleep)).sleeping = false;
                        }
                        else
                        {
                           Display(_loc5_.get(Display)).visible = true;
                           Button(_loc5_.get(Button)).isDisabled = false;
                           Sleep(_loc5_.get(Sleep)).sleeping = false;
                           if(_loc5_ == _inventoryBtn)
                           {
                              if(super.shellApi.profileManager.active.newInventoryCard)
                              {
                                 SceneUtil.delay(this,0.6,doInventorySparkle);
                              }
                           }
                        }
                     }
                     _loc6_++;
                  }
                  AudioUtils.play(this,"effects/" + "ui_knock_over_items.mp3");
                  shellApi.track("Hud" + "Opened",null,null,"uiEvent");
                  _loc3_ = EntityUtils.getDisplayObject(_background);
                  _loc3_.visible = true;
                  _loc3_.mouseEnabled = true;
                  disableBottomBtns(true);
                  super.updateDefaultCursor(false);
               }
            }
         }
         else if(_isHudOpen)
         {
            openingHud.dispatch(false);
            _isHudOpen = false;
            super.shellApi.sceneManager.currentScene.unpause(true);
            if(_hudSystem.isActive)
            {
               _hudSystem.reverse();
               _hudSystem.onComplete.removeAll();
            }
            startHudTransition(rotateHudIcon);
            shellApi.track("Hud" + "Closed",null,null,"uiEvent");
            disableBottomBtns(false);
            super.updateDefaultCursor(true);
            EntityUtils.getDisplayObject(_background).visible = false;
            _isTransition = true;
            for each(var _loc7_:Group in super.children)
            {
               if(_loc7_ is Popup)
               {
                  Popup(_loc7_).close();
               }
            }
         }
         if(this._debugConsoleButton)
         {
            Display(this._debugConsoleButton.get(Display)).visible = this._isHudOpen;
            Sleep(this._debugConsoleButton.get(Sleep)).sleeping = !this._isHudOpen;
         }
      }
      
      private function rotateHudIcon(param1:Function = null) : void
      {
         if(!_isHudOpen)
         {
            setHudButtonDisplay(false);
            param1 = transitionComplete;
         }
         var _loc2_:Number = _isHudOpen ? -90 : 0;
         TweenUtils.entityTo(_hudBtnEntity,Spatial,0.1,{
            "rotation":_loc2_,
            "ease":Linear.easeIn,
            "onComplete":param1
         });
      }
      
      private function startHudTransition(param1:Function = null) : void
      {
         if(_isHudOpen)
         {
            setHudButtonDisplay(true);
            param1 = this.transitionComplete;
         }
         _hudSystem.start();
         if(param1 != null)
         {
            _hudSystem.onComplete.addOnce(param1);
         }
      }
      
      private function transitionComplete() : void
      {
         _isTransition = false;
      }
      
      public function getButtonById(param1:String) : Entity
      {
         var _loc2_:Entity = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _buttons.length)
         {
            _loc2_ = _buttons[_loc3_];
            if(_loc2_.name == param1 + "_button")
            {
               return _loc2_;
            }
            _loc3_++;
         }
         if(param1 == "Save")
         {
            return _saveBtn;
         }
         if(param1 == "Action")
         {
            return _actionBtn;
         }
         if(param1 == "Hud")
         {
            return _hudBtnEntity;
         }
         return null;
      }
      
      public function hideButton(param1:String, param2:Boolean = true) : void
      {
         var _loc4_:HUDIcon = null;
         var _loc6_:Interaction = null;
         var _loc3_:Button = null;
         var _loc5_:Entity = getButtonById(param1);
         if(_loc5_)
         {
            _loc4_ = _loc5_.get(HUDIcon);
            if(_loc4_)
            {
               _loc6_ = _loc5_.get(Interaction);
               _loc3_ = _loc5_.get(Button);
               if(param2)
               {
                  _loc6_.lock = true;
                  _loc3_.isDisabled = true;
                  _loc4_.disabled = _loc4_.hidden = true;
                  EntityUtils.visible(_loc5_,false);
               }
               else
               {
                  _loc6_.lock = false;
                  _loc3_.isDisabled = false;
                  _loc4_.disabled = _loc4_.hidden = false;
                  EntityUtils.visible(_loc5_,true);
               }
            }
         }
      }
      
      public function disableButton(param1:String, param2:Boolean = true) : void
      {
         var _loc4_:HUDIcon = null;
         var _loc6_:Display = null;
         var _loc7_:Interaction = null;
         var _loc3_:Button = null;
         var _loc5_:Entity = getButtonById(param1);
         if(_loc5_)
         {
            _loc4_ = _loc5_.get(HUDIcon);
            if(_loc4_)
            {
               _loc6_ = _loc5_.get(Display);
               _loc7_ = _loc5_.get(Interaction);
               _loc3_ = _loc5_.get(Button);
               if(param2)
               {
                  _loc6_.alpha = 0.75;
                  _loc7_.lock = true;
                  _loc3_.isDisabled = true;
                  _loc4_.disabled = true;
               }
               else
               {
                  _loc6_.alpha = 1;
                  _loc7_.lock = false;
                  _loc3_.isDisabled = false;
                  _loc4_.disabled = false;
               }
            }
         }
      }
      
      protected function createHudDialogBox(param1:int = 2, param2:String = "", param3:Function = null, param4:Function = null, param5:Boolean = true) : ConfirmationDialogBox
      {
         var _loc6_:ConfirmationDialogBox = super.addChildGroup(new ConfirmationDialogBox(param1,param2,param3,param4,param5)) as ConfirmationDialogBox;
         _loc6_.darkenBackground = false;
         _loc6_.pauseParent = false;
         _loc6_.popupRemoved.addOnce(enableHUDButtons);
         _loc6_.init(super.groupContainer);
         enableHUDButtons(false,false);
         return _loc6_;
      }
      
      public function popupTransfer(param1:Popup) : void
      {
         if(_currentPopup != null)
         {
            _currentPopup.popupRemoved.remove(onFullScreenPopupClosed);
            param1.popupRemoved.addOnce(onFullScreenPopupClosed);
            _currentPopup = null;
         }
      }
      
      protected function initFullScreenPopup(param1:Popup) : Popup
      {
         super.addChildGroup(param1);
         param1.init(super.groupContainer);
         param1.popupRemoved.addOnce(onFullScreenPopupClosed);
         if(_currentPopup != null)
         {
            _currentPopup.popupRemoved.remove(onFullScreenPopupClosed);
         }
         else
         {
            enableHUDButtons(false,true);
            param1.ready.addOnce(movenOffScreen);
         }
         _currentPopup = param1;
         openingHudElement.dispatch(param1.id);
         return _currentPopup;
      }
      
      private function onFullScreenPopupClosed() : void
      {
         super.shellApi.currentScene.unpause();
         reset();
         movenOffScreen(false);
         _currentPopup = null;
      }
      
      public function whiten(param1:Number = 1) : void
      {
         var _loc3_:Display = _isHudOpen ? _inventoryBtn.get(Display) : _hudBtnEntity.get(Display);
         var _loc4_:BitmapWrapper = DisplayUtils.convertToBitmap(_loc3_.displayObject,true,0,null,null,false);
         _loc4_.data.colorTransform(_loc4_.data.rect,new ColorTransform(1,1,1,1,255,255,255));
         _loc4_.bitmap.alpha = 0;
         var _loc2_:Tween = this.getGroupEntityComponent(Tween);
         _loc2_.to(_loc4_.bitmap,0.33,{
            "alpha":param1,
            "onComplete":unwhiten,
            "onCompleteParams":[_loc4_]
         });
      }
      
      private function unwhiten(param1:BitmapWrapper) : void
      {
         var _loc2_:Tween = this.getGroupEntityComponent(Tween);
         _loc2_.to(param1.bitmap,0.33,{
            "alpha":0,
            "onComplete":disposeWhitenBitmap,
            "onCompleteParams":[param1]
         });
      }
      
      private function disposeWhitenBitmap(param1:BitmapWrapper) : void
      {
         param1.bitmap.parent.removeChild(param1.bitmap);
         param1.destroy();
      }
      
      private function trackUIEvent(param1:String) : void
      {
         if(param1)
         {
            shellApi.track(param1,null,null,"uiEvent");
         }
      }
      
      protected function onHudBtnClick(param1:Entity) : void
      {
         openHud(!_isHudOpen);
      }
      
      private function setHudButtonDisplay(param1:Boolean, param2:String = "up") : void
      {
         var _loc3_:MovieClip = Display(_hudBtnEntity.get(Display)).displayObject as MovieClip;
         if(param1)
         {
            TimelineClip(_hudBtnEntity.get(TimelineClip)).mc = _loc3_.hudOpenedBtn;
            _loc3_.hudOpenedBtn.visible = true;
            _loc3_.hudClosedBtn.visible = false;
         }
         else
         {
            TimelineClip(_hudBtnEntity.get(TimelineClip)).mc = _loc3_.hudClosedBtn;
            _loc3_.hudOpenedBtn.visible = false;
            _loc3_.hudClosedBtn.visible = true;
         }
         if(DataUtils.validString(param2))
         {
            Button(_hudBtnEntity.get(Button)).state = param2;
         }
      }
      
      protected function onInventoryClick(param1:Entity = null) : void
      {
         playOpenSatchelSound();
         var _loc2_:Inventory = new Inventory();
         initFullScreenPopup(_loc2_);
      }
      
      private function doInventorySparkle() : void
      {
         super.shellApi.profileManager.active.newInventoryCard = false;
         Timeline(_inventoryGlint.get(Timeline)).gotoAndPlay("begin");
      }
      
      public function openInventory(param1:Boolean = false) : Inventory
      {
         super.shellApi.sceneManager.currentScene.pause(true,true);
         this.unpause(true,true);
         var _loc2_:DisplayObjectContainer = EntityUtils.getDisplayObject(_background);
         _loc2_.visible = true;
         _isHudOpen = true;
         super.updateDefaultCursor(false);
         playOpenSatchelSound();
         var _loc3_:Inventory = new Inventory();
         _loc3_.makeCloseButton = !param1;
         initFullScreenPopup(_loc3_);
         return _loc3_;
      }
      
      protected function onCostumizerClick(param1:Entity) : void
      {
         playOpenSatchelSound();
         openCostumizer();
      }
      
      protected function playOpenSatchelSound() : void
      {
         AudioUtils.play(this,"effects/" + "ui_open_bag.mp3");
      }
      
      public function openCostumizer(param1:LookData = null, param2:Boolean = false, param3:Boolean = false, param4:CostumizerDelegate = null, param5:Boolean = true) : Costumizer
      {
         var _loc6_:Costumizer = new Costumizer(null,param1,param2,param3,param5);
         _loc6_.delegate = param4;
         initFullScreenPopup(_loc6_);
         return _loc6_;
      }
      
      protected function onMapClick(param1:Entity) : void
      {
         var _loc3_:String = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.hud.map","Are you sure you want to " + "go to the Map?");
         shellApi.track("Map" + "Opened",null,null,"uiEvent");
         var _loc2_:ConfirmationDialogBox = createHudDialogBox(1,"\r" + _loc3_,goToTravelMap);
      }
      
      protected function goToTravelMap() : void
      {
         super.shellApi.loadScene(shellApi.sceneManager.gameData.mapClass);
      }
      
      protected function createFriendsButton(param1:MovieClip, param2:int, param3:String, param4:Spatial) : void
      {
         param1.x = param4.x - (80 * 5 - 10);
         _friendsBtn = createHudButton(param1,param2++,param3,param4,onFriendsClick);
      }
      
      private function onFriendsClick(param1:Entity) : void
      {
         goToFriends();
      }
      
      protected function goToFriends() : void
      {
      }
      
      protected function createStoreButton(param1:MovieClip, param2:int, param3:String, param4:Spatial) : void
      {
         param1.x = param4.x - (80 * 4 - 10);
         _friendsBtn = createHudButton(param1,param2++,param3,param4,onStoreClick);
      }
      
      protected function onStoreClick(param1:Entity) : void
      {
         AudioUtils.play(this,"effects/" + "ui_button_click.mp3");
         shellApi.track("Store" + "Opened",null,null,"uiEvent");
         var _loc3_:String = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.hud.store","Are you sure you want to " + "go to the Store?");
         var _loc2_:ConfirmationDialogBox = createHudDialogBox(1,"\r" + _loc3_,openStore);
      }
      
      protected function openStore() : void
      {
         super.shellApi.loadScene(shellApi.sceneManager.gameData.storeClass);
      }
      
      protected function createRealmsButton(param1:MovieClip, param2:int, param3:String, param4:Spatial) : void
      {
         if(param1)
         {
            param1.parent.removeChild(param1);
         }
      }
      
      protected function createHomeButton(param1:MovieClip, param2:int, param3:String, param4:Spatial) : void
      {
         _homeBtn = createHudButton(param1,param2++,"Home",param4,onHomeClick);
      }
      
      protected function onHomeClick(param1:Entity) : void
      {
         AudioUtils.play(this,"effects/" + "ui_button_click.mp3");
         shellApi.track("Home" + "Opened",null,null,"uiEvent");
         var _loc3_:String = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.hud.home","Are you sure you want to " + "go Home?");
         var _loc2_:ConfirmationDialogBox = createHudDialogBox(1,"\r" + _loc3_,goToHome);
      }
      
      protected function goToHome() : void
      {
         super.shellApi.loadScene(shellApi.sceneManager.gameData.homeClass);
      }
      
      protected function onAudioClicked(param1:Entity) : void
      {
         var _loc2_:Button = _audioButton.get(Button);
         var _loc3_:Boolean = !_loc2_.isSelected;
         _loc2_.isSelected = _loc3_;
         soundManager.muteMixer(_loc3_);
         shellApi.track(_loc3_ ? "SoundMuted" : "SoundUnmuted",null,null,"uiEvent");
         super.playClick();
      }
      
      protected function updateAudioBtn(param1:Entity) : void
      {
         var _loc2_:Number = this.soundManager.mixerVolume;
         if(_audioButton)
         {
            Button(_audioButton.get(Button)).isSelected = 0 == _loc2_;
         }
      }
      
      protected function onSettingsClick(param1:Entity) : void
      {
         if(!_settingsPanel)
         {
            super.playClick();
            shellApi.track("Settings" + "Opened",null,null,"uiEvent");
            _settingsPanel = new SettingsPopup();
            _settingsPanel.popupRemoved.addOnce(closeSettings);
            this.addChildGroup(_settingsPanel);
            _settingsPanel.init(super.groupContainer);
            enableHUDButtons(false,true);
            openingHudElement.dispatch(_settingsPanel.id);
         }
         else
         {
            super.playCancel();
            shellApi.track("Settings" + "Closed",null,null,"uiEvent");
            _settingsPanel.close();
         }
      }
      
      public function closeSettings() : void
      {
         updateAudioBtn(_audioButton);
         enableHUDButtons(true,true);
         _settingsPanel = null;
      }
      
      protected function setupBottomRow() : void
      {
         if(!_bottomRow)
         {
            screen.bottomRow.x = 0;
            screen.bottomRow.y = super.shellApi.viewportHeight;
            _bottomRow = EntityUtils.createSpatialEntity(this,screen.bottomRow);
            _bottomRow.add(new Tween());
         }
      }
      
      protected function disableBottomBtns(param1:Boolean) : void
      {
         if(_saveBtn)
         {
            Button(_saveBtn.get(Button)).isDisabled = param1;
         }
         if(_actionBtn)
         {
            Button(_actionBtn.get(Button)).isDisabled = param1;
         }
      }
      
      protected function setupActionButton(param1:MovieClip, param2:Boolean = true) : void
      {
         if(param1)
         {
            if(!param2)
            {
               _actionBtnClip = param1;
               _actionBtnClip.visible = false;
               _actionBtnClip.mouseEnabled = false;
            }
            else
            {
               removeClip(param1);
            }
         }
      }
      
      public function createActionButton(param1:Function = null, param2:String = "center", param3:int = 10) : Entity
      {
         _actionBtnClip.mouseEnabled = true;
         if(_actionBtn == null)
         {
            _actionBtn = ButtonCreator.createButtonEntity(_actionBtnClip,this,param1,null,null,null,false);
            EntityUtils.visible(_actionBtn);
            positionActionButton(param2,param3);
         }
         EntityUtils.visible(_actionBtn);
         EntityUtils.visible(_bottomRow);
         EntityUtils.position(_bottomRow,0,super.shellApi.viewportHeight);
         return _actionBtn;
      }
      
      public function removeActionButton() : void
      {
         var _loc1_:Display = null;
         if(_actionBtn != null)
         {
            _loc1_ = _actionBtn.get(Display);
            _loc1_.clearReference();
            _actionBtnClip.visible = false;
            super.removeEntity(_actionBtn);
            _actionBtn = null;
         }
      }
      
      public function addActionButtonHandler(param1:Function) : void
      {
         if(param1 != null)
         {
            if(_actionBtn == null)
            {
               createActionButton(param1);
            }
            else
            {
               Interaction(_actionBtn.get(Interaction)).click.add(param1);
            }
         }
      }
      
      public function removeActionButtonHandler(param1:Function) : void
      {
         if(param1 != null && _actionBtn != null)
         {
            Interaction(_actionBtn.get(Interaction)).click.remove(param1);
         }
      }
      
      private function positionActionButton(param1:String = "bottomRight", param2:int = 10) : void
      {
         if(_actionBtn == null)
         {
            _actionBtn = createActionButton();
         }
         var _loc3_:DisplayObjectContainer = EntityUtils.getDisplayObject(_actionBtn);
         var _loc4_:Spatial = _actionBtn.get(Spatial);
         _loc4_.x = super.shellApi.viewportWidth - _loc3_.width / 2 - param2;
         _loc4_.y = -_loc3_.height / 2 - param2;
      }
      
      protected function setupSaveButton(param1:MovieClip) : void
      {
         removeClip(param1);
      }
      
      protected function setupPhotoIcon(param1:MovieClip) : void
      {
         removeClip(param1);
      }
      
      public function showPhotoNotification(param1:Function = null) : void
      {
         if(param1 != null)
         {
            param1();
         }
      }
      
      protected function removeClip(param1:MovieClip) : void
      {
         if(param1)
         {
            param1.parent.removeChild(param1);
         }
      }
   }
}

