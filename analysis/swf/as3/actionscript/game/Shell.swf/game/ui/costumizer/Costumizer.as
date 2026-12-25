package game.ui.costumizer
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import com.greensock.easing.Bounce;
   import com.greensock.easing.Sine;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.systems.CameraSystem;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.DropShadowFilter;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextFormat;
   import game.components.entity.Sleep;
   import game.components.entity.character.Character;
   import game.components.entity.character.Npc;
   import game.components.entity.character.Player;
   import game.components.entity.character.Rig;
   import game.components.entity.character.Skin;
   import game.components.entity.character.part.MetaPart;
   import game.components.entity.character.part.SkinPart;
   import game.components.timeline.Timeline;
   import game.components.ui.Button;
   import game.components.ui.GridSlot;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.animation.entity.character.Pop;
   import game.data.character.CharacterData;
   import game.data.character.LookAspectData;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.comm.PopResponse;
   import game.data.display.BitmapWrapper;
   import game.data.ui.TransitionData;
   import game.managers.LanguageManager;
   import game.nodes.entity.character.CharacterUpdateNode;
   import game.scene.template.CharacterGroup;
   import game.systems.entity.DrawLimbSystem;
   import game.systems.entity.SkinSystem;
   import game.systems.timeline.TimelineRigSystem;
   import game.ui.elements.ConfirmationDialogBox;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TextUtils;
   import org.osflash.signals.Signal;
   
   public class Costumizer extends Popup
   {
      
      public static const GROUP_ID:String = "costumizer";
      
      public static const COSTUMIZER_OPENED:String = "CostumizerOpened";
      
      public static const COSTUME_ACCEPT:String = "CostumeChanged";
      
      public static const INITIAL_PROMPT:String = "SELECT A CHARACTER FROM YOUR CLOSET.";
      
      public static const PROMPT_CONJUNCTION:String = "\nOR\n";
      
      public static const NPC_PROMPT:String = "TARGET A CHARACTER FROM THE SCENE.";
      
      public static const NO_COSTUMES_PROMPT:String = "EITHER PUT SOMETHING INTO YOUR CLOSET OR FIND A POPTROPICAN";
      
      public static const SELECT_NPC:String = "selectCharacter";
      
      private var costumizerDelegate:CostumizerDelegate;
      
      private var _numLoadingChars:uint;
      
      private var _panelsVisible:Boolean;
      
      private var _charGroup:CharacterGroup;
      
      protected var _player:Entity;
      
      private var _model:Entity;
      
      private var _closetModels:Vector.<Entity> = new Vector.<Entity>();
      
      private var _playerGender:String;
      
      private var _costumeLook:LookData;
      
      private var _playerLook:LookData;
      
      protected var _ownedLook:Boolean;
      
      private var _skipNPCCheck:Boolean;
      
      private var _interactionArray:Array = ["over","out","down","click","releaseOutside"];
      
      private var _partSlots:Vector.<Entity>;
      
      private var _partSlotDummies:Vector.<Entity>;
      
      private var _screenNpcNodes:Vector.<CharacterUpdateNode> = new Vector.<CharacterUpdateNode>();
      
      private var _clickableNPCs:Vector.<Entity> = new Vector.<Entity>();
      
      private var _dummyData:CharacterData;
      
      private var _removeLimitedParts:Boolean;
      
      private var _cancelButton:Entity;
      
      private var _acceptButton:Entity;
      
      private var _targetButton:Entity;
      
      private var _partsTrayButton:Entity;
      
      private var _topPanel:UIDrawer;
      
      private var _leftPanel:UIDrawer;
      
      private var _rightPanel:UIDrawer;
      
      private var _partsPanel:UIDrawer;
      
      private const PART_BTN_BUFFER:int = 10;
      
      private const PART_BTN_ASSET:String = "part_btn.swf";
      
      private const BASIC_PARTS:Vector.<String> = new <String>["hair","shirt","pants","mouth"];
      
      private const COSTUME_PARTS:Vector.<String> = new <String>["pack","hair","item","shirt","overshirt","pants","overpants","marks","facial","mouth"];
      
      private const _partTrayOffsets:Vector.<Point> = new <Point>[new Point(10,50),new Point(-10,130),new Point(-10,30),new Point(5,50),new Point(5,50),new Point(5,25),new Point(5,25),new Point(-10,95),new Point(-10,125),new Point(-10,95)];
      
      private const CHAR_SCALE:Number = 1.4;
      
      private const MANNEQUIN_SCALE:Number = 0.5;
      
      public const PLAYER:String = "playerDummy";
      
      public const MODEL:String = "modelDummy";
      
      public const TRAY:String = "trayDummy";
      
      public var onNPCSelected:Signal;
      
      public var onNPCPartSelected:Signal;
      
      public var onPartTraySelected:Signal;
      
      public var allCharsLoaded:Signal;
      
      private const CLOSET_FULL_MESSAGE:String = "Your closet already has 30 looks. A look must be deleted before adding another.";
      
      private const SAVE_FOR_CLOSET:String = "Save your game to save a look in your very own costume closet.";
      
      private const CLOSET_ERROR:String = "Could not access your closet looks, please try again later.";
      
      public function Costumizer(param1:DisplayObjectContainer = null, param2:LookData = null, param3:Boolean = false, param4:Boolean = false, param5:Boolean = true)
      {
         _costumeLook = param2;
         _ownedLook = param3;
         _skipNPCCheck = param4;
         _removeLimitedParts = param5;
         super(param1);
         super.id = "costumizer";
      }
      
      public function get delegate() : CostumizerDelegate
      {
         return costumizerDelegate;
      }
      
      public function set delegate(param1:CostumizerDelegate) : void
      {
         costumizerDelegate = param1;
      }
      
      override public function destroy() : void
      {
         var _loc1_:DrawLimbSystem = super.getSystem(DrawLimbSystem) as DrawLimbSystem;
         _loc1_.redrawnThreshold = 4;
         var _loc2_:SkinSystem = super.getSystem(SkinSystem) as SkinSystem;
         _loc2_.ignoreCameraScale = false;
         super.groupManager.addSystem(new TimelineRigSystem());
         super.destroy();
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "ui/costumizer/";
         super.screenAsset = "costumizer.swf";
         var _loc3_:TransitionData = new TransitionData();
         _loc3_.duration = 0.9;
         _loc3_.startPos = new Point(0,-super.shellApi.viewportHeight);
         _loc3_.endPos = new Point(0,0);
         _loc3_.ease = Bounce.easeOut;
         var _loc2_:TransitionData = _loc3_.duplicateSwitch(Sine.easeIn);
         _loc2_.duration = 0.3;
         this.darkenAlpha = 0.6;
         super.config(_loc3_,_loc2_,false,false,true,false);
         onNPCSelected = new Signal(Entity);
         onNPCPartSelected = new Signal(Entity);
         onPartTraySelected = new Signal(Entity);
         allCharsLoaded = new Signal(Costumizer);
         super.shellApi.track("CostumizerOpened",null,null,"uiEvent");
         _charGroup = super.getGroupById("characterGroup") as CharacterGroup;
         if(_charGroup == null)
         {
            _charGroup = super.addChildGroup(new CharacterGroup()) as CharacterGroup;
         }
         super.init(param1);
         super.load();
      }
      
      override public function loaded() : void
      {
         var _loc4_:MovieClip = null;
         var _loc2_:Sprite = null;
         super.preparePopup();
         DrawLimbSystem(super.getSystem(DrawLimbSystem)).redrawnThreshold = 1;
         super.removeSystemByClass(TimelineRigSystem);
         SkinSystem(super.getSystem(SkinSystem)).ignoreCameraScale = true;
         _loc4_ = this.screen.content;
         _loc4_.panel_L.background.width = _loc4_.panel_R.background.width = _loc4_.panel_R.x = _loc4_.select_message.x = shellApi.viewportWidth / 2;
         _loc4_.panel_L.background.height = _loc4_.panel_R.background.height = _loc4_.panel_Parts.y = shellApi.viewportHeight;
         _loc4_.panel_L.shadow.x = _loc4_.panel_L.character.x = _loc4_.panel_R.shadow.x = _loc4_.panel_R.character.x = _loc4_.panel_R.spotlight.x = shellApi.viewportWidth / 4;
         _loc4_.panel_L.shadow.y = _loc4_.panel_L.character.y = _loc4_.panel_R.shadow.y = _loc4_.panel_R.character.y = shellApi.viewportHeight * 0.9;
         _loc4_.panel_Parts.background.width = shellApi.viewportWidth;
         _loc4_.panel_Top.acceptBtn.x = this.shellApi.viewportWidth * 0.5 + 60;
         _loc4_.panel_Top.cancelBtn.x = this.shellApi.viewportWidth - 55;
         _loc4_.panel_L.target.y = this.shellApi.viewportHeight - 55;
         _loc4_.panel_R.addLook.x = this.shellApi.viewportWidth * 0.5 - 55;
         _loc4_.panel_R.addLook.y = this.shellApi.viewportHeight - 55;
         TextUtils.convertText(_loc4_.select_message.tf,new TextFormat("Billy Serif",24),LanguageManager(shellApi.getManager(LanguageManager)).get("shared.costumizer.selectCharacter","Select A Character"));
         this.convertToBitmap(_loc4_.panel_L.background);
         this.convertToBitmap(_loc4_.panel_R.background);
         this.convertToBitmap(_loc4_.panel_L.shadow);
         this.convertToBitmap(_loc4_.panel_R.shadow);
         this.convertToBitmap(_loc4_.panel_R.spotlight);
         this.convertToBitmap(_loc4_.panel_Parts.background);
         this.convertToBitmap(_loc4_.select_message);
         determineNpcs();
         _playerLook = SkinUtils.getLook(this.shellApi.player,true);
         if(_playerLook == null)
         {
            _playerLook = new LookConverter().lookDataFromPlayerLook(super.shellApi.profileManager.active.look);
         }
         _player = _charGroup.createDummy("playerDummy",_playerLook,"left","human",this.screen.content.panel_R.character,this,onCharLoaded,true,1.4);
         EntityUtils.visible(_player,false,true);
         var _loc3_:Skin = new Skin();
         _loc3_.allowSpecialAbilities = false;
         _player.add(_loc3_);
         _playerGender = _playerLook.getValue("gender");
         _numLoadingChars = _numLoadingChars + 1;
         if(_costumeLook)
         {
            this.setModelLook(_costumeLook);
         }
         _topPanel = new UIDrawer(this,this.screen.content.panel_Top,true,"TopPanel");
         _topPanel.offscreenEdge = 1;
         _topPanel.offscreenY = -(MovieClip(this.screen.content.panel_Top).height + 100);
         _topPanel.onscreenY = 0;
         _leftPanel = new UIDrawer(this,this.screen.content.panel_L,true,"LeftPanel");
         _leftPanel.offscreenEdge = 4;
         _leftPanel.offscreenX = -super.shellApi.viewportWidth / 2;
         _leftPanel.onscreenX = 0;
         _rightPanel = new UIDrawer(this,this.screen.content.panel_R,true,"RightPanel");
         _rightPanel.offscreenEdge = 2;
         _rightPanel.offscreenX = super.shellApi.viewportWidth;
         _rightPanel.onscreenX = super.shellApi.viewportWidth / 2;
         _partsPanel = new UIDrawer(this,this.screen.content.panel_Parts,false,"PartTray");
         _partsPanel.offscreenEdge = 3;
         _partsPanel.offscreenY = super.shellApi.viewportHeight;
         _partsPanel.onscreenY = super.shellApi.viewportHeight - MovieClip(this.screen.content.panel_Parts).height;
         _partsPanel.visible = MovieClip(this.screen.content.panel_Parts).visible = false;
         _partsPanel.exitCallback = hidePartsTray;
         _loc4_ = this.screen.content.panel_Top.cancelBtn;
         this._cancelButton = ButtonCreator.createButtonEntity(_loc4_,this,onCancel,null,null,null,true,true);
         _loc4_ = this.screen.content.panel_Top.acceptBtn;
         this._acceptButton = ButtonCreator.createButtonEntity(_loc4_,this,onAccept,null,null,null,true,true);
         _loc4_ = this.screen.content.panel_L.target;
         if(_screenNpcNodes.length > 0)
         {
            _targetButton = ButtonCreator.createButtonEntity(_loc4_,this,onTargetNpcClicked,null,null,null,true,true);
            _loc2_ = new Sprite();
            this.screen.content.addChildAt(_loc2_,0);
            super.loadCloseButton("topRight",50,50,true,_loc2_);
         }
         else
         {
            _loc4_.parent.removeChild(_loc4_);
         }
         _loc4_ = this.screen.content.panel_L.tray_button;
         _loc4_.x = 55;
         _loc4_.y = this.shellApi.viewportHeight - 150;
         _partsTrayButton = ButtonCreator.createButtonEntity(_loc4_,this,togglePartTray);
         var _loc1_:Sleep = new Sleep();
         _partsTrayButton.add(_loc1_);
         if(_costumeLook == null)
         {
            EntityUtils.visible(_partsTrayButton,false);
            _loc1_.sleeping = true;
         }
         this.setupCloset();
         if(!_costumeLook && _screenNpcNodes.length > 0 && !_skipNPCCheck)
         {
            super.transitionIn = null;
            _topPanel.visible = _leftPanel.visible = _rightPanel.visible = _partsPanel.visible = false;
            _panelsVisible = false;
            super.open();
            targetNpc();
         }
         else
         {
            _panelsVisible = true;
         }
         this.groupReady();
      }
      
      private function setupCloset() : void
      {
         var _loc2_:MovieClip = this.screen.content.panel_R;
         var _loc1_:Boolean = delegate ? delegate.shouldIncludeCloset() : true;
         if(_loc1_)
         {
            _loc2_.closet.x = this.shellApi.viewportWidth * 0.5 - 55;
            _loc2_.closet.y = this.shellApi.viewportHeight - 150;
            ButtonCreator.createButtonEntity(_loc2_.closet,this,openCloset);
            _loc2_.addLook.x = this.shellApi.viewportWidth * 0.5 - 55;
            _loc2_.addLook.y = this.shellApi.viewportHeight - 55;
            ButtonCreator.createButtonEntity(_loc2_.addLook,this,addLookToCloset);
         }
         else
         {
            _loc2_.closet.visible = _loc2_.addLook.visible = false;
         }
      }
      
      public function openCloset(param1:Entity = null) : Closet
      {
         var _loc2_:Closet = new Closet(this.groupContainer);
         _loc2_.closetLookClicked.add(this.closetLookClicked);
         this.addChildGroup(_loc2_);
         return _loc2_;
      }
      
      private function closetLookClicked(param1:LookData) : void
      {
         _partsTrayButton.get(Display).visible = true;
         _ownedLook = true;
         this.setModelLook(param1,true);
         this.unpause(true);
      }
      
      private function checkLimitedParts() : void
      {
         for each(var _loc1_:LookAspectData in this._costumeLook.lookAspects)
         {
            if(String(_loc1_.value).substr(0,8) == "limited_")
            {
               this._costumeLook.removeLookAspect(_loc1_.id,_loc1_.value);
            }
         }
      }
      
      private function setModelLook(param1:LookData, param2:Boolean = false) : void
      {
         var _loc3_:CharacterData = null;
         var _loc4_:Skin = null;
         this._costumeLook = param1.duplicate();
         if(AppConfig.mobile && _removeLimitedParts)
         {
            checkLimitedParts();
         }
         if(_ownedLook)
         {
            this._costumeLook.applyBaseLook(_playerLook);
         }
         this._costumeLook.fillWithEmpty();
         if(!_model || _model.get(Character).variant != this._costumeLook.variant)
         {
            _loc3_ = new CharacterData();
            _loc3_.id = "modelDummy";
            _loc3_.look = this._costumeLook;
            _loc3_.dynamicParts = true;
            _loc3_.scale = 1.4;
            _loc3_.direction = "right";
            _loc3_.event = "default";
            _loc3_.variant = this._costumeLook.variant;
            if(_loc3_.variant == "mannequin")
            {
               _loc3_.type = "portrait";
            }
            else
            {
               _loc3_.type = "dummy";
            }
            this.removeEntity(_model);
            _model = _charGroup.createDummyFromData(_loc3_,this.screen.content.panel_L.character,this,onCharLoaded);
            EntityUtils.visible(_model,false,true);
            _loc4_ = new Skin();
            _loc4_.allowSpecialAbilities = false;
            _model.add(_loc4_);
         }
         else
         {
            SkinUtils.applyLook(_model,this._costumeLook,true,onCharLoaded);
         }
         _numLoadingChars = _numLoadingChars + 1;
      }
      
      private function addLookToCloset(param1:Entity) : void
      {
         var _loc2_:LookData = SkinUtils.getLook(this._player,false);
         if(_loc2_ != null)
         {
            shellApi.saveLookToCloset(_loc2_,onClosetLookSaved,onClosetFull);
         }
         else
         {
            trace("Error :: Costumizer : addLookToCloset was not able to retrive LookDat from given Entity");
         }
      }
      
      private function onClosetFull() : void
      {
         this.createDialogPopup("shared.costumizer.maxLooks","Your closet already has 30 looks. A look must be deleted before adding another.");
      }
      
      private function onClosetLookSaved(param1:PopResponse) : void
      {
         trace("Save Look PopResponse:",param1.data.answer,param1.succeeded,param1.status,param1.error,param1.toString());
         if(param1.status == 36)
         {
            onClosetFull();
         }
         else if(param1.status == 41)
         {
            this.createDialogPopup("shared.costumizer.saveGame","Save your game to save a look in your very own costume closet.");
         }
         else if(param1.status == 22)
         {
            this.createDialogPopup("","Could not access your closet looks, please try again later.");
         }
         else
         {
            this.shellApi.saveGame();
         }
      }
      
      private function createDialogPopup(param1:String, param2:String) : void
      {
         param2 = shellApi.languageManager.get(param1,param2);
         var _loc3_:ConfirmationDialogBox = this.addChildGroup(new ConfirmationDialogBox(1,param2)) as ConfirmationDialogBox;
         _loc3_.darkenBackground = true;
         _loc3_.pauseParent = true;
         _loc3_.init(this.groupContainer);
      }
      
      override protected function handleCloseClicked(... rest) : void
      {
         if(!_topPanel.visible)
         {
            super.transitionOut = null;
            super.handleCloseClicked();
         }
         else
         {
            _topPanel.toggle();
            _leftPanel.toggle();
            _rightPanel.toggle();
         }
      }
      
      private function onOpenComplete() : void
      {
         _partsPanel.visible = true;
      }
      
      private function showPanels(param1:Boolean = true) : void
      {
         if(param1 && !_panelsVisible)
         {
            _topPanel.visible = _leftPanel.visible = _rightPanel.visible = _partsPanel.visible = param1;
            _panelsVisible = param1;
         }
         _topPanel.show(param1);
         _leftPanel.show(param1);
         _rightPanel.show(param1);
      }
      
      private function onCancel(param1:Entity) : void
      {
         super.close();
      }
      
      private function onAccept(param1:Entity) : void
      {
         var _loc2_:LookData = SkinUtils.getLook(_player,false);
         if(shellApi.player.has(Skin))
         {
            SkinUtils.applyLook(shellApi.player,_loc2_);
         }
         super.shellApi.track("CostumeChanged");
         super.shellApi.saveLook(_loc2_);
         if(delegate)
         {
            delegate.playerDidAcceptNewLook();
         }
         super.close();
      }
      
      private function togglePartTray(param1:Entity) : void
      {
         var _loc2_:Button = null;
         if(_costumeLook)
         {
            _loc2_ = param1.get(Button);
            if(!_loc2_.isSelected)
            {
               _partsPanel.visible = true;
            }
            _partsPanel.toggle();
            _loc2_.toggleSelected();
         }
      }
      
      private function hidePartsTray() : void
      {
         _partsPanel.visible = false;
         _partsPanel.show(false);
         Button(_partsTrayButton.get(Button)).isSelected = false;
      }
      
      private function createPartTray() : void
      {
         var _loc4_:Entity = null;
         var _loc7_:LookAspectData = null;
         var _loc6_:Entity = null;
         var _loc5_:int = 0;
         var _loc1_:GridSlot = null;
         _dummyData = new CharacterData();
         _dummyData.type = "portrait";
         _dummyData.variant = "mannequin";
         _dummyData.dynamicParts = false;
         _dummyData.scale = 0.5;
         _dummyData.direction = "right";
         _dummyData.event = "default";
         _partSlots = new Vector.<Entity>(COSTUME_PARTS.length);
         _partSlotDummies = new Vector.<Entity>(COSTUME_PARTS.length);
         var _loc2_:Rig = _model.get(Rig);
         var _loc3_:int = 0;
         _loc5_ = 0;
         for(; _loc5_ < COSTUME_PARTS.length; _loc5_++)
         {
            _loc4_ = new Entity();
            _partSlots[_loc5_] = _loc4_;
            _loc1_ = new GridSlot();
            _loc1_.index = _loc5_;
            _loc1_.id = COSTUME_PARTS[_loc5_];
            _loc4_.add(_loc1_);
            _loc4_.add(new Sleep());
            if(_costumeLook)
            {
               _loc7_ = _costumeLook.getAspect(_loc1_.id);
               if(_loc7_)
               {
                  _loc6_ = _loc2_.getPart(_loc1_.id);
                  if(checkPartValidity(_loc6_))
                  {
                     super.loadFile("part_btn.swf",onPartBtnLoaded,_loc4_,_loc7_,_loc3_);
                     _loc3_++;
                     continue;
                  }
               }
            }
            super.loadFile("part_btn.swf",onPartBtnLoaded,_loc4_);
         }
      }
      
      private function onPartBtnLoaded(param1:MovieClip, param2:Entity, param3:LookAspectData = null, param4:int = -1) : void
      {
         var _loc5_:MovieClip = param1.content;
         ButtonCreator.assignButtonEntity(param2,_loc5_,this,onPartBtnClicked,this.screen.content.panel_Parts.btn_container,null,null,false);
         Spatial(param2.get(Spatial)).y = 10 + _loc5_.height / 2;
         Sleep(param2.get(Sleep)).ignoreOffscreenSleep = true;
         super.addEntity(param2);
         if(param3)
         {
            activatePartButton(param2,param3,param4);
         }
         else
         {
            deactivatePartButton(param2);
         }
      }
      
      private function resetPartTray(param1:Entity) : void
      {
         var _loc5_:Entity = null;
         var _loc8_:LookAspectData = null;
         var _loc2_:GridSlot = null;
         var _loc7_:Entity = null;
         var _loc6_:int = 0;
         var _loc3_:Rig = _model.get(Rig);
         var _loc4_:int = 0;
         _loc6_ = 0;
         for(; _loc6_ < _partSlots.length; _loc6_++)
         {
            _loc5_ = _partSlots[_loc6_];
            _loc2_ = _loc5_.get(GridSlot);
            _loc8_ = _costumeLook.getAspect(_loc2_.id);
            if(_loc8_)
            {
               _loc7_ = _loc3_.getPart(_loc2_.id);
               if(checkPartValidity(_loc7_))
               {
                  activatePartButton(_loc5_,_loc8_,_loc4_);
                  _loc4_++;
                  continue;
               }
            }
            deactivatePartButton(_loc5_);
         }
      }
      
      protected function getPartButtonById(param1:String) : Entity
      {
         var _loc2_:Entity = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _partSlots.length)
         {
            _loc2_ = _partSlots[_loc3_];
            if(GridSlot(_loc2_.get(GridSlot)).id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      private function activatePartButton(param1:Entity, param2:LookAspectData, param3:int) : void
      {
         var _loc5_:CharacterData = null;
         var _loc8_:Number = NaN;
         _loc8_ = 108;
         var _loc4_:GridSlot = param1.get(GridSlot);
         Sleep(param1.get(Sleep)).sleeping = false;
         var _loc7_:Display = param1.get(Display);
         _loc7_.visible = true;
         var _loc9_:LookData = new LookData();
         _loc9_.applyAspect(param2);
         var _loc6_:Entity = _partSlotDummies[_loc4_.index];
         var _loc11_:MovieClip = MovieClip(_loc7_.displayObject).npc_container.empty;
         if(_loc6_ == null)
         {
            _loc5_ = _dummyData.duplicate();
            _loc5_.id = "partDummy" + _loc4_.index;
            _loc5_.look = _loc9_;
            _loc5_.position = _partTrayOffsets[_loc4_.index];
            _loc6_ = _charGroup.createDummyFromData(_loc5_,_loc11_,this);
            _partSlotDummies[_loc4_.index] = _loc6_;
         }
         else
         {
            SkinUtils.applyLook(_loc6_,_loc9_);
            Sleep(_loc6_.get(Sleep)).sleeping = false;
         }
         var _loc12_:Spatial = param1.get(Spatial);
         _loc12_.x = param3 * 108 + (108 + 10) / 2;
         var _loc10_:LookAspectData = SkinUtils.getLookAspect(_player,param2.id);
         if(_loc10_.isEqual(param2))
         {
            Button(param1.get(Button)).isSelected = true;
         }
      }
      
      private function deactivatePartButton(param1:Entity) : void
      {
         var _loc4_:Display = param1.get(Display);
         _loc4_.visible = false;
         var _loc2_:GridSlot = param1.get(GridSlot);
         var _loc3_:Entity = _partSlotDummies[_loc2_.index];
         if(_loc3_ != null)
         {
            Sleep(_loc3_.get(Sleep)).sleeping = true;
         }
         Sleep(param1.get(Sleep)).sleeping = false;
      }
      
      private function onPartBtnClicked(param1:Entity) : void
      {
         var _loc5_:* = null;
         var _loc2_:GridSlot = param1.get(GridSlot);
         var _loc6_:LookAspectData = _costumeLook.getAspect(_loc2_.id);
         var _loc3_:Button = param1.get(Button);
         var _loc4_:Entity = CharUtils.getPart(_player,_loc6_.id);
         if(_loc3_.isSelected)
         {
            if(removePart(_loc4_))
            {
               _loc3_.isSelected = false;
            }
         }
         else
         {
            _loc3_.isSelected = true;
            addPart(_loc6_.id,_loc6_.value);
         }
         onPartTraySelected.dispatch(param1);
      }
      
      private function determineNpcs() : void
      {
         var _loc2_:CharacterUpdateNode = null;
         _screenNpcNodes.length = 0;
         var _loc3_:DisplayObjectContainer = shellApi.screenManager.backgroundContainer;
         var _loc1_:NodeList = this.systemManager.getNodeList(CharacterUpdateNode);
         _loc2_ = _loc1_.head;
         while(_loc2_)
         {
            if(!_loc2_.entity.get(Player))
            {
               if(!(!_loc2_.entity.get(Display).visible || _loc2_.entity.get(Display).alpha == 0))
               {
                  if(_loc2_.character.costumizable)
                  {
                     if(_loc3_.hitTestObject(_loc2_.display.displayObject))
                     {
                        _screenNpcNodes.push(_loc2_);
                     }
                  }
               }
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      private function onTargetNpcClicked(param1:Entity) : void
      {
         targetNpc();
      }
      
      private function targetNpc() : void
      {
         var _loc5_:int = 0;
         var _loc4_:DisplayObject = null;
         var _loc8_:Number = NaN;
         var _loc6_:Rectangle = null;
         var _loc9_:BitmapWrapper = null;
         var _loc11_:Point = null;
         var _loc3_:Entity = null;
         var _loc7_:Interaction = null;
         _leftPanel.toggle();
         _rightPanel.toggle();
         _topPanel.toggle();
         hidePartsTray();
         var _loc10_:Number = Number(CameraSystem(super.getSystem(CameraSystem)).scale);
         var _loc2_:DisplayObjectContainer = this.screen;
         for each(var _loc1_:CharacterUpdateNode in _screenNpcNodes)
         {
            _loc5_ = 4;
            _loc4_ = _loc1_.display.displayObject;
            _loc4_.filters = [new DropShadowFilter(0,0,16777215,1,_loc5_,_loc5_,12,3)];
            _loc8_ = _loc1_.spatial.scale * _loc10_ * 2;
            _loc6_ = _loc4_.getBounds(_loc4_);
            _loc6_.inflate(_loc5_ * 2,_loc5_ * 2);
            _loc9_ = DisplayUtils.convertToBitmapSprite(_loc4_,_loc6_,_loc8_,false,_loc2_);
            super.storeBitmapWrapper(_loc9_);
            _loc2_.setChildIndex(_loc9_.sprite,0);
            _loc9_.sprite.scaleX *= _loc10_;
            _loc9_.sprite.scaleY *= _loc10_;
            _loc4_.filters = null;
            _loc11_ = DisplayUtils.localToLocal(_loc4_,_loc2_);
            _loc9_.sprite.x = _loc11_.x;
            _loc9_.sprite.y = _loc11_.y;
            _loc3_ = EntityUtils.createSpatialEntity(this,_loc9_.sprite);
            _loc7_ = InteractionCreator.addToEntity(_loc3_,["click"]);
            _loc7_.click.addOnce(Command.create(onNpcSelected,_loc1_.entity));
            ToolTipCreator.addUIRollover(_loc3_,"click");
            _clickableNPCs.push(_loc3_);
         }
      }
      
      private function onNpcSelected(param1:Entity, param2:Entity) : void
      {
         while(_clickableNPCs.length > 0)
         {
            this.removeEntity(_clickableNPCs.pop());
         }
         if(!_panelsVisible)
         {
            _topPanel.visible = _leftPanel.visible = _rightPanel.visible = _partsPanel.visible = true;
            _panelsVisible = true;
         }
         _topPanel.toggle();
         _leftPanel.toggle();
         _rightPanel.toggle();
         EntityUtils.visible(_partsTrayButton,true);
         Sleep(_partsTrayButton.get(Sleep)).sleeping = false;
         var _loc4_:LookData = SkinUtils.getLook(param2);
         var _loc3_:Character = param2.get(Character);
         _loc4_.variant = _loc3_.variant;
         _ownedLook = false;
         this.setModelLook(_loc4_);
         AudioUtils.play(this,"effects/cloth_flap_02.mp3");
         onNPCSelected.dispatch(param2);
      }
      
      private function onCharLoaded(param1:Entity) : void
      {
         var _loc5_:String = null;
         var _loc4_:int = 0;
         EntityUtils.getDisplayObject(param1).mouseChildren = true;
         Character(param1.get(Character)).costumizable = false;
         if(param1 == _player)
         {
            _loc5_ = "playerDummy";
         }
         else
         {
            _loc5_ = "modelDummy";
            Timeline(param1.get(Timeline)).nextIndex = 10;
            if(_partSlots == null)
            {
               createPartTray();
            }
            else
            {
               resetPartTray(_model);
            }
         }
         if(param1.get(Npc))
         {
            SkinUtils.setEyeStates(param1,SkinUtils.getSkinPart(param1,"eyeState").permanent);
         }
         var _loc2_:Sleep = param1.get(Sleep);
         _loc2_.sleeping = false;
         var _loc3_:Rig = param1.get(Rig);
         _loc4_ = 0;
         while(_loc4_ < COSTUME_PARTS.length)
         {
            makePartSelectable(_loc5_,_loc3_,COSTUME_PARTS[_loc4_]);
            _loc4_++;
         }
         _numLoadingChars = _numLoadingChars - 1;
         if(_numLoadingChars == 0)
         {
            allCharsLoaded.dispatch(this);
            if(!super.isOpened)
            {
               super.open(onOpenComplete);
            }
         }
         SceneUtil.delay(this,4,Command.create(EntityUtils.visible,param1)).countByUpdate = true;
      }
      
      private function makePartSelectable(param1:String, param2:Rig, param3:String) : void
      {
         var _loc5_:Entity = param2.getPart(param3);
         if(!_loc5_)
         {
            return;
         }
         var _loc4_:SkinPart = _loc5_.get(SkinPart);
         if(_loc4_)
         {
            if(param1 == "playerDummy")
            {
               if(!checkPartEmpty(_loc4_))
               {
                  addInteraction(_loc5_,onPlayerPartClicked);
               }
            }
            else if(checkPartValidity(_loc5_))
            {
               addInteraction(_loc5_,onNpcPartClicked);
            }
            else
            {
               removeInteraction(_loc5_);
            }
         }
      }
      
      private function checkPartValidity(param1:Entity) : Boolean
      {
         var _loc2_:SkinPart = param1.get(SkinPart);
         if(checkPartEmpty(_loc2_))
         {
            return false;
         }
         if(!_ownedLook)
         {
            if(_loc2_.id == "item")
            {
               return false;
            }
         }
         var _loc3_:MetaPart = param1.get(MetaPart);
         if(_loc3_.currentData)
         {
            if(_loc3_.currentData.gender)
            {
               if(_loc3_.currentData.gender != _playerGender)
               {
                  return false;
               }
            }
            if(!_ownedLook && !_loc3_.currentData.costumizable)
            {
               return false;
            }
            return true;
         }
         trace("Error : Costumizer : metaPart for part " + _loc2_.id + " does not have current data.");
         return false;
      }
      
      private function checkPartEmpty(param1:SkinPart) : Boolean
      {
         if(param1.isEmpty || !DataUtils.isValidStringOrNumber(param1.value))
         {
            return true;
         }
         return false;
      }
      
      private function addInteraction(param1:Entity, param2:Function) : void
      {
         var _loc4_:Sprite = Display(param1.get(Display)).wrapDisplayObject();
         var _loc3_:Interaction = InteractionCreator.addToEntity(param1,_interactionArray,_loc4_);
         if(!PlatformUtils.isMobileOS)
         {
            _loc3_.over.add(highlightPartOn);
            _loc3_.out.add(highlightPartOff);
         }
         _loc3_.click.add(param2);
      }
      
      private function removeInteraction(param1:Entity) : void
      {
         var _loc2_:Interaction = param1.get(Interaction);
         if(_loc2_)
         {
            _loc2_.removeAll();
         }
      }
      
      private function refreshInteraction(param1:SkinPart, param2:Entity) : void
      {
         if(param2.has(Interaction))
         {
            InteractionCreator.refresh(param2,Display(param2.get(Display)).container);
            CharUtils.setAnim(_player,Pop);
         }
      }
      
      private function highlightPartOn(param1:Entity) : void
      {
         Display(param1.get(Display)).displayObject.filters = [new GlowFilter(16777215,0.9,12,12,8,1)];
      }
      
      private function highlightPartOff(param1:Entity) : void
      {
         Display(param1.get(Display)).displayObject.filters = null;
      }
      
      private function onPlayerPartClicked(param1:Entity) : void
      {
         var _loc3_:Entity = null;
         var _loc2_:SkinPart = param1.get(SkinPart);
         if(removePart(param1,_loc2_))
         {
            if(_costumeLook)
            {
               _loc3_ = getPartButtonById(_loc2_.id);
               if(_loc3_)
               {
                  Button(_loc3_.get(Button)).isSelected = false;
               }
            }
         }
      }
      
      protected function onNpcPartClicked(param1:Entity) : void
      {
         var _loc2_:SkinPart = param1.get(SkinPart);
         addPart(_loc2_.id,_loc2_.value);
         var _loc3_:Entity = getPartButtonById(_loc2_.id);
         if(_loc3_)
         {
            Button(_loc3_.get(Button)).isSelected = true;
         }
         onNPCPartSelected.dispatch(param1);
      }
      
      private function removePart(param1:Entity, param2:SkinPart = null) : Boolean
      {
         if(!param2)
         {
            param2 = param1.get(SkinPart);
         }
         if(DataUtils.isValidStringOrNumber(param2.permanent))
         {
            if(!param2.isPermanent())
            {
               if(param2.permanent != "empty")
               {
                  SkinUtils.setSkinPart(_player,param2.id,param2.permanent,false,Command.create(refreshInteraction,param1));
                  return true;
               }
            }
         }
         if(BASIC_PARTS.indexOf(param2.id) == -1)
         {
            param2.remove(true);
            CharUtils.setAnim(_player,Pop);
            return true;
         }
         return false;
      }
      
      protected function addPart(param1:String, param2:*) : void
      {
         var _loc3_:Entity = CharUtils.getPart(_player,param1);
         if(!_loc3_.has(Interaction))
         {
            addInteraction(_loc3_,onPlayerPartClicked);
         }
         SkinUtils.setSkinPart(_player,param1,param2,false,Command.create(refreshInteraction,_loc3_));
      }
      
      public function get partsTrayButton() : Entity
      {
         return _partsTrayButton;
      }
      
      public function get acceptButton() : Entity
      {
         return _acceptButton;
      }
      
      public function get cancelButton() : Entity
      {
         return _cancelButton;
      }
   }
}

