package game.scenes.lands.shared.popups.worldManagementPopup
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.systems.MotionSystem;
   import engine.util.Command;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.MouseEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLRequest;
   import flash.system.LoaderContext;
   import flash.text.TextField;
   import game.data.TimedEvent;
   import game.data.ui.TransitionData;
   import game.proxy.PopDataStoreRequest;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.components.InputManager;
   import game.scenes.lands.shared.groups.LandUIGroup;
   import game.scenes.lands.shared.popups.worldManagementPopup.components.BubbleRealm;
   import game.scenes.lands.shared.popups.worldManagementPopup.components.World;
   import game.scenes.lands.shared.popups.worldManagementPopup.nodes.BubbleRealmNode;
   import game.scenes.lands.shared.popups.worldManagementPopup.nodes.WorldNode;
   import game.scenes.lands.shared.popups.worldManagementPopup.systems.WorldManagementSystem;
   import game.scenes.lands.shared.popups.worldManagementPopup.ui.DropDownView;
   import game.scenes.lands.shared.popups.worldManagementPopup.ui.PopupMessagePane;
   import game.scenes.lands.shared.popups.worldManagementPopup.ui.PrivateRealmInfoPane;
   import game.scenes.lands.shared.popups.worldManagementPopup.ui.PublicRealmInfoPane;
   import game.scenes.lands.shared.popups.worldManagementPopup.ui.RealmCodePane;
   import game.scenes.lands.shared.popups.worldManagementPopup.ui.RealmInfoPane;
   import game.scenes.lands.shared.util.LandUtils;
   import game.scenes.lands.shared.util.NameGeneratorUtil;
   import game.scenes.lands.shared.world.LandGalaxy;
   import game.scenes.lands.shared.world.LandRealmData;
   import game.scenes.lands.shared.world.LandWorldManager;
   import game.scenes.lands.shared.world.PublicWorldSource;
   import game.scenes.lands.shared.world.RemoteWorldSource;
   import game.scenes.lands.shared.world.WorldDataSource;
   import game.systems.motion.PositionSmoothingSystem;
   import game.ui.hud.HudPopBrowser;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.DisplayUtils;
   import game.util.SceneUtil;
   import game.util.Utils;
   
   public class WorldManagementPopup extends Popup
   {
      
      public const MAX_WORLDS:int = 20;
      
      private const MEMBER_EXCLUSIVE_BIOME:String = "ExclusiveBiome";
      
      private const MEMBER_SHARE_BLOCK:String = "ClickedShare";
      
      private const MEMBER_REALM_LIMIT:String = "HitRealmLimit";
      
      private const FLAG_CONFIRM_TITLE:String = "Flag Realm";
      
      private const FLAG_CONFIRM_MSG:String = "Flag this realm as inappropriate?";
      
      private const SHARE_CONFIRM_TITLE:String = "Share this realm?";
      
      private const SHARE_CONFIRM_MSG:String = "Other players will be able to explore and play in your shared realms! (Don\'t worry, they won\'t be able to change anything.) We may also share your creation with the world through our social media sites!";
      
      private const DELETE_REALM_MSG:String = "Are you sure you want to permanently remove this realm and all of its content?";
      
      private const DELETE_REALM_TITLE:String = "delete this realm?";
      
      private const BTN_CLICK_SND:String = "ui_roll_over.mp3";
      
      private const SELECT_REALM_SND:String = "ping_18.mp3";
      
      private const CREATE_REALM_SND:String = "event_05.mp3";
      
      private const DELETE_REALM_SND:String = "warp_zap.mp3";
      
      public var curInfoPane:RealmInfoPane;
      
      private var publicInfoPane:PublicRealmInfoPane;
      
      private var privateInfoPane:PrivateRealmInfoPane;
      
      private var messagePane:PopupMessagePane;
      
      public var bgClip:MovieClip;
      
      private var landGroup:LandGroup;
      
      private var bubblesContainer:MovieClip;
      
      private var worldsContainer:MovieClip;
      
      private var newWorldPane:MovieClip;
      
      private var membershipPane:MovieClip;
      
      private var newWorldPaneY:Number;
      
      private var membershipPaneY:Number;
      
      private var btnSeeMore:MovieClip;
      
      private var realmCodePane:RealmCodePane;
      
      private var realmViewList:DropDownView;
      
      private var mp_btnMembership:MovieClip;
      
      private var nw_btnConfirm:MovieClip;
      
      private var doMembershipRecheck:Boolean = false;
      
      private var landColors:Array = [4287277904,4288137426,4292784235,4292956177,4289495762,4286867767,4291284673];
      
      private var waterColors:Array = [4281296256,4286298566,4292246851,4283245077,4285880512,4284827950,4288587929];
      
      private var biomeDisplayNames:Array = ["Forest","Ice","Desert","Swamp","Lunar","Fire","Crystal"];
      
      private var biomeNames:Array = ["grass","snow","sand","swamp","lunar","fire","crystal"];
      
      private var sizeNames:Array = ["small","medium","large"];
      
      private var selectedBiome:uint = 0;
      
      private var selectedSizeIndex:uint = 0;
      
      public var selectedWorld:Entity;
      
      public var zoomSelectedWorld:Boolean = false;
      
      public var worldInfoOnY:uint;
      
      public var worldInfoOffY:uint;
      
      public var worldInfoTargetY:uint;
      
      private var lastBlockReason:String;
      
      private var inputLocks:int = 0;
      
      private var worldMgr:LandWorldManager;
      
      public function WorldManagementPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 1;
         super.transitionIn.startAlpha = 0;
         super.transitionIn.endAlpha = 1;
         super.transitionOut = new TransitionData();
         super.transitionOut.duration = 1;
         super.transitionOut.startAlpha = 1;
         super.transitionOut.endAlpha = 0;
         this.groupPrefix = "scenes/lands/shared/popups/";
         super.init(container);
         if(!this.getSystem(MotionSystem))
         {
            this.addSystem(new MotionSystem(),10);
         }
         if(!this.getSystem(PositionSmoothingSystem))
         {
            this.addSystem(new PositionSmoothingSystem(),81);
         }
         this.loadFiles(["worldManagementPopup.swf"],false,true,this.loaded);
      }
      
      override public function loaded() : void
      {
         this.screen = super.getAsset("worldManagementPopup.swf",true) as MovieClip;
         this.screen.x *= this.shellApi.viewportWidth / 960;
         this.screen.y *= this.shellApi.viewportHeight / 640;
         var uiScreen:MovieClip = this.screen["ui"];
         this.worldsContainer = this.screen.worlds;
         this.bgClip = this.screen["bg"];
         this.bgClip.gotoAndStop(1);
         this.newWorldPane = uiScreen["newWorldPane"];
         this.membershipPane = uiScreen["membershipPane"];
         this.membershipPane.gotoAndStop(1);
         var pane:MovieClip = uiScreen["sharePane"];
         if(pane)
         {
            uiScreen.removeChild(pane);
         }
         pane = uiScreen["deleteConfirmation"];
         if(pane)
         {
            uiScreen.removeChild(pane);
         }
         this.newWorldPane.visible = false;
         this.membershipPane.visible = false;
         super.loaded();
         this.landGroup = this.parent as LandGroup;
         this.worldMgr = this.landGroup.worldMgr;
         var uiGroup:LandUIGroup = this.landGroup.getUIGroup();
         uiGroup.inputManager.addEventListener(this.bgClip,"click",this.clickBG);
         uiGroup.sharedTip.addClipTip(this.bgClip,"arrow");
         convertContainer(this.bgClip);
         super.addSystem(new WorldManagementSystem());
         this.btnSeeMore = uiScreen.btnSeeMore;
         LandUtils.makeTipButton(this.btnSeeMore,this.landGroup.getUIGroup(),this.onViewMoreClicked);
         this.refreshWorlds(true);
         this.initPanes(uiScreen);
         this.initUI();
         this.setRealmViewMode();
      }
      
      private function initUI() : void
      {
         var btn:MovieClip = null;
         var i:int = 0;
         var uiGroup:LandUIGroup = this.landGroup.getUIGroup();
         this.nw_btnConfirm = this.newWorldPane["btnConfirm"];
         this.mp_btnMembership = this.membershipPane["btnMembership"];
         this.newWorldPaneY = newWorldPane.y;
         this.membershipPaneY = membershipPane.y;
         LandUtils.makeTipButton(this.nw_btnConfirm,uiGroup,this.confirmNewWorld);
         LandUtils.makeTipButton(this.mp_btnMembership,uiGroup,this.getMembership);
         for(i = this.biomeNames.length - 1; i >= 0; )
         {
            btn = this.newWorldPane["btnBiome" + i];
            btn.biomeIndex = i;
            LandUtils.makeTipButton(btn,uiGroup,this.onRealmBiomeClick);
            i--;
         }
         for(i = this.sizeNames.length - 1; i >= 0; )
         {
            btn = this.newWorldPane["btnSize" + i];
            btn.sizeIndex = i;
            LandUtils.makeTipButton(btn,uiGroup,this.onRealmSizeClick);
            i--;
         }
         this.hideUIPanes();
      }
      
      private function initPanes(uiScreen:MovieClip) : void
      {
         var worldInfo:MovieClip = uiScreen["myWorldInfo"];
         var uiGroup:LandUIGroup = this.landGroup.getUIGroup();
         this.privateInfoPane = new PrivateRealmInfoPane(worldInfo,uiGroup);
         this.privateInfoPane.setPrivateClicks(this.clickVisitRealm,this.clickDeleteWorld,this.showShareConfirm);
         this.curInfoPane = this.privateInfoPane;
         this.publicInfoPane = new PublicRealmInfoPane(uiScreen["publicWorldInfo"],uiGroup);
         this.publicInfoPane.setPublicClicks(this.clickVisitRealm,this.clickLikeRealm,this.clickFlagRealm);
         this.worldInfoOnY = worldInfo.y;
         worldInfo.y = this.worldInfoTargetY = this.worldInfoOffY = this.worldInfoOnY + 300;
         this.messagePane = new PopupMessagePane(uiScreen["generalConfirmation"],uiGroup);
         this.realmViewList = new DropDownView(uiScreen["dropDownView"],uiGroup);
         this.realmViewList.onItemClicked = this.onRealmViewClicked;
         this.realmViewList.show();
         this.realmViewList.setItemNames(["MY REALMS","PUBLIC REALMS"]);
         this.realmCodePane = new RealmCodePane(uiScreen["realmCodePane"],uiGroup);
         this.realmCodePane.addRealmCodeClick(this.onRealmCodeClicked);
      }
      
      private function refreshWorlds(selectCur:Boolean = false) : void
      {
         var realm:LandRealmData = null;
         var i:int = 0;
         var galaxy:LandGalaxy = this.worldMgr.galaxy;
         var realms:Vector.<LandRealmData> = galaxy.getRealms();
         var numBubbles:int = 20 - realms.length;
         if(this.worldMgr.publicMode)
         {
            numBubbles = 0;
         }
         this.inputLocks = numBubbles + realms.length;
         if(this.inputLocks > 0)
         {
            this.lockInput();
         }
         else
         {
            this.unlockInput();
         }
         this.bubblesContainer = this.screen.bubbles;
         for(i = numBubbles; i > 0; )
         {
            this.createBubbleEntity();
            i--;
         }
         var curRealm:LandRealmData = null;
         if(selectCur)
         {
            curRealm = this.worldMgr.curRealm;
         }
         for(i = realms.length - 1; i >= 0; )
         {
            realm = realms[i];
            super.loadFile("world.swf",this.createExistingRealm,realm,realm == curRealm);
            i--;
         }
      }
      
      private function onRealmLoaded(realmData:LandRealmData) : void
      {
         if(realmData == null)
         {
            this.messagePane.showMessage("Realms Error","Could not load realm.");
            this.tryUnlockInput();
         }
         else
         {
            super.loadFile("world.swf",this.createExistingRealm,realmData,true);
         }
      }
      
      private function destroyAllWorlds() : void
      {
         var e:Entity = null;
         var bubbleNode:BubbleRealmNode = null;
         var worldNode:WorldNode = null;
         var bubbleList:NodeList = this.systemManager.getNodeList(BubbleRealmNode);
         var worldList:NodeList = this.systemManager.getNodeList(WorldNode);
         this.shellApi.logWWW("DELETING EXISTING WORLDS");
         bubbleNode = bubbleList.head;
         while(bubbleNode)
         {
            e = bubbleNode.entity;
            bubbleNode = bubbleNode.next;
            this.removeBubbleEntity(e);
         }
         worldNode = worldList.head;
         while(worldNode)
         {
            e = worldNode.entity;
            worldNode = worldNode.next;
            this.removeWorldEntity(e);
         }
         if(this.selectedWorld != null)
         {
            this.unselectWorld();
         }
      }
      
      public function getBiomeIndex(planet:LandRealmData) : int
      {
         var i:int = 0;
         var name:String = planet.biome;
         for(i = this.biomeNames.length - 1; i >= 0; )
         {
            if(name == this.biomeNames[i])
            {
               return i;
            }
            i--;
         }
         return 0;
      }
      
      public function getWorldSizeIndex(worldSize:int) : int
      {
         if(worldSize >= 41)
         {
            return 2;
         }
         if(worldSize >= 21)
         {
            return 1;
         }
         return 0;
      }
      
      private function createExistingRealm(clip:MovieClip, realmData:LandRealmData, selectNewWorld:Boolean = false) : void
      {
         var loader:Loader = null;
         var context:LoaderContext = null;
         var input:InputManager = null;
         var realmClip:MovieClip = clip.world;
         this.createRealmEntity(realmClip,realmData,selectNewWorld);
         if(realmData.thumbURL != null && realmData.thumbURL != "")
         {
            loader = new Loader();
            context = new LoaderContext(true);
            input = this.landGroup.getUIGroup().inputManager;
            input.addEventListener(loader.contentLoaderInfo,"complete",Command.create(this.onRealmThumbLoaded,realmData,realmClip));
            input.addEventListener(loader.contentLoaderInfo,"ioError",this.onThumbIOError);
            input.addEventListener(loader.contentLoaderInfo,"securityError",this.onThumbSecurityError);
            loader.load(new URLRequest(realmData.thumbURL),context);
         }
         this.tryUnlockInput();
      }
      
      private function createBubbleEntity() : void
      {
         super.loadFile("bubble.swf",this.bubbleLoaded);
      }
      
      private function bubbleLoaded(clip:MovieClip) : void
      {
         var bubbleClip:MovieClip = clip.bubble;
         this.bubblesContainer.addChild(bubbleClip);
         bubbleClip.cacheAsBitmap = true;
         var spatial:Spatial = new Spatial();
         var bubbleEntity:Entity = new Entity().add(spatial,Spatial).add(new Motion(),Motion).add(new Display(bubbleClip,this.bubblesContainer),Display);
         this.addEntity(bubbleEntity);
         spatial.scale = Math.random() * 0.4 + 0.6;
         spatial.x = Math.random() * this.shellApi.viewportWidth;
         spatial.y = Math.random() * this.shellApi.viewportHeight;
         var vx:Number = Math.random() * 2 - 1;
         var vy:Number = Math.random() * 2 - 1;
         bubbleEntity.add(new BubbleRealm(vx,vy));
         bubbleClip.loadIcon.visible = false;
         this.addBubbleEvents(bubbleClip,bubbleEntity);
         this.tryUnlockInput();
      }
      
      private function createRealmEntity(realmClip:MovieClip, realmData:LandRealmData, selectNewRealm:Boolean = false) : void
      {
         this.worldsContainer.addChild(realmClip);
         var spatial:Spatial = new Spatial();
         var worldEntity:Entity = new Entity().add(new Motion(),Motion).add(spatial,Spatial).add(new Display(realmClip),Display);
         this.addEntity(worldEntity);
         if(this.selectedWorld && this.selectedWorld.get(BubbleRealm))
         {
            spatial.x = this.selectedWorld.get(Spatial).x;
            spatial.y = this.selectedWorld.get(Spatial).y;
            this.removeBubbleEntity(this.selectedWorld);
            this.selectedWorld = null;
         }
         else if(selectNewRealm)
         {
            spatial.x = this.shellApi.viewportWidth / 2;
            spatial.y = this.shellApi.viewportHeight / 2;
         }
         else
         {
            spatial.x = Math.random() * this.shellApi.viewportWidth;
            spatial.y = Math.random() * this.shellApi.viewportHeight;
         }
         var world:World = new World(realmData);
         worldEntity.add(world);
         var ratio:Number = Utils.convertRatio(realmData.realmSize,5,60,50,100);
         if(ratio > 100)
         {
            ratio = 100;
         }
         else if(ratio < 50)
         {
            ratio = 50;
         }
         world.targetScale = ratio / 100;
         var art:MovieClip = realmClip["art"];
         var twirl:MovieClip = realmClip["twirl"];
         var screenshot:MovieClip = art["screenshot"];
         art.cacheAsBitmap = true;
         screenshot.gotoAndStop(this.getBiomeIndex(realmData) + 1);
         screenshot.alpha = 0.7;
         art.scaleX = art.scaleY = 0;
         twirl.scaleX = twirl.scaleY = 0;
         art["glow"].alpha = 0.2;
         world.vx = Math.random() * 2 - 1;
         world.vy = Math.random() * 2 - 1;
         this.addWorldEvents(realmClip,worldEntity);
         if(selectNewRealm)
         {
            this.selectWorld(worldEntity);
            this.hideUIPanes();
         }
      }
      
      private function addWorldEvents(worldClip:MovieClip, entity:Entity) : void
      {
         worldClip.entity = entity;
         var uiGroup:LandUIGroup = this.landGroup.getUIGroup();
         uiGroup.makeButton(worldClip,this.clickWorld);
         uiGroup.inputManager.addEventListener(worldClip,"rollOver",this.rollOverWorld);
      }
      
      private function addBubbleEvents(bubbleClip:MovieClip, entity:Entity) : void
      {
         bubbleClip.entity = entity;
         var uiGroup:LandUIGroup = this.landGroup.getUIGroup();
         uiGroup.makeButton(bubbleClip,this.clickBubble);
      }
      
      private function rollOverWorld(e:MouseEvent) : void
      {
         DisplayUtils.moveToTop(e.currentTarget as DisplayObject);
      }
      
      private function clickBubble(e:MouseEvent) : void
      {
         AudioUtils.play(this.landGroup,"effects/" + "ping_18.mp3",1,false,"effects");
         this.showNewWorldPane(e.currentTarget.entity);
      }
      
      private function clickWorld(e:MouseEvent) : void
      {
         this.selectWorld(e.currentTarget.entity);
         AudioUtils.play(landGroup,"effects/" + "ping_18.mp3",1,false,"effects");
      }
      
      private function clickBG(e:MouseEvent) : void
      {
         this.playClickSound();
         this.unselectWorld();
         this.hideUIPanes();
      }
      
      private function onRealmBiomeClick(e:MouseEvent) : void
      {
         var biomeIndex:int = int((e.target as MovieClip).biomeIndex);
         if(biomeIndex == 5 || biomeIndex == 6)
         {
            if(super.shellApi.profileManager.active.isMember)
            {
               this.selectBiome(biomeIndex);
            }
            else
            {
               this.showMembershipPane(3,"ExclusiveBiome");
            }
         }
         else
         {
            this.selectBiome(biomeIndex);
         }
         playClickSound();
      }
      
      private function onRealmSizeClick(e:MouseEvent) : void
      {
         this.selectSizeIndex((e.target as MovieClip).sizeIndex);
         this.playClickSound();
      }
      
      private function playClickSound() : void
      {
         AudioUtils.play(landGroup,"effects/" + "ui_roll_over.mp3",1,false,"effects");
      }
      
      private function confirmNewWorld(e:MouseEvent) : void
      {
         if(this.worldMgr.publicMode)
         {
            return;
         }
         var worldSource:WorldDataSource = this.worldMgr.worldSource;
         if(worldSource == null)
         {
            return;
         }
         var worldName:String = this.newWorldPane["fldName"].text;
         if(worldName == null || worldName == "")
         {
            trace("error: invalid world name");
            return;
         }
         if(!super.shellApi.profileManager.active.isMember)
         {
            if(this.worldMgr.getRealms().length > 2)
            {
               showMembershipPane(2,"HitRealmLimit");
               return;
            }
         }
         var biomeName:String = this.biomeNames[this.selectedBiome];
         var worldSize:int = 0;
         if(this.selectedSizeIndex >= 2)
         {
            worldSize = Utils.randInRange(41,60);
         }
         else if(this.selectedSizeIndex >= 1)
         {
            worldSize = Utils.randInRange(21,40);
         }
         else
         {
            worldSize = Utils.randInRange(5,20);
         }
         this.lockInput();
         worldSource.createNewRealm(this.worldMgr.galaxy,biomeName,Math.round(Math.random() * 4294967295),worldSize,worldName,this.onWorldCreated);
         this.shellApi.track("RealmsPopup","CreatedRealm",biomeName,"Realms");
         AudioUtils.play(landGroup,"effects/" + "event_05.mp3",1,false,"effects");
         this.hideUIPanes();
         if(this.selectedWorld && this.selectedWorld.get(BubbleRealm))
         {
            MovieClip(DisplayObject(this.selectedWorld.get(Display).displayObject)["loadIcon"]).visible = true;
         }
      }
      
      private function onWorldCreated(realmData:LandRealmData, errorCode:int) : void
      {
         if(realmData != null)
         {
            super.loadFile("world.swf",this.createExistingRealm,realmData,true);
         }
         else
         {
            this.messagePane.showMessage("Realms Error","Oops. Your realm could not be created.");
            this.unlockInput();
         }
      }
      
      private function onThumbIOError(e:IOErrorEvent) : void
      {
         var input:InputManager = this.landGroup.getUIGroup().inputManager;
         input.removeListeners(e.target as LoaderInfo);
         this.shellApi.logWWW("thumb error: " + e.toString());
      }
      
      private function onThumbSecurityError(e:SecurityErrorEvent) : void
      {
         var input:InputManager = this.landGroup.getUIGroup().inputManager;
         input.removeListeners(e.target as LoaderInfo);
         this.shellApi.logWWW("thumb error: " + e.toString());
      }
      
      private function onRealmThumbLoaded(e:Event, realmData:LandRealmData, realmClip:MovieClip) : void
      {
         var screenshot:MovieClip = null;
         var loaderInfo:LoaderInfo = e.target as LoaderInfo;
         if(loaderInfo == null)
         {
            this.shellApi.logWWW("error: no loaderInfo");
            return;
         }
         var bitmap:Bitmap = loaderInfo.content as Bitmap;
         var input:InputManager = this.landGroup.getUIGroup().inputManager;
         input.removeListeners(loaderInfo);
         try
         {
            if(bitmap == null || bitmap.bitmapData == null)
            {
               this.shellApi.logWWW("invalid thumbnail for realm");
               return;
            }
            screenshot = realmClip["art"]["screenshot"];
            screenshot.removeChildren();
            screenshot.addChild(bitmap);
         }
         catch(e:SecurityError)
         {
            this.shellApi.logWWW(e.message);
         }
      }
      
      private function getMembership(e:MouseEvent) : void
      {
         this.shellApi.track("RealmsPopup","ClickedGetMembership",this.lastBlockReason,"Realms");
         this.playClickSound();
         HudPopBrowser.buyMembership("source=POP_img_GetMembership _RealmsBlock-pop&medium=Display&campaign=Realms");
      }
      
      private function shareWorld() : void
      {
         var worldComp:World = null;
         var source:RemoteWorldSource = null;
         var realm:LandRealmData = null;
         var allowEveryoneToShare:Boolean = false;
         if(allowEveryoneToShare || super.shellApi.profileManager.active.isMember)
         {
            this.hideUIPanes();
            this.playClickSound();
            if(this.selectedWorld != null)
            {
               worldComp = this.selectedWorld.get(World);
               if(!worldComp)
               {
                  return;
               }
               if(this.worldMgr.loadSource != "remote")
               {
                  this.shellApi.logWWW("ERROR: NO REMOTE SOURCE");
                  return;
               }
               source = this.worldMgr.worldSource as RemoteWorldSource;
               if(source == null)
               {
                  this.shellApi.logWWW("ERROR: NO REMOTE SOURCE");
               }
               realm = worldComp.realmData;
               realm.shareStatus = 1;
               realm.approveStatus = 0;
               source.setShareStatus(realm);
               AudioUtils.play(this,"effects/selection_02.mp3",1,false,"effects");
               this.curInfoPane.displayRealm(realm);
               this.shellApi.track("RealmsPopup","SharedRealm",null,"Realms");
               if(worldComp.realmData.id == this.worldMgr.curRealm.id)
               {
                  this.landGroup.shareWorld();
               }
            }
         }
         else
         {
            this.worldInfoTargetY = this.worldInfoOffY;
            this.showMembershipPane(1,"ClickedShare");
         }
      }
      
      private function onRealmViewClicked(itemNum:int) : void
      {
         if(this.worldMgr.loadSource != "remote")
         {
            this.shellApi.logWWW("ERROR: NO REMOTE SOURCE");
            return;
         }
         var selectPublic:Boolean = itemNum == 1;
         if(worldMgr.publicMode == selectPublic)
         {
            return;
         }
         this.lockInput();
         this.hideUIPanes();
         this.destroyAllWorlds();
         AudioUtils.play(this,"effects/teleport_01.mp3",1,false,"effects");
         if(selectPublic)
         {
            this.worldMgr.usePublicSource(this.shellApi);
            (this.worldMgr.worldSource as PublicWorldSource).loadPublicRealms(this.onGalaxyLoaded);
            this.shellApi.track("RealmsPopup","ViewedPublicRealms",null,"Realms");
         }
         else
         {
            this.worldMgr.useRemoteSource(this.shellApi);
            (this.worldMgr.worldSource as RemoteWorldSource).loadGalaxy(this.onGalaxyLoaded);
            this.shellApi.track("RealmsPopup","ViewedMyRealms",null,"Realms");
         }
         this.setRealmViewMode();
      }
      
      private function lockInput() : void
      {
         var mScreen:MovieClip = this.screen as MovieClip;
         mScreen.ui.mouseEnabled = false;
         mScreen.ui.mouseChildren = false;
         SceneUtil.lockInput(this,true);
      }
      
      private function unlockInput() : void
      {
         var mScreen:MovieClip = this.screen as MovieClip;
         mScreen.ui.mouseEnabled = true;
         mScreen.ui.mouseChildren = true;
         SceneUtil.lockInput(this,false);
         this.inputLocks = 0;
      }
      
      private function tryUnlockInput() : void
      {
         var mScreen:MovieClip = null;
         this.inputLocks--;
         if(this.inputLocks <= 0)
         {
            mScreen = this.screen as MovieClip;
            mScreen.ui.mouseEnabled = true;
            mScreen.ui.mouseChildren = true;
            this.inputLocks = 0;
            SceneUtil.lockInput(this,false);
         }
      }
      
      private function setRealmViewMode() : void
      {
         if(this.worldMgr.publicMode)
         {
            if(this.curInfoPane.visible)
            {
               this.curInfoPane.hide();
            }
            this.curInfoPane = this.publicInfoPane;
            this.realmViewList.selectItem(1);
            this.bgClip.gotoAndStop(2);
            this.realmCodePane.show();
            this.btnSeeMore.visible = true;
         }
         else
         {
            if(this.curInfoPane.visible)
            {
               this.curInfoPane.hide();
            }
            this.curInfoPane = this.privateInfoPane;
            this.realmViewList.selectItem(0);
            this.bgClip.gotoAndStop(1);
            this.realmCodePane.hide();
            this.btnSeeMore.visible = false;
         }
      }
      
      private function onGalaxyLoaded(err:String) : void
      {
         if(err != null && err != "")
         {
            this.messagePane.showMessage("Realms Error","Oops. There was a problem loading realms. Please try again.");
            this.unlockInput();
         }
         else
         {
            this.shellApi.logWWW("Refreshing worlds...");
            this.refreshWorlds();
         }
      }
      
      private function showNewWorldPane(entity:Entity) : void
      {
         this.hideUIPanes();
         this.selectedWorld = entity;
         this.worldInfoTargetY = this.worldInfoOffY;
         this.selectBiome(0);
         this.selectSizeIndex(0);
         this.newWorldPane.y = this.newWorldPaneY;
         this.newWorldPane.visible = true;
         var fldName:TextField = this.newWorldPane["fldName"];
         fldName.maxChars = 25;
         fldName.text = NameGeneratorUtil.generatePlanetName();
         super.container.stage.focus = fldName;
         fldName.setSelection(0,fldName.text.length);
      }
      
      private function showMembershipPane(frame:int, reason:String = "") : void
      {
         this.shellApi.track("RealmsPopup","MembershipBlock",reason,"Realms");
         this.hideUIPanes();
         this.lastBlockReason = reason;
         this.membershipPane.gotoAndStop(frame);
         this.membershipPane.visible = true;
         this.membershipPane.y = this.membershipPaneY;
         this.doMembershipRecheck = true;
      }
      
      private function clickDeleteWorld(e:MouseEvent) : void
      {
         this.hideUIPanes();
         this.messagePane.showConfirm("delete this realm?","Are you sure you want to permanently remove this realm and all of its content?",this.confirmDeleteWorld);
         this.playClickSound();
      }
      
      private function confirmDeleteWorld() : void
      {
         AudioUtils.play(this.landGroup,"effects/" + "warp_zap.mp3",1,false,"effects");
         this.deleteWorld(this.selectedWorld);
         this.unselectWorld();
      }
      
      private function showShareConfirm(e:MouseEvent) : void
      {
         this.hideUIPanes();
         this.playClickSound();
         this.messagePane.showConfirm("Share this realm?","Other players will be able to explore and play in your shared realms! (Don\'t worry, they won\'t be able to change anything.) We may also share your creation with the world through our social media sites!",this.shareWorld);
      }
      
      private function clickFlagRealm(e:MouseEvent) : void
      {
         this.playClickSound();
         if(this.selectedWorld == null)
         {
            return;
         }
         this.messagePane.showConfirm("Flag Realm","Flag this realm as inappropriate?",this.confirmFlagRealm);
      }
      
      private function confirmFlagRealm() : void
      {
         var source:PublicWorldSource = this.worldMgr.worldSource as PublicWorldSource;
         if(source == null)
         {
            return;
         }
         var world:World = this.selectedWorld.get(World) as World;
         source.flagRealm(world.realmData.id);
      }
      
      private function clickLikeRealm(e:MouseEvent) : void
      {
         if(this.selectedWorld == null)
         {
            return;
         }
         this.playClickSound();
         var source:PublicWorldSource = this.worldMgr.worldSource as PublicWorldSource;
         if(source == null)
         {
            return;
         }
         var world:World = this.selectedWorld.get(World) as World;
         if(this.worldMgr.hasLikedRealm(world.realmData.id))
         {
            return;
         }
         source.likeRealm(world.realmData.id,this.onRealmLiked);
         this.shellApi.track("RealmsPopup","LikedRealm",null,"Realms");
      }
      
      private function onRealmLiked(realm:LandRealmData, success:Boolean) : void
      {
         if(!success)
         {
            return;
         }
         if((this.selectedWorld.get(World) as World).realmData.id == realm.id)
         {
            this.curInfoPane.displayRealm(realm);
            this.worldMgr.markLikedRealm(realm);
         }
      }
      
      private function clickVisitRealm(e:MouseEvent) : void
      {
         this.playClickSound();
         this.hideUIPanes();
         this.worldInfoTargetY = this.worldInfoOffY;
         var world:World = this.selectedWorld.get(World) as World;
         var worldData:LandRealmData = world.realmData;
         (this.parent as LandGroup).changeCurRealm(worldData);
         this.zoomSelectedWorld = true;
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,this.close,true));
      }
      
      private function onRealmCodeClicked(e:MouseEvent) : void
      {
         var worldList:NodeList = null;
         var node:WorldNode = null;
         var code:uint = LandRealmData.GetRealmIdFromCode(this.realmCodePane.getCurrentCode());
         if(code == 0)
         {
            return;
         }
         this.shellApi.track("RealmsPopup","EnteredRealmCode",null,"Realms");
         var realm:LandRealmData = this.worldMgr.galaxy.getRealmById(code);
         if(realm != null)
         {
            worldList = this.systemManager.getNodeList(WorldNode);
            node = worldList.head;
            while(node)
            {
               if(node.world.realmData == realm)
               {
                  this.selectWorld(node.entity);
                  break;
               }
               node = node.next;
            }
            return;
         }
         var worldSource:PublicWorldSource = this.worldMgr.worldSource as PublicWorldSource;
         if(worldSource == null)
         {
            return;
         }
         this.lockInput();
         worldSource.loadRealm(code,this.onRealmLoaded);
         this.playClickSound();
      }
      
      private function onViewMoreClicked(e:MouseEvent) : void
      {
         this.playClickSound();
         if(!this.worldMgr.publicMode || this.worldMgr.loadSource != "remote")
         {
            return;
         }
         this.lockInput();
         this.hideUIPanes();
         this.destroyAllWorlds();
         this.shellApi.track("RealmsPopup","ViewedMoreRealms",null,"Realms");
         (this.worldMgr.worldSource as PublicWorldSource).loadPublicRealms(this.onGalaxyLoaded);
      }
      
      private function selectWorld(entity:Entity) : void
      {
         var world:World = entity.get(World) as World;
         var realmData:LandRealmData = world.realmData;
         this.selectedWorld = entity;
         this.curInfoPane.displayRealm(realmData);
         this.worldInfoTargetY = this.worldInfoOnY;
         this.hideUIPanes();
      }
      
      private function unselectWorld() : void
      {
         this.selectedWorld = null;
         this.worldInfoTargetY = worldInfoOffY;
      }
      
      private function selectBiome(num:uint) : void
      {
         this.selectedBiome = num;
         this.newWorldPane["biomeHighlight"].x = this.newWorldPane["btnBiome" + num].x;
      }
      
      private function selectSizeIndex(num:uint) : void
      {
         this.selectedSizeIndex = num;
         this.newWorldPane["sizeHighlight"].x = this.newWorldPane["btnSize" + num].x;
      }
      
      private function deleteWorld(realmEntity:Entity) : void
      {
         var realm:LandRealmData = (realmEntity.get(World) as World).realmData;
         this.shellApi.track("RealmsPopup","DeletedRealm",realm.biome,"Realms");
         this.worldMgr.destroyRealm(realm,this.onPlanetDeleted);
         this.removeWorldEntity(realmEntity);
         this.createBubbleEntity();
      }
      
      private function removeWorldEntity(entity:Entity) : void
      {
         this.shellApi.logWWW("REMOVING WORLD");
         var display:Display = entity.get(Display);
         var uiGroup:LandUIGroup = this.landGroup.getUIGroup();
         uiGroup.inputManager.removeListeners(display.displayObject);
         uiGroup.sharedTip.removeToolTip(display.displayObject as DisplayObjectContainer);
         this.removeEntity(entity);
      }
      
      private function removeBubbleEntity(entity:Entity) : void
      {
         this.shellApi.logWWW("REMOVING BUBBLE");
         var display:Display = entity.get(Display);
         var uiGroup:LandUIGroup = this.landGroup.getUIGroup();
         uiGroup.inputManager.removeListeners(display.displayObject);
         uiGroup.sharedTip.removeToolTip(display.displayObject as DisplayObjectContainer);
         this.removeEntity(entity);
      }
      
      private function onPlanetDeleted(err:String) : void
      {
      }
      
      private function recheckMembership() : void
      {
         this.shellApi.siteProxy.retrieve(PopDataStoreRequest.memberStatusRequest());
      }
      
      private function hideUIPanes() : void
      {
         this.newWorldPane.visible = false;
         if(this.messagePane.visible)
         {
            this.messagePane.hide();
         }
         this.membershipPane.visible = false;
         this.newWorldPane.y = -500;
         this.membershipPane.y = -500;
         if(this.doMembershipRecheck)
         {
            this.doMembershipRecheck = false;
            this.recheckMembership();
         }
      }
      
      override public function destroy() : void
      {
         var i:int = 0;
         var uiGroup:LandUIGroup = this.landGroup.getUIGroup();
         LandUtils.destroyTipButton(this.nw_btnConfirm,uiGroup);
         LandUtils.destroyTipButton(this.mp_btnMembership,uiGroup);
         LandUtils.destroyTipButton(this.btnSeeMore,uiGroup);
         this.realmViewList.destroy();
         this.realmCodePane.destroy();
         uiGroup.inputManager.removeListeners(this.bgClip);
         uiGroup.sharedTip.removeToolTip(this.bgClip);
         this.destroyAllWorlds();
         this.curInfoPane.destroy();
         this.messagePane.destroy();
         for(i = this.biomeNames.length - 1; i >= 0; )
         {
            LandUtils.destroyTipButton(this.newWorldPane["btnBiome" + i],uiGroup);
            i--;
         }
         for(i = this.sizeNames.length - 1; i >= 0; )
         {
            LandUtils.destroyTipButton(this.newWorldPane["btnSize" + i],uiGroup);
            i--;
         }
         super.destroy();
      }
   }
}

