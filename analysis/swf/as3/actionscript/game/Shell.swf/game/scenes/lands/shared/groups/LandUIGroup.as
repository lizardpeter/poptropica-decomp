package game.scenes.lands.shared.groups
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.group.Group;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.character.CharacterMovement;
   import game.components.entity.character.Skin;
   import game.components.motion.TargetSpatial;
   import game.components.timeline.Timeline;
   import game.components.ui.Cursor;
   import game.components.ui.FloatingToolTip;
   import game.components.ui.ToolTip;
   import game.components.ui.ToolTipActive;
   import game.data.animation.entity.character.Salute;
   import game.data.animation.entity.character.SledgeHammer;
   import game.scene.template.AudioGroup;
   import game.scene.template.CameraGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.ObjectIconPair;
   import game.scenes.lands.shared.classes.SharedTipTarget;
   import game.scenes.lands.shared.classes.SuperJump;
   import game.scenes.lands.shared.classes.TypeSelector;
   import game.scenes.lands.shared.components.Disintegrate;
   import game.scenes.lands.shared.components.FocusTileComponent;
   import game.scenes.lands.shared.components.InputManager;
   import game.scenes.lands.shared.components.LandEditContext;
   import game.scenes.lands.shared.components.LandHiliteComponent;
   import game.scenes.lands.shared.components.SharedToolTip;
   import game.scenes.lands.shared.components.ThrowHammer;
   import game.scenes.lands.shared.components.TileBlaster;
   import game.scenes.lands.shared.systems.AvalancheSystem;
   import game.scenes.lands.shared.systems.BlastTileSystem;
   import game.scenes.lands.shared.systems.DisintegrateSystem;
   import game.scenes.lands.shared.systems.SharedToolTipSystem;
   import game.scenes.lands.shared.systems.ThrowHammerSystem;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.classes.LandAssetLoader;
   import game.scenes.lands.shared.tileLib.tileTypes.ClipTileType;
   import game.scenes.lands.shared.ui.LandMenu;
   import game.scenes.lands.shared.ui.QuickBar;
   import game.scenes.lands.shared.ui.ScrollControl;
   import game.scenes.lands.shared.ui.panes.DialogPane;
   import game.scenes.lands.shared.ui.panes.LandModeMenu;
   import game.scenes.lands.shared.ui.panes.LandPane;
   import game.scenes.lands.shared.ui.panes.LandStatusPane;
   import game.scenes.lands.shared.ui.panes.LevelUpPane;
   import game.scenes.lands.shared.ui.panes.LosePane;
   import game.scenes.lands.shared.ui.panes.TemplatePane;
   import game.scenes.lands.shared.util.LandUtils;
   import game.scenes.virusHunter.condoInterior.systems.SimpleUpdateSystem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.MotionUtils;
   import game.util.SkinUtils;
   import org.osflash.signals.Signal;
   
   public class LandUIGroup extends Group
   {
      
      private const CAMPAIGN_ITEM:String = "";
      
      private var ZOOM_IN_SCALE:Number = 2;
      
      private var ZOOM_BASE_SCALE:Number = 1;
      
      private var ZOOM_OUT_SCALE:Number;
      
      private var _landGroup:LandGroup;
      
      private var _uiMode:uint;
      
      public var onUIModeChanged:Signal;
      
      private var levelUpPane:LevelUpPane;
      
      private var dialogPane:DialogPane;
      
      private var losePane:LosePane;
      
      private var hintArrow:MovieClip;
      
      private var instructionPane:MovieClip;
      
      private var helpfulHint:MovieClip;
      
      private var modeMenu:LandModeMenu;
      
      protected var landMenu:LandMenu;
      
      private var activePane:LandPane;
      
      private var btnToggleMenu:MovieClip;
      
      private var templatePane:TemplatePane;
      
      private var _lockBitmap:BitmapData;
      
      private var _loadingBitmap:BitmapData;
      
      private var _gameData:LandGameData;
      
      private var _inputManager:InputManager;
      
      private var editingEnabled:Boolean;
      
      private var allowedModes:uint;
      
      private var editContext:LandEditContext;
      
      private var hiliteComponent:LandHiliteComponent;
      
      private var focus:FocusTileComponent;
      
      private var statusPane:LandStatusPane;
      
      private var _toolTipEntity:Entity;
      
      public var sharedTip:SharedToolTip;
      
      private var scrollControl:ScrollControl;
      
      protected var uiClip:MovieClip;
      
      public function LandUIGroup(landGroup:LandGroup, scene:PlatformerGameScene)
      {
         super();
         this.allowedModes = 4294967295;
         this._landGroup = landGroup;
         this.onUIModeChanged = new Signal(uint);
      }
      
      public function get landGroup() : LandGroup
      {
         return this._landGroup;
      }
      
      public function get uiMode() : uint
      {
         return this._uiMode;
      }
      
      public function set uiMode(mode:uint) : void
      {
         if(mode == this._uiMode || (mode & this.allowedModes) == 0)
         {
            return;
         }
         if(this.templatePane.visible == true && mode != 8)
         {
            this.templatePane.hide();
         }
         this.hintArrow.visible = false;
         this._uiMode = mode;
         if(mode == 2)
         {
            this.beginMiningMode();
         }
         else if(mode == 4)
         {
            this.beginEditMode();
         }
         else if(mode == 8)
         {
            this.beginTemplateMode();
         }
         else if(mode & 0x20)
         {
            if(mode & 2)
            {
               this.beginMiningMode();
            }
            else if(mode & 4)
            {
               this.beginEditMode();
            }
            else
            {
               this.beginPlayMode();
            }
         }
         else
         {
            this.beginPlayMode();
         }
         this.onUIModeChanged.dispatch(mode);
      }
      
      public function getModeMenu() : LandModeMenu
      {
         return this.modeMenu;
      }
      
      public function getLandMenu() : LandMenu
      {
         return this.landMenu;
      }
      
      public function get lockBitmap() : BitmapData
      {
         return this._lockBitmap;
      }
      
      public function get loadingBitmap() : BitmapData
      {
         return this._loadingBitmap;
      }
      
      public function get gameData() : LandGameData
      {
         return this._gameData;
      }
      
      public function get assetLoader() : LandAssetLoader
      {
         return this.landGroup.assetLoader;
      }
      
      public function get inputManager() : InputManager
      {
         return this._inputManager;
      }
      
      public function getEditContext() : LandEditContext
      {
         return this.editContext;
      }
      
      public function getHiliteComponent() : LandHiliteComponent
      {
         return this.hiliteComponent;
      }
      
      public function getStatusPane() : LandStatusPane
      {
         return this.statusPane;
      }
      
      public function get toolTipEntity() : Entity
      {
         return this._toolTipEntity;
      }
      
      public function getScrollControl() : ScrollControl
      {
         return this.scrollControl;
      }
      
      public function getUIClip() : MovieClip
      {
         return this.uiClip;
      }
      
      public function get curScene() : PlatformerGameScene
      {
         return this.landGroup.curScene;
      }
      
      public function init(gameData:LandGameData, ui_clip:String) : void
      {
         if(this.getSystem(SimpleUpdateSystem) == null)
         {
            this.addSystem(new SimpleUpdateSystem(),2);
         }
         this._gameData = gameData;
         gameData.progress.onLevelUp.add(this.onLevelUp);
         this.ZOOM_OUT_SCALE = this.shellApi.viewportWidth / this.curScene.sceneData.bounds.width;
         this.createEditEntity();
         this.shellApi.loadFile(this.landGroup.sharedAssetURL + ui_clip,this.onAssetsLoaded);
      }
      
      public function showPoptaniumWarning() : void
      {
         var warning:MovieClip = this.uiClip.poptaniumWarning;
         warning.play();
         warning.visible = true;
         this.inputManager.addEventListener(warning,"enterFrame",this.checkHideWarning);
         var url:String = "effects/alarm_04.mp3";
         var audio:Audio = this.landGroup.gameEntity.get(Audio) as Audio;
         if(!audio.isPlaying(url))
         {
            audio.play(url);
         }
      }
      
      private function checkHideWarning(e:Event) : void
      {
         var warning:MovieClip = e.target as MovieClip;
         if(warning.currentFrame == warning.totalFrames)
         {
            this.inputManager.removeEventListener(warning,"enterFrame",this.checkHideWarning);
            warning.gotoAndStop(1);
            warning.visible = false;
         }
      }
      
      private function onLevelUp(newLevel:int, unlocked:Vector.<ObjectIconPair>) : void
      {
         super.shellApi.track("LevelUp",newLevel,null,"Realms");
         this.levelUpPane.showLevelUp(newLevel,unlocked);
         if((newLevel == 5 || newLevel == 10 || newLevel == 15) && this._uiMode & 2)
         {
            this.landMenu.updateMenuBar(this._uiMode);
         }
      }
      
      private function showMaterialHint(newMode:int) : void
      {
         this.hintArrow.x = this.landMenu.pane.x + this.landMenu.getMaterialsBtn().x;
         this.hintArrow.visible = true;
      }
      
      private function onAssetsLoaded(uiClip:MovieClip) : void
      {
         this.uiClip = uiClip;
         this.uiClip.mouseEnabled = false;
         this.initSurveyButton();
         var warning:MovieClip = uiClip.poptaniumWarning;
         warning.mouseChildren = warning.mouseEnabled = false;
         warning.gotoAndStop(1);
         warning.visible = false;
         this.hintArrow = this.uiClip.arrowHint;
         this.hintArrow.visible = this.hintArrow.mouseChildren = this.hintArrow.mouseEnabled = false;
         this.initInstructionPane();
         this.initHelpfulHint();
         this.curScene.overlayContainer.addChildAt(uiClip,0);
         this.initUIBitmaps();
         this.initUIPanes();
         this.initLandMenu();
         this.createTemplatePane();
         this.scrollControl = new ScrollControl(uiClip,this);
         this.uiMode = 1;
         if(super.shellApi.checkItemEvent("hammer"))
         {
            this.enableEditing();
         }
         else
         {
            this.disableEditing();
         }
         this.landGroup.gameEntity.sleeping = false;
         super.groupReady();
      }
      
      private function initSurveyButton() : void
      {
         var btn:MovieClip = this.uiClip.btnSurvey;
         this.uiClip.removeChild(btn);
      }
      
      public function hasEditGrid() : Boolean
      {
         return this.hiliteComponent.tileGrid.visible == true;
      }
      
      public function showEditGrid() : void
      {
         this.hiliteComponent.tileGrid.visible = true;
      }
      
      public function hideEditGrid() : void
      {
         this.hiliteComponent.tileGrid.visible = false;
      }
      
      private function initInstructionPane() : void
      {
         this.instructionPane = this.uiClip.instructionPane;
         if(this.shellApi.checkEvent("saw_instructions"))
         {
            this.instructionPane.visible = false;
         }
         else if(super.shellApi.checkItemEvent("hammer"))
         {
            this.showInstructionPane();
         }
         else
         {
            this.instructionPane.visible = false;
         }
      }
      
      private function hideInstructionPane() : void
      {
         this.instructionPane.mouseEnabled = false;
         this.inputManager.removeListeners(this.instructionPane);
         this.sharedTip.removeToolTip(this.instructionPane);
         this.instructionPane.visible = false;
      }
      
      private function showInstructionPane() : void
      {
         this.instructionPane.mouseEnabled = true;
         LandUtils.makeUIBtn(this.instructionPane,this,this.onInstructionPaneClicked);
         this.sharedTip.addClipTip(this.instructionPane,"click");
         this.instructionPane.visible = true;
         this.shellApi.completeEvent("saw_instructions");
      }
      
      private function initHelpfulHint() : void
      {
         this.helpfulHint = this.uiClip.helpfulHint;
         this.helpfulHint.visible = false;
         this.helpfulHint.stop();
      }
      
      public function hideHelpfulHint() : void
      {
         if(this.helpfulHint.visible)
         {
            this.helpfulHint.mouseEnabled = false;
            this.inputManager.removeListeners(this.helpfulHint);
            this.sharedTip.removeToolTip(this.helpfulHint);
            this.helpfulHint.visible = false;
         }
      }
      
      public function showHelpfulHint(frameNum:uint) : void
      {
         this.helpfulHint.mouseEnabled = true;
         LandUtils.makeUIBtn(this.helpfulHint,this,this.onHelpfulHintClicked);
         this.sharedTip.addClipTip(this.helpfulHint,"click");
         this.helpfulHint.gotoAndStop(frameNum);
         this.helpfulHint.visible = true;
         if(frameNum == 1)
         {
            this.showCreateHint();
         }
         else if(frameNum == 2)
         {
            this.showMaterialHint(4);
         }
         else if(frameNum == 3)
         {
            if(!this.shellApi.checkEvent("got_realms_hint"))
            {
               this.showRealmsHint();
            }
         }
      }
      
      private function initUIPanes() : void
      {
         this.statusPane = new LandStatusPane(this,this.uiClip.statusPane,this._gameData.inventory,this._gameData.progress);
         this.levelUpPane = new LevelUpPane(this.uiClip.levelUpPane,this);
         this.losePane = new LosePane(this.uiClip.losePane,this);
         this.dialogPane = new DialogPane(this.uiClip.dialogPane,this);
         this.modeMenu = new LandModeMenu(this.uiClip.modeMenu,this);
         this.btnToggleMenu = this.uiClip.btnToggleMenu;
         this.btnToggleMenu.gotoAndStop(1);
         LandUtils.makeUIBtn(this.btnToggleMenu,this,this.onToggleMenuClicked);
         this.sharedTip.addClipTip(btnToggleMenu,"click");
         LandUtils.makeUIBtn(this.uiClip.statusPane,this,this.onInstructionPaneClicked);
         this.sharedTip.addClipTip(this.uiClip.statusPane,"click");
      }
      
      public function showLosePane(onClosed:Function = null) : void
      {
         if((this.uiMode & 1 + 2) == 0)
         {
            this.uiMode = 1;
         }
         this.losePane.showLose(onClosed);
      }
      
      public function showDialog(dialogText:String) : void
      {
         this.dialogPane.showMessage(dialogText);
      }
      
      private function createTemplatePane() : void
      {
         if(this.uiClip.templatePane)
         {
            this.templatePane = new TemplatePane(this.uiClip.templatePane,this);
         }
      }
      
      public function isPainting() : Boolean
      {
         return this.editContext.isPainting;
      }
      
      public function setCurLayer(layerName:String) : void
      {
         var layerEntity:Entity = null;
         var display:Display = null;
         if(layerName == "background")
         {
            layerEntity = this.curScene.getEntityById(layerName);
            display = layerEntity.get(Display) as Display;
            display.displayObject.addChild(this.hiliteComponent.tileGrid);
            this.editContext.setCurLayer(this.gameData.getBGLayer());
         }
         else
         {
            this.curScene.hitContainer.addChild(this.hiliteComponent.tileGrid);
            this.editContext.setCurLayer(this.gameData.getFGLayer());
         }
      }
      
      public function enableEditing() : void
      {
         this.inputManager.addEventListener(this.uiClip.stage,"keyDown",this.onKeyDown);
         this.editingEnabled = true;
         this.modeMenu.show();
         this.landMenu.visible = true;
         this.btnToggleMenu.visible = true;
      }
      
      public function disableEditing() : void
      {
         this.editingEnabled = false;
         this.modeMenu.hide();
         this.landMenu.visible = false;
         this.btnToggleMenu.visible = false;
      }
      
      public function setPublicMode() : void
      {
         this.allowedModes = 1;
         this.modeMenu.setPublicMode();
         if((this._uiMode & this.allowedModes) == 0)
         {
            this.uiMode = 1;
         }
      }
      
      public function setPrivateMode() : void
      {
         this.modeMenu.setPrivateMode();
         this.allowedModes = 4294967295;
      }
      
      public function showHammerHint() : void
      {
         this.hintArrow.visible = true;
         if(this.instructionPane != null)
         {
            this.showInstructionPane();
         }
      }
      
      public function showCreateHint() : void
      {
         if(this.gameData.inventory.getResourceCount("experience") == 0)
         {
            this.hintArrow.visible = true;
            this.hintArrow.x = 186;
         }
      }
      
      public function showRealmsHint() : void
      {
         this.hintArrow.visible = true;
         this.hintArrow.x = 37;
      }
      
      public function selectCurType() : void
      {
         var sel:TypeSelector = this.landMenu.getQuickBar().getCurrentSelection();
         if(sel == null)
         {
            this.focus.enabled = false;
            this.hiliteComponent.tileGrid.visible = false;
            this.hiliteComponent.hiliteBox.visible = false;
            this.editContext.curEditMode = 1;
            return;
         }
         this.hiliteComponent.tileGrid.visible = true;
         this.hiliteComponent.hiliteBox.visible = true;
         this.selectTileType(sel,this.landMenu.getQuickBar().isFlipped());
      }
      
      public function selectTileType(sel:TypeSelector, flipTile:Boolean = false) : void
      {
         var nextMode:int = 0;
         if(this.editContext.curTileType == null)
         {
            this.hiliteComponent.tileGrid.visible = true;
            this.hiliteComponent.hiliteBox.visible = true;
         }
         this.focus.enabled = true;
         if(sel.tileType is ClipTileType)
         {
            nextMode = 16;
         }
         else
         {
            nextMode = 4;
         }
         this.editContext.flipped = flipTile;
         var tmap:TileMap = this.editContext.curLayer.getMapWithSet(sel.tileSet);
         if(!tmap)
         {
            return;
         }
         if(tmap != this.editContext.curTileMap)
         {
            this.editContext.setCurTileMap(tmap);
            this.hiliteComponent.redrawGrid(this.editContext.curTileSize,tmap.rows,tmap.cols);
            if(nextMode == 4)
            {
               this.hiliteComponent.setBrushSize(this.editContext.getCurBrushSize());
            }
         }
         this.editContext.curTileType = sel.tileType;
         this.editContext.curEditMode = nextMode;
      }
      
      public function setLargeBrush(useLarge:Boolean) : void
      {
         if(this.editContext.useLargeBrush == useLarge)
         {
            return;
         }
         this.editContext.useLargeBrush = useLarge;
         if(this.editContext.curEditMode == 4)
         {
            this.hiliteComponent.setBrushSize(this.editContext.getCurBrushSize());
         }
      }
      
      private function beginPlayMode() : void
      {
         this.focus.enabled = true;
         this.editContext.curEditMode = 1;
         this.editContext.setCurLayer(this._gameData.getFGLayer());
         var player:Entity = this.landGroup.getPlayer();
         CharUtils.lockControls(player,false,false);
         this.scrollControl.hide();
         SkinUtils.getSkinPart(player,"item").revertValue();
         super.shellApi.camera.target = player.get(Spatial);
         Cursor(super.shellApi.inputEntity.get(Cursor)).defaultType = "navigationArrow";
         this.hiliteComponent.tileGrid.visible = false;
         this.hiliteComponent.hiliteBox.visible = false;
      }
      
      private function beginTemplateMode() : void
      {
         this.hiliteComponent.tileGrid.visible = this.hiliteComponent.hiliteBox.visible = true;
         CharUtils.lockControls(this.landGroup.getPlayer(),true,true);
         this.scrollControl.hide();
         var sp:Spatial = this.scrollControl.getScrollSpatial();
         var camView:Rectangle = super.shellApi.camera.viewport;
         if(camView)
         {
            sp.x = camView.x + camView.width / 2;
            sp.y = camView.y + camView.height / 2;
         }
         super.shellApi.camera.target = sp;
         this.focus.enabled = false;
         this.editContext.curEditMode = 8;
         this.hiliteComponent.setHiliteColor(15597568);
         this.hiliteComponent.autoUpdate = false;
         Cursor(super.shellApi.inputEntity.get(Cursor)).defaultType = "target";
         this.templatePane.show();
      }
      
      private function beginMiningMode() : void
      {
         this.landMenu.pickSelectedLayer();
         this.hiliteComponent.tileGrid.visible = false;
         this.hiliteComponent.hiliteBox.visible = true;
         var player:Entity = this.landGroup.getPlayer();
         CharUtils.lockControls(player,false,false);
         SkinUtils.setSkinPart(player,"item","land_hammer",false);
         this.scrollControl.hide();
         this.editContext.curEditMode = 2;
         this.focus.enabled = true;
         this.hiliteComponent.hiliteColor = 15597568;
         this.hiliteComponent.hiliteRect.width = this.hiliteComponent.hiliteRect.height = this.editContext.curTileSize;
         this.hiliteComponent.redrawHilite();
         this.hiliteComponent.autoUpdate = true;
         super.shellApi.camera.target = player.get(Spatial);
         Cursor(super.shellApi.inputEntity.get(Cursor)).defaultType = "navigationArrow";
      }
      
      private function beginEditMode() : void
      {
         var ps:Spatial = null;
         if(this.gameData.inventory.getResourceCount("experience") == 0)
         {
            this.showMaterialHint(4);
         }
         this.scrollControl.show();
         var player:Entity = this.landGroup.getPlayer();
         CharUtils.lockControls(player,true,true);
         SkinUtils.setSkinPart(player,"item","land_hammer",false);
         var sp:Spatial = this.scrollControl.getScrollSpatial();
         if(super.shellApi.camera.target != sp)
         {
            ps = player.get(Spatial);
            sp.x = ps.x;
            sp.y = ps.y;
            super.shellApi.camera.target = sp;
         }
         this.landMenu.pickSelectedLayer();
         if(this.landMenu.getQuickBar().isEmpty())
         {
            this.landMenu.showMaterialPane();
         }
         else
         {
            this.selectCurType();
         }
         this.focus.enabled = true;
         this.hiliteComponent.setHiliteColor(16777215);
         this.hiliteComponent.autoUpdate = true;
         Cursor(super.shellApi.inputEntity.get(Cursor)).defaultType = "target";
      }
      
      public function onToggleMenuClicked(e:MouseEvent) : void
      {
         if(this.btnToggleMenu.currentFrame == 1)
         {
            this.btnToggleMenu.nextFrame();
         }
         else
         {
            this.btnToggleMenu.prevFrame();
         }
         this.landMenu.toggleSlider();
      }
      
      public function onInstructionPaneClicked(e:MouseEvent) : void
      {
         if(this.instructionPane.visible || !super.shellApi.checkItemEvent("hammer"))
         {
            this.hideInstructionPane();
         }
         else
         {
            this.showInstructionPane();
         }
      }
      
      public function onHelpfulHintClicked(e:MouseEvent) : void
      {
         this.hideHelpfulHint();
      }
      
      protected function initLandMenu() : void
      {
         this.landMenu = new LandMenu(this.uiClip.landMenu);
         this.landMenu.init(this,this._gameData,this.uiClip);
      }
      
      private function createEditEntity() : void
      {
         var gameEntity:Entity = this.landGroup.gameEntity;
         gameEntity.sleeping = true;
         var grp:AudioGroup = this.getGroupById("audioGroup") as AudioGroup;
         grp.addAudioToEntity(gameEntity,"lightningStrike");
         grp.addAudioToEntity(gameEntity,"landEditor");
         gameEntity.add(new TileBlaster(),TileBlaster);
         this.editContext = new LandEditContext();
         this.editContext.curEditMode = 1;
         gameEntity.add(this.editContext,LandEditContext);
         this.hiliteComponent = new LandHiliteComponent(this.curScene.hitContainer,this._gameData.mapOffsetX);
         gameEntity.add(this.hiliteComponent,LandHiliteComponent);
         this.focus = new FocusTileComponent();
         gameEntity.add(this.focus,FocusTileComponent);
         this._inputManager = new InputManager();
         this.sharedTip = new SharedToolTip();
         this._toolTipEntity = new Entity().add(new Display(),Display).add(new Spatial(),Spatial).add(new ToolTip(),ToolTip).add(this._inputManager,InputManager).add(new FloatingToolTip(),FloatingToolTip).add(new Tween(),Tween).add(new ToolTipActive(),ToolTipActive).add(this.sharedTip,SharedToolTip);
         this.addSystem(new SharedToolTipSystem(),2);
         this.addEntity(this._toolTipEntity);
      }
      
      public function zoomOut() : void
      {
         (this.getGroupById("cameraGroup") as CameraGroup).zoomTarget = this.ZOOM_OUT_SCALE;
      }
      
      public function zoomIn() : void
      {
         (this.getGroupById("cameraGroup") as CameraGroup).zoomTarget = this.ZOOM_IN_SCALE;
      }
      
      public function zoomBase() : void
      {
         (this.getGroupById("cameraGroup") as CameraGroup).zoomTarget = this.ZOOM_BASE_SCALE;
      }
      
      protected function onKeyDown(e:KeyboardEvent) : void
      {
         var cameraGroup:CameraGroup = null;
         var avalanche:AvalancheSystem = null;
         var sp:Spatial = null;
         if(e.target != this.uiClip.stage)
         {
            return;
         }
         var key:uint = e.keyCode;
         if(key == 187)
         {
            cameraGroup = this.getGroupById("cameraGroup") as CameraGroup;
            if(cameraGroup.zoomTarget == this.ZOOM_OUT_SCALE)
            {
               cameraGroup.zoomTarget = this.ZOOM_BASE_SCALE;
            }
            else
            {
               cameraGroup.zoomTarget = this.ZOOM_IN_SCALE;
            }
         }
         else if(key == 189)
         {
            cameraGroup = this.getGroupById("cameraGroup") as CameraGroup;
            if(cameraGroup.zoomTarget == this.ZOOM_IN_SCALE)
            {
               cameraGroup.zoomTarget = this.ZOOM_BASE_SCALE;
            }
            else
            {
               cameraGroup.zoomTarget = this.ZOOM_OUT_SCALE;
            }
         }
         else if(key == 9 && this.editingEnabled)
         {
            if(this.allowedModes & 4)
            {
               this.landMenu.toggleMaterialPane();
               this.uiMode = 4;
            }
         }
         else if(key == 49 && this.editingEnabled)
         {
            this.uiMode = 1;
         }
         else if(key == 50 && this.editingEnabled)
         {
            this.uiMode = 2;
         }
         else if(key == 51 && this.editingEnabled)
         {
            this.uiMode = 4;
         }
         else if(key == 70 && this._gameData.inventory.getResourceCount("experience") > 200)
         {
            avalanche = this._landGroup.getSystem(AvalancheSystem) as AvalancheSystem;
            if(avalanche == null)
            {
               avalanche = new AvalancheSystem(this.landGroup);
               this.landGroup.addSystem(avalanche,2);
            }
            sp = this.landGroup.getPlayer().get(Spatial) as Spatial;
            avalanche.beginAvalanche(sp.x,sp.y - 500);
         }
         else if(key == 83)
         {
            this.landGroup.snapshot();
         }
         else if(key == 84)
         {
            if(this.templatePane.isVisible())
            {
               this.templatePane.hide();
            }
            else
            {
               this.uiMode = 8;
            }
         }
         else if(key == 52)
         {
            if(this.gameData.progress.hasHammerPound())
            {
               this.doHammerSmash();
            }
         }
         else if(key == 53)
         {
            if(this.gameData.progress.hasHammerang())
            {
               this.doHammerang();
            }
         }
         else if(key == 54)
         {
            if(this.gameData.progress.hasSuperJump())
            {
               this.doHammerJump();
            }
         }
         else if(AppConfig.debug)
         {
            if(key == 71)
            {
               this.landGroup.getPoptanium(50);
            }
            else if(key == 72)
            {
               this.landGroup.getExperience(50);
            }
            else if(key == 86)
            {
               this.landGroup.saveDataToDisk();
            }
            else if(key == 76)
            {
               this.landGroup.loadWorldFromDisk();
            }
            else if(key == 67)
            {
               this.gameData.clock.advanceTime();
            }
         }
      }
      
      public function doHammerJump() : void
      {
         var player:Entity = this.landGroup.getPlayer();
         if((this.uiMode & (2 | 1)) == 0)
         {
            return;
         }
         var movement:CharacterMovement = player.get(CharacterMovement) as CharacterMovement;
         if(movement == null || movement.state == "air" || movement.state == "climb" || movement.state == "dive")
         {
            return;
         }
         CharUtils.setAnim(player,SuperJump,false);
      }
      
      public function doHammerang() : void
      {
         if(this.uiMode != 2)
         {
            return;
         }
         var player:Entity = this.landGroup.getPlayer();
         var movement:CharacterMovement = player.get(CharacterMovement) as CharacterMovement;
         if(movement == null || movement.state == "air" || movement.state == "climb" || movement.state == "dive")
         {
            return;
         }
         var item:Entity = (player.get(Skin) as Skin).getSkinPartEntity("item");
         if(item == null)
         {
            return;
         }
         var itemSpatial:Spatial = item.get(Spatial) as Spatial;
         if(itemSpatial == null)
         {
            return;
         }
         var display:Display = item.get(Display);
         if(display == null || display.visible == false)
         {
            return;
         }
         MotionUtils.zeroMotion(player);
         CharUtils.setAnim(player,Salute);
         this.shellApi.loadFile(this.landGroup.sharedAssetURL + "hammer.swf",this.hammerLoaded);
      }
      
      private function hammerLoaded(clip:MovieClip) : void
      {
         var player:Entity = this.landGroup.getPlayer();
         this.landGroup.curScene.hitContainer.addChild(clip);
         var item:Entity = (player.get(Skin) as Skin).getSkinPartEntity("item");
         if(item == null)
         {
            return;
         }
         var itemDisplay:Display = item.get(Display);
         if(itemDisplay == null)
         {
            return;
         }
         if(itemDisplay.visible == false)
         {
            return;
         }
         itemDisplay.visible = false;
         super.shellApi.track("Hammerang",null,null,"Realms");
         var p:Point = new Point(0,0);
         p = (itemDisplay.displayObject as DisplayObjectContainer).localToGlobal(p);
         p = this.curScene.hitContainer.globalToLocal(p);
         var playerSpatial:Spatial = player.get(Spatial);
         var hammerMotion:Motion = new Motion();
         if(playerSpatial.scaleX < 0)
         {
            hammerMotion.rotationVelocity = 500;
            hammerMotion.velocity.x = 800;
         }
         else
         {
            hammerMotion.rotationVelocity = -500;
            hammerMotion.velocity.x = -800;
         }
         var hammer:Entity = new Entity().add(hammerMotion,Motion).add(new Spatial(p.x,p.y),Spatial).add(new TargetSpatial(playerSpatial),TargetSpatial).add(new ThrowHammer(this.onHammerReturn),ThrowHammer).add(new Display(clip),Display).add(new Disintegrate(),Disintegrate);
         if(!this.getSystem(DisintegrateSystem))
         {
            this.landGroup.addSystem(new DisintegrateSystem(),2);
         }
         if(!this.getSystem(ThrowHammerSystem))
         {
            this.landGroup.addSystem(new ThrowHammerSystem(),15);
         }
         this.landGroup.addEntity(hammer);
         AudioUtils.play(this.landGroup,"effects/whoosh_05.mp3",1,false,"effects");
      }
      
      private function onHammerReturn(hammer:Entity) : void
      {
         var item:Entity = (this.landGroup.getPlayer().get(Skin) as Skin).getSkinPartEntity("item");
         if(item == null)
         {
            return;
         }
         var itemDisplay:Display = item.get(Display);
         if(itemDisplay == null)
         {
            return;
         }
         itemDisplay.visible = true;
         this.landGroup.removeEntity(hammer,true);
      }
      
      public function doHammerSmash() : void
      {
         if(this.uiMode != 2)
         {
            return;
         }
         var player:Entity = this.landGroup.getPlayer();
         var movement:CharacterMovement = player.get(CharacterMovement) as CharacterMovement;
         if(movement == null || movement.state == "air" || movement.state == "climb" || movement.state == "dive")
         {
            return;
         }
         super.shellApi.track("GroundPound",null,null,"Realms");
         CharUtils.setAnim(player,SledgeHammer);
         var tl:Timeline = CharUtils.getTimeline(player);
         tl.handleLabel("trigger",this.doHammerImpact);
         MotionUtils.zeroMotion(player);
      }
      
      private function doHammerImpact() : void
      {
         var player:Entity = this.landGroup.getPlayer();
         var item:Entity = (player.get(Skin) as Skin).getSkinPartEntity("item");
         if(item == null)
         {
            return;
         }
         var itemSpatial:Spatial = item.get(Spatial) as Spatial;
         if(itemSpatial == null)
         {
            return;
         }
         var display:Display = item.get(Display);
         if(display == null || display.visible == false)
         {
            return;
         }
         var p:Point = new Point(-55,28);
         p = (display.displayObject as DisplayObjectContainer).localToGlobal(p);
         p = this.curScene.hitContainer.globalToLocal(p);
         var blastSys:BlastTileSystem = this.getSystem(BlastTileSystem) as BlastTileSystem;
         blastSys.blastSemiCircle(this.gameData.getFGLayer(),p.x,p.y + 64,128);
         AudioUtils.play(this.landGroup,"effects/smash_02.mp3",1,false,"effects");
      }
      
      public function reset() : void
      {
         this.uiMode = 1;
         this.landMenu.reset();
         this.editContext.curTileType = null;
         this.focus.tile = null;
         this.focus.type = null;
      }
      
      public function hideHintArrow() : void
      {
         this.hintArrow.visible = false;
         this.hideHelpfulHint();
      }
      
      public function makeButton(btn:DisplayObjectContainer, func:Function, rollOver:int = 0, rollOverText:String = null) : void
      {
         var mc:MovieClip = null;
         this.inputManager.addEventListener(btn,"click",func);
         var tipTarget:SharedTipTarget = this.sharedTip.addClipTip(btn,"click",rollOverText);
         if(btn is MovieClip)
         {
            btn.mouseChildren = false;
            mc = btn as MovieClip;
            mc.gotoAndStop(1);
            if(mc.hilite)
            {
               mc.hilite.mouseEnabled = false;
               mc.hilite.visible = false;
            }
         }
         if(rollOver != 0)
         {
            tipTarget.rollOverFrame = rollOver;
         }
      }
      
      private function initUIBitmaps() : void
      {
         var clip:MovieClip = this.uiClip.lockIcon;
         var bm:BitmapData = new BitmapData(clip.width,clip.height,true,0);
         bm.draw(clip);
         this._lockBitmap = bm;
         this.uiClip.removeChild(clip);
         clip = this.uiClip.loadIcon;
         bm = new BitmapData(clip.width,clip.height,true,0);
         bm.draw(clip,null,null,null,null,true);
         this._loadingBitmap = bm;
         this.uiClip.removeChild(clip);
      }
      
      public function resume() : void
      {
         this.landMenu.getMaterialPane().resetTileButtons();
      }
      
      public function hideUI() : void
      {
         this.statusPane.hide();
         this.uiClip.visible = false;
      }
      
      public function showUI() : void
      {
         this.statusPane.show();
         this.uiClip.visible = true;
      }
      
      public function getQuickBar() : QuickBar
      {
         return this.landMenu.getQuickBar();
      }
      
      override public function destroy() : void
      {
         this.templatePane.destroy();
         this.landMenu.destroy();
         this._inputManager.destroy();
         this.sharedTip.destroy();
         this.onUIModeChanged.removeAll();
         this.editContext.onEditModeChanged.removeAll();
         this.curScene.overlayContainer.removeChild(this.uiClip);
         super.destroy();
      }
   }
}

