package game.scenes.map.map
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.creators.EntityCreator;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.filters.DropShadowFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.URLVariables;
   import flash.text.TextField;
   import game.components.entity.collider.SceneCollider;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionControlBase;
   import game.components.motion.MotionTarget;
   import game.components.motion.TargetEntity;
   import game.components.motion.WaveMotion;
   import game.components.timeline.Timeline;
   import game.components.ui.Book;
   import game.components.ui.Button;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.WaveMotionData;
   import game.data.ads.AdData;
   import game.managers.ads.AdManager;
   import game.managers.ads.AdManagerBrowser;
   import game.managers.ads.AdManagerMobile;
   import game.scene.template.GameScene;
   import game.scenes.map.map.components.Bird;
   import game.scenes.map.map.components.Blimp;
   import game.scenes.map.map.components.IslandInfo;
   import game.scenes.map.map.components.MapCloud;
   import game.scenes.map.map.components.MapControl;
   import game.scenes.map.map.groups.IslandPopup;
   import game.scenes.map.map.swipe.Swipe;
   import game.scenes.map.map.swipe.SwipeSystem;
   import game.scenes.map.map.systems.BirdSystem;
   import game.scenes.map.map.systems.BlimpSystem;
   import game.scenes.map.map.systems.MapMovementSystem;
   import game.systems.motion.BoundsCheckSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.MotionControlBaseSystem;
   import game.systems.motion.MotionTargetSystem;
   import game.systems.motion.MoveToTargetSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.systems.timeline.BitmapSequenceSystem;
   import game.systems.timeline.TimelineClipSystem;
   import game.systems.timeline.TimelineControlSystem;
   import game.systems.ui.BookSystem;
   import game.ui.hud.HudMap;
   import game.util.Alignment;
   import game.util.DataUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.ProxyUtils;
   import game.util.StringUtil;
   import game.util.TextUtils;
   import game.util.TimelineUtils;
   import game.util.Utils;
   import game.utils.AdUtils;
   
   public class Map extends GameScene
   {
      
      private var overrideAS2Map:Boolean = false;
      
      private const cloudShadow:DropShadowFilter = new DropShadowFilter(15,100,0,0.05,8,8,1,1);
      
      private const cloudOutline:DropShadowFilter = new DropShadowFilter(0,0,0,1,2,2,1,3);
      
      public var autoLoadIsland:String;
      
      private var islandsToLoad:int = 0;
      
      private var numIslands:int = 0;
      
      private var numPages:int = 0;
      
      private var pageButtonsLoaded:int = 0;
      
      private var rectangle:Rectangle = new Rectangle(150,200,660,200);
      
      private var numRows:int = 2;
      
      private var numCols:int = 3;
      
      private var mapXML:XML;
      
      private var blimp:Entity;
      
      private var blimpShape:Entity;
      
      private var islands:Array = [];
      
      public function Map(overrideAS2Map:Boolean = false)
      {
         super();
         this.overrideAS2Map = overrideAS2Map;
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         this.groupPrefix = "scenes/map/map/";
         super.init(container);
      }
      
      override public function destroy() : void
      {
         if(_hitContainer)
         {
            this._hitContainer.removeEventListener("mouseDown",blimpStart);
            this._hitContainer.removeEventListener("mouseUp",blimpStop);
            this._hitContainer.removeEventListener("releaseOutside",blimpStop);
         }
         super.destroy();
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         if(AppConfig.adsActive)
         {
            super.shellApi.adManager.prepSceneForAds(this);
         }
         this.shellApi.eventTriggered.add(eventTriggered);
         this.shellApi.camera.target = new Spatial(this.shellApi.viewportWidth / 2,this.shellApi.viewportHeight / 2);
         this.shellApi.camera.jumpToTarget = true;
         this.addSystem(new FollowTargetSystem());
         this.addSystem(new MoveToTargetSystem(this.shellApi.viewportWidth,this.shellApi.viewportHeight));
         this.addSystem(new MotionControlBaseSystem());
         this.addSystem(new MotionTargetSystem());
         this.addSystem(new WaveMotionSystem());
         this.addSystem(new BoundsCheckSystem());
         this.addSystem(new BitmapSequenceSystem());
         this.addSystem(new TimelineControlSystem());
         this.addSystem(new TimelineClipSystem());
         this.addSystem(new BlimpSystem());
         this.addSystem(new BirdSystem());
         this.addSystem(new BookSystem());
         this.addSystem(new TimelineClipSystem());
         this.addSystem(new TimelineControlSystem());
         this.addSystem(new SwipeSystem());
         var mapMovementSystem:MapMovementSystem = new MapMovementSystem();
         mapMovementSystem.resetCloud.add(resetCloud);
         this.addSystem(mapMovementSystem);
         this.setupHUD();
         this.setupHeader();
         this.setupFooter();
         this.setupMapBackground();
         this.setupArrows();
         this.setupPageClicks();
         this.setupPageSwipe();
         this.setupBlimp();
         this.setupBirds();
         this.setupClouds();
         this.setupIslands();
      }
      
      private function eventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event.indexOf("reset_progress_") > -1)
         {
            this.resetIslandProgress(event.substr("reset_progress_".length));
         }
      }
      
      private function resetIslandProgress(islandName:String) : void
      {
         var islandInfo:IslandInfo = null;
         var progress:Entity = null;
         var display:DisplayObjectContainer = null;
         var child:DisplayObject = null;
         var parts:Array = islandName.split(/(\d+)/);
         if(parts.length == 1)
         {
            parts.push(1);
         }
         var entity:Entity = this.getEntityById(parts[0]);
         if(entity)
         {
            islandInfo = entity.get(IslandInfo);
            islandInfo.progresses[parts[1] - 1] = 0;
            progress = EntityUtils.getChildById(entity,"progress");
            display = Display(progress.get(Display)).displayObject;
            child = display.getChildByName("progress" + parts[1]);
            if(child)
            {
               child.width = 0;
            }
         }
      }
      
      private function setupHeader() : void
      {
         var clip:MovieClip = null;
         var header:MovieClip = this._hitContainer["header"];
         header.x = 0;
         header.y = 0;
         var background:MovieClip = header["background"];
         background.width = this.shellApi.viewportWidth;
         clip = header["poptropica"];
         clip.x = background.width / 2;
         clip.y = background.height / 2;
         clip = header["cloudLeft"];
         clip.x = 0;
         clip.y = background.height;
         clip = header["cloudRight"];
         clip.x = background.width;
         clip.y = background.height;
         clip = header["gradient"];
         clip.x = background.width / 2;
         clip.y = background.height;
         clip.width = background.width;
         this.convertToBitmap(header);
      }
      
      private function setupFooter() : void
      {
         var clip:MovieClip = null;
         var footer:MovieClip = this._hitContainer["footer"];
         footer.x = 0;
         footer.y = this.shellApi.viewportHeight;
         var background:MovieClip = footer["background"];
         background.width = this.shellApi.viewportWidth;
         clip = footer["promotion"];
         clip.x = background.width / 2;
         clip.y = -background.height / 2;
         clip = footer["gradient"];
         clip.x = background.width / 2;
         clip.y = -background.height;
         clip.width = background.width;
         this.convertToBitmap(footer);
      }
      
      private function setupMapBackground() : void
      {
         var clip:MovieClip = null;
         var header:DisplayObject = this._hitContainer["header"];
         var footer:DisplayObject = this._hitContainer["footer"];
         var map:MovieClip = this._hitContainer["map"];
         map.x = 0;
         map.y = header.height - 2;
         var content:MovieClip = map["content"];
         content.mouseEnabled = false;
         content.mouseChildren = true;
         var background:MovieClip = map["background"];
         background.width = this.shellApi.viewportWidth;
         background.height = this.shellApi.viewportHeight - (header.height + footer.height) + 4;
         this.convertToBitmap(background);
         clip = map["barTop"];
         clip.x = background.width / 2;
         clip.y = 20;
         this.convertToBitmap(clip);
         clip = map["barBottom"];
         clip.x = background.width / 2;
         clip.y = background.height - 20;
         this.convertToBitmap(clip);
      }
      
      private function disableClicks(container:DisplayObjectContainer) : void
      {
         var i:int = 0;
         var child:DisplayObject = null;
         container.mouseEnabled = false;
         for(i = 0; i < container.numChildren; )
         {
            child = container.getChildAt(i);
            if(child is DisplayObjectContainer)
            {
               disableClicks(child as DisplayObjectContainer);
            }
            i++;
         }
      }
      
      private function setupHUD() : void
      {
         var hudMap:HudMap = new HudMap(this.overlayContainer);
         this.addChildGroup(hudMap);
      }
      
      private function setupPageSwipe() : void
      {
         var clip:MovieClip = this._hitContainer["map"];
         var entity:Entity = EntityUtils.createSpatialEntity(this,clip);
         InteractionCreator.addToEntity(entity,["down","up","out"]);
         var swipe:Swipe = new Swipe();
         swipe.stop.add(this.onMapSwipe);
         entity.add(swipe);
      }
      
      private function setupArrows() : void
      {
         var clip:DisplayObject = null;
         var entity:Entity = null;
         var wave:WaveMotion = null;
         var map:MovieClip = this._hitContainer["map"];
         var background:DisplayObject = map["background"];
         clip = map["arrowLeft"];
         clip.x = 10;
         clip.y = background.height * 0.5;
         clip = this.createBitmapSprite(clip);
         entity = EntityUtils.createSpatialEntity(this,clip);
         entity.add(new SpatialAddition());
         entity.add(new Id(clip.name));
         wave = new WaveMotion();
         wave.data.push(new WaveMotionData("x",5,2,"sin",0,true));
         entity.add(wave);
         clip = map["arrowRight"];
         clip.x = background.width - 10;
         clip.y = background.height * 0.5;
         clip = this.createBitmapSprite(clip);
         entity = EntityUtils.createSpatialEntity(this,clip);
         entity.add(new SpatialAddition());
         entity.add(new Id(clip.name));
         wave = new WaveMotion();
         wave.data.push(new WaveMotionData("x",5,2,"sin",3.141592653589793,true));
         entity.add(wave);
      }
      
      private function setupPageClicks() : void
      {
         var clip:MovieClip = null;
         var entity:Entity = null;
         var wave:* = null;
         var map:MovieClip = this._hitContainer["map"];
         var background:DisplayObject = map["background"];
         clip = map["pageLeft"];
         clip.x = 0;
         clip.y = background.height * 0.5;
         entity = ButtonCreator.createButtonEntity(clip,this,this.turnPage,null,null,"none");
         entity.add(new Id("pageLeft"));
         entity.get(Button).value = -1;
         clip = map["pageRight"];
         clip.x = background.width;
         clip.y = background.height * 0.5;
         entity = ButtonCreator.createButtonEntity(clip,this,this.turnPage,null,null,"none");
         entity.add(new Id("pageRight"));
         entity.get(Button).value = 1;
      }
      
      private function setupBlimp() : void
      {
         var background:DisplayObject = this._hitContainer["map"]["background"];
         this.removeEntity(this.getEntityById("player"));
         var blimpClip:MovieClip = this._hitContainer["map"]["blimp"];
         blimpClip.x = background.width * 0.5;
         blimpClip.y = background.height * 0.5;
         blimpClip.mouseChildren = false;
         blimpClip.mouseEnabled = false;
         this.blimp = EntityUtils.createSpatialEntity(this,blimpClip);
         var motion:Motion = new Motion();
         motion.friction = new Point(200,200);
         motion.maxVelocity = new Point(200,200);
         this.blimp.add(motion);
         var motionControlBase:MotionControlBase = new MotionControlBase();
         motionControlBase.freeMovement = false;
         motionControlBase.acceleration = 600;
         motionControlBase.stoppingFriction = 200;
         this.blimp.add(motionControlBase);
         var motionControl:MotionControl = new MotionControl();
         this.blimp.add(motionControl);
         var bounds:Rectangle = new Rectangle();
         bounds.left = 30;
         bounds.top = 60;
         bounds.right = background.width - 30;
         bounds.bottom = background.height - 20;
         this.blimp.add(new MotionBounds(bounds));
         if(!PlatformUtils.isMobileOS)
         {
            motionControl.lockInput = true;
            motionControl.forceTarget = true;
         }
         else
         {
            this._hitContainer.addEventListener("mouseDown",blimpStart);
            this._hitContainer.addEventListener("mouseUp",blimpStop);
            this._hitContainer.addEventListener("releaseOutside",blimpStop);
         }
         this.blimp.add(new Id("blimp"));
         this.blimp.add(new MotionTarget());
         this.blimp.add(new SceneCollider());
         var targetEntity:TargetEntity = new TargetEntity(100,100,this.shellApi.inputEntity.get(Spatial));
         targetEntity.forceTarget = true;
         targetEntity.offset = new Point(0,-40);
         this.blimp.add(targetEntity);
         var blimpShape:MovieClip = blimpClip.getChildByName("shape") as MovieClip;
         this.blimpShape = EntityUtils.createSpatialEntity(this,blimpShape);
         TimelineUtils.convertClip(blimpShape,this,this.blimpShape,this.blimp,false);
         var timeline:Timeline = this.blimpShape.get(Timeline);
         timeline.handleLabel("flip",flipBlimp,false);
         this.blimp.add(new Blimp(this.shellApi.inputEntity.get(Spatial),this.blimpShape));
      }
      
      private function blimpStart(... args) : void
      {
         this.blimp.get(MotionControl).forceTarget = true;
      }
      
      private function blimpStop(... args) : void
      {
         this.blimp.get(MotionControl).forceTarget = false;
      }
      
      private function flipBlimp() : void
      {
         this.blimp.get(Spatial).scaleX = this.blimp.get(Spatial).scaleX * -1;
      }
      
      private function setupBirds() : void
      {
         var i:int = 0;
         var sprite:Sprite = null;
         var entity:Entity = null;
         var bird:Bird = null;
         var shape:Shape = null;
         var spatial:Spatial = null;
         var container:DisplayObjectContainer = this._hitContainer["map"]["birds"];
         for(i = 1; i <= 7; )
         {
            sprite = new Sprite();
            sprite.mouseChildren = false;
            sprite.mouseEnabled = false;
            container.addChildAt(sprite,container.numChildren);
            entity = EntityUtils.createSpatialEntity(this,sprite);
            entity.add(new Id("bird" + i));
            bird = new Bird(this.blimp,8,i * 0.6,100 - i * 10);
            bird.flockTime = i * 1.2;
            entity.add(bird);
            shape = new Shape();
            shape.graphics.lineStyle(1.5,9073477);
            shape.graphics.lineTo(-3,0);
            sprite.addChild(shape);
            bird.wing1 = shape;
            shape = new Shape();
            shape.graphics.lineStyle(1.5,9073477);
            shape.graphics.lineTo(-3,0);
            shape.scaleX = -1;
            sprite.addChild(shape);
            bird.wing2 = shape;
            spatial = entity.get(Spatial);
            spatial.x = Utils.randNumInRange(300,350);
            spatial.y = Utils.randNumInRange(300,350);
            i++;
         }
      }
      
      private function turnPage(roll:Entity) : void
      {
         var book:Book = this.getEntityById("map").get(Book);
         var button:Button = roll.get(Button);
         switch(button.value)
         {
            case -1:
               if(book.page - 1 >= 1)
               {
                  this.setPage(book.page - 1);
               }
               break;
            case 1:
               if(book.page + 1 <= book.numPages)
               {
                  this.setPage(book.page + 1);
               }
         }
      }
      
      private function invalidateButton(page:int, isSelected:Boolean) : void
      {
         var button:Button = this.getEntityById("pageButton" + page).get(Button);
         button.isSelected = isSelected;
         button.invalidate = true;
         isSelected ? button.downHandler() : button.outHandler();
      }
      
      private function setupIslands() : void
      {
         if(PlatformUtils.inBrowser)
         {
            this.loadFile("maps/browser.xml",mapXMLLoaded);
         }
         else
         {
            this.loadFile("maps/mobile.xml",mapXMLLoaded);
         }
      }
      
      private function mapXMLLoaded(mapXML:XML) : void
      {
         var adIslands:Array = null;
         var islandName:String = null;
         var mapIslandLoader:MapIslandLoader = null;
         var path:String = null;
         var adData:AdData = null;
         this.mapXML = mapXML;
         var islandsXML:XMLList = this.mapXML.islands.children();
         this.islandsToLoad = 0;
         this.islandsToLoad += islandsXML.length();
         if(AppConfig.adsActive)
         {
            if(AppConfig.mobile)
            {
               adIslands = AdManagerMobile(this.shellApi.adManager).getMMQs();
               AdManager(this.shellApi.adManager).track("AdInventory","AdSpotPresented","Mobile Ad Island");
            }
            else
            {
               adIslands = AdManagerBrowser(this.shellApi.adManager).getMapAdDrivers();
               AdManager(this.shellApi.adManager).track("AdInventory","AdSpotPresented","Web Map Ad");
            }
            this.islandsToLoad += adIslands.length;
         }
         this.numIslands = this.islandsToLoad;
         trace(" Map :: setupIslands :: total islands to load " + this.islandsToLoad);
         for each(var islandXML:XML in islandsXML)
         {
            islandName = String(islandXML);
            mapIslandLoader = new MapIslandLoader(this,islandName);
            mapIslandLoader.loaded.add(Command.create(setupIsland,islandXML));
            mapIslandLoader.load();
            trace(" Map :: setupIslands :: load island: " + islandName);
         }
         if(AppConfig.adsActive)
         {
            for each(var campaignName:String in adIslands)
            {
               if(AppConfig.mobile)
               {
                  path = "limited/" + campaignName + "/map/";
                  super.loadFiles([path + "island.swf",path + "island.xml"],true,true,Command.create(adIslandAssetsLoaded,campaignName));
               }
               else
               {
                  adData = AdManager(super.shellApi.adManager).getAdDataByCampaign(campaignName);
                  if(adData && adData.campaign_file2)
                  {
                     path = super.shellApi.assetPrefix + "mapDrivers/" + adData.campaign_file2;
                     super.shellApi.loadFilesReturn([path],Command.create(adDriverLoaded,campaignName));
                  }
                  else
                  {
                     this.islandLoaded();
                  }
               }
            }
         }
      }
      
      private function adIslandAssetsLoaded(campaignName:String) : void
      {
         var adIslandsXML:XMLList = null;
         var adData:AdData = null;
         var slot:int = 0;
         var adIslandXML:XML = null;
         var path:String = "limited/" + campaignName + "/map/";
         var clip:MovieClip = this.getAsset(path + "island.swf",true,true);
         var islandXML:XML = this.getData(path + "island.xml",true,true);
         if(clip && islandXML)
         {
            adIslandsXML = this.mapXML.adIslands.children();
            adData = AdManager(this.shellApi.adManager).getAdDataByCampaign(campaignName);
            if(adData)
            {
               slot = int(adData.campaign_type.substr(-1));
               adIslandXML = adIslandsXML[slot - 1] as XML;
               if(adIslandXML)
               {
                  positionOnMap(clip,adIslandXML);
                  this.placeIsland(clip,islandXML);
                  AdManager(this.shellApi.adManager).track(campaignName,"AdImpression","Mobile Ad Island");
                  AdUtils.sendTrackingPixels(super.shellApi,adData.impressionURL);
               }
            }
         }
         this.islandLoaded();
      }
      
      private function adDriverLoaded(clip:DisplayObject, campaignName:String) : void
      {
         var adIslandsXML:XMLList = null;
         var adData:AdData = null;
         var slot:int = 0;
         var adDriverXML:XML = null;
         var container:MovieClip = null;
         var art:DisplayObject = null;
         var islandContainer:DisplayObjectContainer = null;
         var entity:Entity = null;
         if(clip)
         {
            adIslandsXML = this.mapXML.adIslands.children();
            adData = AdManager(this.shellApi.adManager).getAdDataByCampaign(campaignName);
            if(adData)
            {
               slot = int(adData.campaign_type.substr(-1));
               adDriverXML = adIslandsXML[slot - 1] as XML;
               if(adDriverXML)
               {
                  container = new MovieClip();
                  art = container.addChild(clip);
                  art.x = -clip.width / 2;
                  art.y = -clip.height / 2;
                  positionOnMap(container,adDriverXML);
                  islandContainer = this._hitContainer["map"]["content"]["islands"];
                  islandContainer.addChild(container);
                  entity = ButtonCreator.createButtonEntity(container,this,Command.create(onAdDriverClicked,adData),null,null,null,false,true);
                  entity.add(new Id(campaignName));
                  AdManager(this.shellApi.adManager).track(campaignName,"AdImpression","Web Map Ad");
               }
            }
         }
         this.islandLoaded();
      }
      
      private function onAdDriverClicked(entity:Entity, adData:AdData) : void
      {
         AdManager(this.shellApi.adManager).track(adData.campaign_name,"Clicked");
         AdUtils.openSponsorURL(super.shellApi,adData.clickURL);
      }
      
      private function positionOnMap(clip:MovieClip, adIslandXML:XML) : void
      {
         var background:DisplayObject = this._hitContainer["map"]["background"];
         var page:int = int(adIslandXML.page);
         clip.x = Number(adIslandXML.x) * background.width + (page - 1) * background.width;
         clip.y = Number(adIslandXML.y) * background.height;
      }
      
      private function setupIsland(mapIslandLoader:MapIslandLoader, mapIslandXML:XML) : Boolean
      {
         var entity:Entity = null;
         var display:DisplayObject = null;
         var spatial:Spatial = null;
         var islandContainer:DisplayObjectContainer = null;
         var island:Entity = null;
         var button:Button = null;
         var interaction:Interaction = null;
         var locations:XMLList = null;
         var numLocations:int = 0;
         var index:int = 0;
         var page:int = 0;
         var location:XML = null;
         var islandInfo:IslandInfo = null;
         var background:DisplayObject = null;
         var notification:String = null;
         var validLoad:Boolean = false;
         if(mapIslandLoader.entity)
         {
            validLoad = true;
            entity = mapIslandLoader.entity;
            islands.push(entity);
            display = Display(entity.get(Display)).displayObject;
            spatial = entity.get(Spatial);
            islandContainer = this._hitContainer["map"]["content"]["islands"];
            islandContainer.addChild(display);
            island = EntityUtils.getChildById(entity,"island");
            button = island.get(Button);
            button.value = mapIslandLoader.islandXML;
            interaction = island.get(Interaction);
            interaction.click.add(this.onIslandClicked);
            locations = this.mapXML.locations.children();
            numLocations = locations.length();
            index = mapIslandXML.childIndex();
            page = Math.floor(index / numLocations);
            index -= page * numLocations;
            location = locations[index];
            if(++page > this.numPages)
            {
               this.numPages = page;
            }
            islandInfo = entity.get(IslandInfo);
            islandInfo.page = page;
            background = this._hitContainer["map"]["background"];
            spatial.x = Number(location.x) * background.width + (page - 1) * background.width;
            spatial.y = Number(location.y) * background.height;
            if(mapIslandLoader.islandXML.hasOwnProperty("notification"))
            {
               notification = String(mapIslandLoader.islandXML.notification);
               this.loadFile("shared/notification.swf",notificationLoaded,notification,entity);
            }
         }
         mapIslandLoader.destroy();
         this.islandLoaded();
         return validLoad;
      }
      
      private function placeIsland(clip:MovieClip, islandXML:XML) : Entity
      {
         var islandContainer:DisplayObjectContainer = this._hitContainer["map"]["content"]["islands"];
         islandContainer.addChild(clip);
         var island:String = String(islandXML.island);
         var entity:Entity = ButtonCreator.createButtonEntity(clip,this,this.onIslandClicked,null,null,null,false,true);
         entity.add(new Id(island));
         entity.get(Button).value = islandXML;
         EntityCreator.addComponents(islandXML,entity);
         return entity;
      }
      
      private function islandLoaded() : void
      {
         if(--this.islandsToLoad == 0)
         {
            this.sortIslands();
            this.setupMap();
            this.setupWaves();
            this.groupReady();
            this.setupAutoLoadIsland();
         }
      }
      
      private function sortIslands() : void
      {
         this.islands.sort(compareIslands);
      }
      
      private function compareIslands(entity1:Entity, entity2:Entity) : int
      {
         var spatial1:Spatial = null;
         var spatial2:Spatial = null;
         var islandInfo1:IslandInfo = entity1.get(IslandInfo);
         var islandInfo2:IslandInfo = entity2.get(IslandInfo);
         if(islandInfo1.page < islandInfo2.page)
         {
            return -1;
         }
         if(islandInfo1.page > islandInfo2.page)
         {
            return 1;
         }
         spatial1 = entity1.get(Spatial);
         spatial2 = entity2.get(Spatial);
         if(spatial1.y < spatial2.y)
         {
            return -1;
         }
         if(spatial1.y > spatial2.y)
         {
            return 1;
         }
         if(spatial1.x < spatial2.x)
         {
            return -1;
         }
         if(spatial1.x > spatial2.x)
         {
            return 1;
         }
         return 0;
      }
      
      private function setupPreviousIslandPage() : void
      {
         var urlData:Object = null;
         var parts:Array = null;
         var islandEntity:Entity = null;
         var spatial:Spatial = null;
         var background:DisplayObject = null;
         var page:int = 0;
         var island:String = this.shellApi.profileManager.active.previousIsland;
         if(island)
         {
            if(island.indexOf("pop://") > -1)
            {
               urlData = ProxyUtils.parsePopURL(island);
               island = StringUtil.toLowerCamelCase(urlData.island);
            }
            parts = island.split(/(\d+)/);
            island = parts[0];
            trace(this,"Your previous island is",island);
            islandEntity = this.getEntityById(island);
            if(islandEntity)
            {
               spatial = islandEntity.get(Spatial);
               background = this._hitContainer["map"]["background"];
               page = Math.floor(spatial.x / background.width) + 1;
               this.setPage(page,true);
            }
         }
      }
      
      private function setupAutoLoadIsland() : void
      {
         var parts:Array = null;
         var island:String = null;
         var islandEntity:Entity = null;
         var buttonEntity:Entity = null;
         var button:Button = null;
         var islandPopup:IslandPopup = null;
         if(this.autoLoadIsland)
         {
            parts = this.autoLoadIsland.split(/(\d+)/);
            island = parts[0];
            islandEntity = this.getEntityById(island);
            if(islandEntity)
            {
               buttonEntity = EntityUtils.getChildById(islandEntity,"island");
               if(buttonEntity)
               {
                  button = buttonEntity.get(Button);
                  if(button)
                  {
                     islandPopup = new IslandPopup(this.overlayContainer);
                     islandPopup.islandXML = button.value;
                     islandPopup.autoFlipPage = parts[1] ? int(parts[1]) : -1;
                     this.addChildGroup(islandPopup);
                  }
               }
            }
         }
      }
      
      private function setupMap() : void
      {
         var i:int = 0;
         this._hitContainer["map"].mouseChildren = true;
         var content:DisplayObjectContainer = this._hitContainer["map"]["content"];
         var background:DisplayObject = this._hitContainer["map"]["background"];
         var entity:Entity = EntityUtils.createSpatialEntity(this,content);
         entity.add(new SpatialAddition());
         entity.add(new Id("map"));
         entity.add(new MapControl());
         var book:Book = new Book(1,this.numPages,background.width,background.height);
         book.minDelta = 1;
         entity.add(book);
         var width:Number = background.width * this.numPages - 240;
         var x:Number = this.numPages * background.width;
         for(i = 0; i < this.numPages; )
         {
            this.shellApi.loadFile(this.shellApi.assetPrefix + "ui/general/radioButton.swf",buttonLoaded,i);
            i++;
         }
      }
      
      private function pageTurnFinished(book:Book) : void
      {
         this.trackPageChange();
      }
      
      private function onMapSwipe(entity:Entity) : void
      {
         var swipe:Swipe = entity.get(Swipe);
         var distanceX:Number = swipe.stopX - swipe.startX;
         if(Math.abs(distanceX) < 50)
         {
            return;
         }
         var book:Book = this.getEntityById("map").get(Book);
         if(book.page == 1 && distanceX > 0)
         {
            return;
         }
         if(book.page == book.numPages && distanceX < 0)
         {
            return;
         }
         var page:int = distanceX < 0 ? 1 : -1;
         this.setPage(book.page + page);
      }
      
      private function setPage(page:int, invalidate:Boolean = false) : void
      {
         var index:int = 0;
         var pageButton:Entity = null;
         var button:Button = null;
         var book:Book = this.getEntityById("map").get(Book);
         if(book.page == page && !invalidate)
         {
            return;
         }
         book.page = page;
         this.trackPageChange();
         index = 1;
         while(this.getEntityById("pageButton" + index))
         {
            pageButton = this.getEntityById("pageButton" + index);
            button = pageButton.get(Button);
            button.isSelected = index == page;
            button.invalidate = true;
            index == page ? button.downHandler() : button.outHandler();
            index++;
         }
         if(book.page == 1)
         {
            Display(this.getEntityById("arrowLeft").get(Display)).visible = false;
            ToolTipCreator.removeFromEntity(this.getEntityById("pageLeft"));
         }
         else
         {
            Display(this.getEntityById("arrowLeft").get(Display)).visible = true;
            ToolTipCreator.addToEntity(this.getEntityById("pageLeft"),"exitLeft");
         }
         if(book.page == book.numPages)
         {
            Display(this.getEntityById("arrowRight").get(Display)).visible = false;
            ToolTipCreator.removeFromEntity(this.getEntityById("pageRight"));
         }
         else
         {
            Display(this.getEntityById("arrowRight").get(Display)).visible = true;
            ToolTipCreator.addToEntity(this.getEntityById("pageRight"),"exitRight");
         }
      }
      
      private function trackPageChange() : void
      {
         var islandData:Array = this.getIslandsAndProgressesAndPage();
         var vars:URLVariables = new URLVariables();
         vars.context = "map_islands_shown:" + islandData[0] + ";" + "map_islands_shown_percentage_done:" + islandData[1] + ";" + "map_page_map_islands_shown:" + islandData[2];
         vars.dimensions = {};
         vars.dimensions["map_islands_shown"] = islandData[0];
         vars.dimensions["map_islands_shown_percentage_done"] = islandData[1];
         vars.dimensions["map_page_map_islands_shown"] = islandData[2];
         this.shellApi.track("MapPageChanged",null,null,null,null,null,null,vars);
      }
      
      private function getIslandsAndProgressesAndPage() : Array
      {
         var entity:Entity = null;
         var islandInfo:IslandInfo = null;
         var progress:Number = NaN;
         var index:int = 0;
         var book:Book = this.getEntityById("map").get(Book);
         var pageIslands:Array = [];
         for each(entity in this.islands)
         {
            islandInfo = entity.get(IslandInfo);
            if(islandInfo.page == book.page)
            {
               pageIslands.push(entity);
            }
         }
         var islandsList:String = "";
         var progressesList:String = "";
         for each(entity in pageIslands)
         {
            islandInfo = entity.get(IslandInfo);
            if(islandInfo.numEpisodes <= 0)
            {
               islandsList += islandInfo.name + "|";
               progressesList += int(islandInfo.progresses[0] * 100) + "|";
            }
            else
            {
               index = 0;
               while(index < islandInfo.numEpisodes)
               {
                  islandsList += islandInfo.name + (index + 1) + "|";
                  progressesList += int(islandInfo.progresses[index] * 100) + "|";
                  index++;
               }
            }
         }
         islandsList = islandsList.substr(0,islandsList.length - 1);
         progressesList = progressesList.substr(0,progressesList.length - 1);
         trace(islandsList);
         trace(progressesList);
         trace(book.page);
         return [islandsList,progressesList,book.page];
      }
      
      private function buttonLoaded(clip:MovieClip, i:int) : void
      {
         var pages:DisplayObjectContainer = this._hitContainer["map"]["pages"];
         var background:DisplayObject = this._hitContainer["map"]["background"];
         Alignment.centerAtIndex(clip,"x",background.width * 0.5,40,i,this.numPages);
         clip.y = background.height - 40;
         pages.addChild(clip);
         var entity:Entity = ButtonCreator.createButtonEntity(clip,this,turnToPage,null,null,null,true,true);
         i++;
         entity.add(new Id("pageButton" + i));
         var button:Button = entity.get(Button);
         button.value = i;
         if(i == 1)
         {
            button.isSelected = true;
            button.downHandler();
         }
         if(++this.pageButtonsLoaded == this.numPages)
         {
            this.setupPreviousIslandPage();
         }
      }
      
      private function turnToPage(pageButton:Entity) : void
      {
         var book:Book = this.getEntityById("map").get(Book);
         var button:Button = pageButton.get(Button);
         this.setPage(button.value);
      }
      
      private function onIslandClicked(entity:Entity) : void
      {
         var campaignName:String = null;
         var islandXML:XML = XML(entity.get(Button).value);
         var islandFolder:String = islandXML.islandFolder;
         var arr:Array = islandFolder.split("/");
         var island:String = String(islandXML.island);
         var islandData:Array = this.getIslandsAndProgressesAndPage();
         var vars:URLVariables = new URLVariables();
         vars.context = "island_selected:" + island + ";" + "map_page_island_selected:" + islandData[2] + ";" + "map_islands_shown:" + islandData[0] + ";" + "map_islands_shown_percentage_done:" + islandData[1] + ";";
         vars.dimensions = {};
         vars.dimensions["island_selected"] = island;
         vars.dimensions["map_page_island_selected"] = islandData[2];
         vars.dimensions["map_islands_shown"] = islandData[0];
         vars.dimensions["map_islands_shown_percentage_done"] = islandData[1];
         this.shellApi.track("MapIslandClicked",null,null,null,null,null,null,vars);
         if(islandFolder.indexOf("limited") != -1)
         {
            campaignName = arr[1];
            AdManager(super.shellApi.adManager).track(campaignName,"ClickOnIcon");
         }
         var islandPopup:IslandPopup = new IslandPopup(this.overlayContainer);
         islandPopup.islandXML = islandXML;
         this.addChildGroup(islandPopup);
      }
      
      private function setupClouds() : void
      {
         var i:int = 0;
         var clip:DisplayObjectContainer = null;
         var j:int = 0;
         var entity:Entity = null;
         var display:Display = null;
         var spatial:Spatial = null;
         var background:DisplayObject = this._hitContainer["map"]["background"];
         var clouds:DisplayObjectContainer = this._hitContainer["map"]["content"];
         for(i = 1; i <= 5; )
         {
            clip = clouds["cloud" + i];
            clip.mouseEnabled = false;
            clip.filters = [cloudShadow,cloudOutline];
            for(j = 1; j <= 3; )
            {
               this.convertToBitmap(clip["part" + j]);
               j++;
            }
            entity = EntityUtils.createMovingEntity(this,clip);
            display = entity.get(Display);
            display.alpha = 0.75;
            entity.add(new MapCloud());
            spatial = entity.get(Spatial);
            spatial.x = Utils.randNumInRange(0,background.width);
            this.resetCloud(entity);
            i++;
         }
      }
      
      private function resetCloud(entity:Entity) : void
      {
         var i:int = 0;
         var part:DisplayObject = null;
         for(i = 1; i <= 3; )
         {
            part = Display(entity.get(Display)).displayObject.getChildByName("part" + i);
            part.x = Utils.randNumInRange(-75,75);
            part.y = Utils.randNumInRange(-10,10);
            part.scaleX = Utils.randNumInRange(1,1.5);
            part.scaleY = part.scaleX * Utils.randNumInRange(0.4,0.6);
            i++;
         }
         var background:DisplayObject = this._hitContainer["map"]["background"];
         Spatial(entity.get(Spatial)).y = Utils.randNumInRange(0,background.height - 50);
         var motion:Motion = entity.get(Motion);
         motion.velocity.x = Utils.randNumInRange(-100,-50);
      }
      
      private function setupWaves() : void
      {
         var x:int = 0;
         var i:int = 0;
         for(x = 0; x < this.numPages; )
         {
            for(i = 1; i <= 10; )
            {
               super.shellApi.loadFile(this.shellApi.assetPrefix + super.groupPrefix + "shared/wave.swf",this.waveLoaded,x * this.shellApi.viewportWidth);
               i++;
            }
            x++;
         }
      }
      
      private function waveLoaded(clip:MovieClip, x:int) : void
      {
         var i:int = 0;
         var entity:Entity = null;
         var wave:WaveMotion = null;
         var map:MovieClip = this._hitContainer["map"];
         var background:DisplayObject = map["background"];
         var waves:DisplayObjectContainer = map["content"]["waves"];
         clip.x = Utils.randNumInRange(x + 100,x + background.width - 100);
         clip.y = Utils.randNumInRange(150,background.height - 150);
         clip.mouseChildren = false;
         clip.mouseEnabled = false;
         waves.addChildAt(clip,0);
         for(i = 1; i <= 3; )
         {
            entity = EntityUtils.createSpatialEntity(this,clip["wave" + i]);
            entity.add(new SpatialAddition());
            wave = new WaveMotion();
            wave.data.push(new WaveMotionData("scaleY",0.5,2,"sin",i,true));
            entity.add(wave);
            i++;
         }
      }
      
      private function getIslandFromXml(islandXML:XML) : String
      {
         var islandName:String = null;
         var slashIndex:int = 0;
         trace(" Map :: getIslandFromXml :: looking for island in islandsXML : " + islandXML);
         if(islandXML.hasOwnProperty("islandFolder"))
         {
            islandName = DataUtils.getString(islandXML.islandFolder);
            slashIndex = islandName.lastIndexOf("/");
            if(slashIndex != -1)
            {
               islandName = islandName.slice(0,slashIndex);
            }
         }
         else if(DataUtils.validString(DataUtils.getString(islandXML.attribute("id"))))
         {
            islandName = DataUtils.getString(islandXML.attribute("id"));
         }
         else
         {
            islandName = DataUtils.getString(islandXML);
         }
         return islandName;
      }
      
      private function notificationLoaded(clip:MovieClip, text:String, entity:Entity) : void
      {
         var container:DisplayObjectContainer = null;
         var notification:Entity = null;
         var textfield:TextField = null;
         var bubble:DisplayObject = null;
         var island:Entity = null;
         var interaction:Interaction = null;
         if(clip)
         {
            clip.mouseChildren = false;
            clip.mouseEnabled = false;
            clip.scaleX = 0;
            clip.scaleY = 0;
            container = Display(entity.get(Display)).displayObject;
            container.addChild(clip);
            notification = EntityUtils.createSpatialEntity(this,clip);
            notification.add(new Id("notification"));
            notification.add(new Tween());
            EntityUtils.addParentChild(notification,entity);
            textfield = TextUtils.refreshText(TextField(clip.getChildByName("notification")));
            bubble = clip.getChildByName("bubble");
            textfield.mouseEnabled = false;
            textfield.autoSize = "left";
            textfield.htmlText = TextUtils.formatAsBlock(text);
            textfield.x = -textfield.width / 2;
            textfield.y = -textfield.height;
            bubble.x = textfield.x - 2;
            bubble.y = textfield.y - 2;
            bubble.width = textfield.width + 4;
            bubble.height = textfield.height + 4;
            island = EntityUtils.getChildById(entity,"island");
            interaction = island.get(Interaction);
            interaction.over.add(notificationIn);
            interaction.out.add(notificationOut);
         }
      }
      
      private function notificationIn(entity:Entity) : void
      {
         var notification:Entity = EntityUtils.getChildById(EntityUtils.getParent(entity),"notification");
         var tween:Tween = notification.get(Tween);
         var spatial:Spatial = notification.get(Spatial);
         tween.killAll();
         tween.to(spatial,(1 - spatial.scaleX) * 0.5,{
            "scaleX":1,
            "scaleY":1
         });
      }
      
      private function notificationOut(entity:Entity) : void
      {
         var notification:Entity = EntityUtils.getChildById(EntityUtils.getParent(entity),"notification");
         var tween:Tween = notification.get(Tween);
         var spatial:Spatial = notification.get(Spatial);
         tween.killAll();
         tween.to(spatial,(spatial.scaleX - 0) * 0.5,{
            "scaleX":0,
            "scaleY":0
         });
      }
   }
}

