package game.scenes.hub.town
{
   import ash.core.Entity;
   import com.greensock.easing.Cubic;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.creators.InteractionCreator;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import engine.managers.SoundManager;
   import engine.util.Command;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getQualifiedClassName;
   import game.components.animation.FSMControl;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterWander;
   import game.components.entity.character.Skin;
   import game.components.entity.character.part.SkinPart;
   import game.components.hit.Climb;
   import game.components.hit.Door;
   import game.components.hit.Platform;
   import game.components.motion.Edge;
   import game.components.motion.FollowTarget;
   import game.components.motion.Proximity;
   import game.components.motion.WaveMotion;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.components.ui.Button;
   import game.components.ui.Cursor;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.PlayerLocation;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.ads.AdData;
   import game.data.animation.entity.character.Disco;
   import game.data.animation.entity.character.Proud;
   import game.data.animation.entity.character.Score;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.Throw;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.character.LookParser;
   import game.data.comm.PopResponse;
   import game.data.profile.ProfileData;
   import game.data.scene.characterDialog.DialogData;
   import game.data.tutorials.ShapeData;
   import game.data.tutorials.StepData;
   import game.data.tutorials.TextData;
   import game.data.ui.GestureData;
   import game.managers.BundleManager;
   import game.managers.LanguageManager;
   import game.managers.ProfileManager;
   import game.managers.SceneManager;
   import game.managers.ads.AdManager;
   import game.managers.interfaces.IAdManager;
   import game.managers.interfaces.IIslandManager;
   import game.proxy.IDataStore2;
   import game.proxy.ITrackingManager;
   import game.proxy.TrackingManager;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.scene.template.CharacterGroup;
   import game.scene.template.ItemGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.ftue.intro.Intro;
   import game.scenes.ftue.shared.particles.ConfettiScene;
   import game.scenes.hub.HubEvents;
   import game.scenes.hub.arcade.Arcade;
   import game.scenes.hub.race.Race;
   import game.scenes.hub.town.wheelPopup.WheelPopup;
   import game.scenes.map.map.Map;
   import game.scenes.map.map.MapIslandLoader;
   import game.systems.actionChain.ActionChain;
   import game.systems.actionChain.actions.AnimationAction;
   import game.systems.actionChain.actions.CallFunctionAction;
   import game.systems.actionChain.actions.PanAction;
   import game.systems.actionChain.actions.TalkAction;
   import game.systems.actionChain.actions.WaitAction;
   import game.systems.motion.ProximitySystem;
   import game.systems.motion.WaveMotionSystem;
   import game.ui.elements.ConfirmationDialogBox;
   import game.ui.hud.Hud;
   import game.ui.hud.HudPopBrowser;
   import game.ui.popup.IslandEndingPopup;
   import game.ui.tutorial.TutorialGroup;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.ProxyUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TweenUtils;
   import game.util.Utils;
   import game.utils.AdUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.initializers.BitmapImage;
   import org.flintparticles.common.initializers.ColorsInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.common.initializers.ScaleImageInit;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.DeathZone;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   import org.flintparticles.twoD.zones.Zone2D;
   import org.osflash.signals.Signal;
   
   public class Town extends PlatformerGameScene
   {
      
      public const CAROUSEL_WIDTH:int = 501;
      
      public const CAROUSEL_HEIGHT:int = 263;
      
      public const CAROUSEL_DELAY:int = 10;
      
      private var _events:HubEvents;
      
      private var _isBundlesContentLoaded:Boolean = false;
      
      private var _isSmartFoxConnected:Boolean = false;
      
      private var _pilot:Entity;
      
      private var _blimp:Entity;
      
      private var _carouselLoadCounter:int;
      
      private var _hasBillboard:Boolean = false;
      
      private var _currentSlot:int = 0;
      
      private var _slots:Array = [true,false,false,false,false,false];
      
      private var _platformFilesLoaded:Boolean = false;
      
      private var _charGroup:CharacterGroup;
      
      private var _confetti:ConfettiScene;
      
      private var _confettiEmitter:Entity;
      
      private var _officiate:Entity;
      
      public var tutorial:TutorialGroup;
      
      public const TUTORIAL_ALPHA:Number = 0.65;
      
      private const LAST_SPIN_DATE:String = "lastSpinDate";
      
      private var daysSinceLastSpin:int = -1;
      
      private var testingWheel:Boolean = false;
      
      private var spunAlready:Boolean = false;
      
      private const TEST_WHEEL:String = "test_wheel";
      
      private const DAYS_PER_MONTH:Array = [31,28,31,30,31,30,31,31,30,31,30,31];
      
      private const DAYS_PER_MONTH_LEAP_YEAR:Array = [31,29,31,30,31,30,31,31,30,31,30,31];
      
      public function Town()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         this.groupPrefix = "scenes/hub/town/";
         super.init(container);
      }
      
      override protected function addGroups() : void
      {
         var filePrefix:String = null;
         if(!_platformFilesLoaded)
         {
            filePrefix = PlatformUtils.isMobileOS ? "mobile/" : "browser/";
            super.sceneDataManager.loadSceneConfiguration("scene.xml",super.groupPrefix + filePrefix,loadPlatformSpecificMerge);
         }
         else
         {
            super.addGroups();
         }
      }
      
      private function loadPlatformSpecificMerge(files:Array) : void
      {
         _platformFilesLoaded = true;
         var filePrefix:String = PlatformUtils.isMobileOS ? "mobile/" : "browser/";
         super.sceneDataManager.mergeSceneFiles(files,super.groupPrefix + filePrefix,super.groupPrefix);
         super.addGroups();
      }
      
      override public function load() : void
      {
         var islandManager:IIslandManager = null;
         super.load();
         if(PlatformUtils.inBrowser)
         {
            islandManager = shellApi.islandManager;
            if(getQualifiedClassName(islandManager.hudGroupClass) != getQualifiedClassName(HudPopBrowser))
            {
               islandManager.hudGroupClass = HudPopBrowser;
            }
         }
      }
      
      override public function loaded() : void
      {
         var soundManager:SoundManager = null;
         var i:int = 0;
         _events = super.events as HubEvents;
         super.loaded();
         this.addSystem(new WaveMotionSystem());
         this.addSystem(new ProximitySystem());
         this.setupRocks();
         this.setupBarberPole();
         this.setupCarousel();
         this.setupChimney();
         this.setupStore();
         this.setupArcade();
         this.setupIsland();
         this.setupBlimp();
         this.setupTailor();
         this.setupDJ();
         this.setupPlayerBridgePosition();
         this.setupBundleNPCWithRandomBundleLook();
         _charGroup = getGroupById("characterGroup") as CharacterGroup;
         if(!shellApi.getManager(BundleManager))
         {
            shellApi.addManager(new BundleManager());
         }
         shellApi.eventTriggered.add(onEventTriggered);
         if(shellApi.checkEvent("show_ftue_ending"))
         {
            shellApi.removeEvent("tutorial_started");
            showFtueEnding();
         }
         else
         {
            this.setupForTutorial();
         }
         if(PlatformUtils.isMobileOS)
         {
            removeEntity(getEntityById("wheelGuy"));
         }
         else
         {
            soundManager = shellApi.getManager(SoundManager) as SoundManager;
            soundManager.cache("effects/coins_large_rustle_01.mp3");
            soundManager.cache("effects/CrowdCheer_01.mp3");
            soundManager.cache("effects/mini_game_win.mp3");
            for(i = 1; i <= 4; )
            {
               soundManager.cache("effects/coin_toss_0" + i + ".mp3");
               i++;
            }
            checkLastSpinData();
            createWheelInteraction();
         }
         changeAdventurerSex();
         isPLayerByMiniGame();
         if(shellApi.checkEvent("racer_next_con1") && !shellApi.checkHasItem("3496","store"))
         {
            shellApi.getItem("3496","store");
         }
      }
      
      private function createWheelInteraction() : void
      {
         var wheelGuy:Entity = getEntityById("wheelGuy");
         var clip:MovieClip = new MovieClip();
         var pos:Point = EntityUtils.getPosition(wheelGuy);
         clip.x = pos.x - 125;
         clip.y = pos.y + 25;
         clip.graphics.beginFill(0,0);
         clip.graphics.drawRect(-75,-200,150,200);
         var entity:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         InteractionCreator.addToEntity(entity,["click"]);
         var interaction:SceneInteraction = new SceneInteraction();
         interaction.reached.add(talkToWheelGuy);
         entity.add(interaction);
         ToolTipCreator.addToEntity(entity);
         interaction = wheelGuy.get(SceneInteraction);
         interaction.reached.add(stahpTalking);
      }
      
      private function stahpTalking(player:Entity, wheelGuy:Entity) : void
      {
         EntityUtils.removeAllWordBalloons(this,player);
      }
      
      private function talkToWheelGuy(... args) : void
      {
         SceneInteraction(getEntityById("wheelGuy").get(SceneInteraction)).activated = true;
      }
      
      private function getDay() : int
      {
         var i:int = 0;
         var date:Date = new Date();
         var day:int = date.date;
         var daysPerMonth:Array = date.fullYear % 4 == 0 ? DAYS_PER_MONTH_LEAP_YEAR : DAYS_PER_MONTH;
         for(i = 0; i < date.month; )
         {
            day += daysPerMonth[i];
            i++;
         }
         return day;
      }
      
      private function checkLastSpinData() : void
      {
         shellApi.getUserField("lastSpinDate",null,lastSpinDateWas,true);
      }
      
      private function lastSpinDateWas(data:*) : void
      {
         var day:int = getDay();
         var previousSpin:int = DataUtils.getNumber(data);
         if(!isNaN(previousSpin))
         {
            daysSinceLastSpin = data - previousSpin;
            if(daysSinceLastSpin < 0)
            {
               daysSinceLastSpin == 0;
            }
         }
         spunAlready = day == previousSpin;
         trace("last spin number: " + previousSpin + " today\'s spin number: " + day);
         if(getEntityById("wheelGuy"))
         {
            setWheelGuyDialog();
         }
      }
      
      private function setWheelGuyDialog() : void
      {
         var dialog:Dialog = getEntityById("wheelGuy").get(Dialog);
         var saveBtn:Entity = (super.getGroupById("hud") as Hud).getButtonById("Save");
         if(!PlatformUtils.isMobileOS && shellApi.profileManager.active.isGuest && saveBtn)
         {
            dialog.setCurrentById("not_registered");
         }
         else if(!spunAlready || testingWheel)
         {
            dialog.setCurrentById("spin");
         }
         else
         {
            dialog.setCurrentById("nospin");
         }
      }
      
      private function isPLayerByMiniGame() : void
      {
         var xml:XML = null;
         var offsetX:Number = NaN;
         var offsetY:Number = NaN;
         var playerSpatial:Spatial = null;
         var diffX:Number = NaN;
         var racer:Entity = getEntityById("racer");
         if(sceneData.data.indexOf("mini_game.xml") != -1 && racer)
         {
            xml = shellApi.getFile(shellApi.dataPrefix + this.groupPrefix + "mini_game.xml");
            for each(var layer:XML in xml.layers.layer)
            {
               if(layer.attribute("id") == "MiniGame")
               {
                  offsetX = DataUtils.getNumber(layer.child("offsetX"));
                  offsetY = DataUtils.getNumber(layer.child("offsetY"));
                  playerSpatial = player.get(Spatial);
                  diffX = playerSpatial.x - offsetX;
                  if(diffX >= 0 && diffX <= 300 && Math.abs(playerSpatial.y - offsetY) < 100)
                  {
                     racer.get(Dialog).sayCurrent();
                  }
                  return;
               }
            }
         }
      }
      
      private function setupSnow() : void
      {
         var shape:Shape = new Shape();
         shape.graphics.beginFill(16777215,0.5);
         shape.graphics.drawCircle(0,0,3);
         shape.graphics.endFill();
         var bitmapData:BitmapData = BitmapUtils.createBitmapData(shape);
         var width:Number = this.shellApi.viewportWidth;
         var height:Number = this.shellApi.viewportHeight;
         var rectangle:Rectangle = new Rectangle(-50,0,width + 100,height);
         this.createScreenSideSnow(bitmapData,rectangle,20,new LineZone(new Point(0,0),new Point(width,0)));
         this.createScreenSideSnow(bitmapData,rectangle,20,new LineZone(new Point(0,0),new Point(0,height)));
         this.createScreenSideSnow(bitmapData,rectangle,20,new LineZone(new Point(width,0),new Point(width,height)));
      }
      
      private function createScreenSideSnow(bitmapData:BitmapData, rectangle:Rectangle, rate:Number, positionZone:Zone2D) : void
      {
         var emitter:Emitter2D = new Emitter2D();
         emitter.counter = new Steady(rate);
         emitter.addInitializer(new BitmapImage(bitmapData,true));
         emitter.addInitializer(new ScaleImageInit(0.5,1.5));
         emitter.addInitializer(new Velocity(new RectangleZone(-100,100,100,200)));
         emitter.addInitializer(new Position(positionZone));
         emitter.addAction(new Move());
         emitter.addAction(new DeathZone(new RectangleZone(rectangle.left,rectangle.top,rectangle.right,rectangle.bottom),true));
         emitter.addAction(new RandomDrift(100,100));
         EmitterCreator.createSceneWide(this,emitter);
      }
      
      private function setupPlayerBridgePosition() : void
      {
         var sceneContainsHub:Boolean = false;
         var sceneContainsHubCommon:Boolean = false;
         var spatial:Spatial = null;
         var sceneManager:SceneManager = this.shellApi.sceneManager;
         var prevScene:String = sceneManager.previousScene;
         if(prevScene)
         {
            sceneContainsHub = prevScene.indexOf(".hub.") > -1;
            sceneContainsHubCommon = prevScene.indexOf("HubCommon") > -1;
            if(!(sceneContainsHub || sceneContainsHubCommon))
            {
               spatial = player.get(Spatial) as Spatial;
               spatial.x = sceneData.startPosition.x;
               spatial.y = 400;
            }
         }
      }
      
      private function setupBundleNPCWithRandomBundleLook() : void
      {
         var bundleIndex:int = Utils.randInRange(1,2);
         this.shellApi.loadFile(shellApi.dataPrefix + "bundles/" + "winter" + bundleIndex + "/bundle.xml",onBundleXMLLoaded);
      }
      
      private function onBundlesXMLLoaded(xml:XML) : void
      {
         var bundlesXML:XMLList = null;
         var bundleXML:XML = null;
         var activeBundles:Array = null;
         var id:String = null;
         if(xml)
         {
            bundlesXML = XML(xml.target).child("bundle");
            activeBundles = [];
            for each(bundleXML in bundlesXML)
            {
               if(bundleXML.attribute("active") == "true")
               {
                  activeBundles.push(bundleXML);
               }
            }
            if(activeBundles.length > 0)
            {
               bundleXML = activeBundles[Utils.randInRange(0,activeBundles.length - 1)];
               id = bundleXML.attribute("id");
               this.shellApi.loadFile(shellApi.dataPrefix + "bundles/" + id + "/bundle.xml",onBundleXMLLoaded);
            }
         }
      }
      
      private function onBundleXMLLoaded(bundleXML:XML) : void
      {
         var playerGender:String = null;
         var cards:Array = null;
         var genders:Array = null;
         var cardSetsXML:XMLList = null;
         var cardSetGender:String = null;
         var cardsXML:XMLList = null;
         var index:int = 0;
         var id:String = null;
         if(bundleXML)
         {
            playerGender = this.shellApi.profileManager.active.gender;
            cards = [];
            genders = [];
            cardSetsXML = XML(bundleXML.cardSets).child("cardSet");
            for each(var cardSetXML:XML in cardSetsXML)
            {
               cardSetGender = cardSetXML.attribute("id");
               if(!(playerGender == "male" && cardSetGender == "female" || playerGender == "female" && cardSetGender == "male"))
               {
                  cardsXML = cardSetXML.child("card");
                  for each(var cardXML:XML in cardsXML)
                  {
                     cards.push(cardXML);
                     genders.push(cardSetXML.attribute("id"));
                  }
               }
            }
            if(cards.length > 0)
            {
               index = Utils.randInRange(0,cards.length - 1);
               id = cards[index];
               this.shellApi.loadFile(shellApi.dataPrefix + "items/store/item" + id + ".xml",onCardXMLLoaded,genders[index],bundleXML);
            }
         }
      }
      
      private function onCardXMLLoaded(cardXML:XML, gender:String, bundleXML:XML) : void
      {
         var looksXML:XMLList = null;
         var lookXML:XML = null;
         var lookData:LookData = null;
         if(cardXML)
         {
            if(!cardXML.hasOwnProperty("looks"))
            {
               this.onBundleXMLLoaded(bundleXML);
            }
            else
            {
               looksXML = XML(cardXML.looks).child("look");
               lookXML = looksXML[Utils.randInRange(0,looksXML.length() - 1)];
               lookData = LookParser.parseChar(lookXML);
               lookData.emptyAllFill();
               if(gender == "male" || gender == "female")
               {
                  lookData.applyAspect(new LookAspectData("gender",gender));
               }
               SkinUtils.applyLook(this.getEntityById("bundleNpc"),lookData);
            }
         }
      }
      
      private function setupTailor() : void
      {
         var tailor:Entity = this.getEntityById("tailor");
         var proximity:Proximity = new Proximity(500,this.player.get(Spatial));
         proximity.entered.add(this.tailorTalkToPlayer);
         tailor.add(proximity);
      }
      
      private function tailorTalkToPlayer(tailor:Entity) : void
      {
         Dialog(tailor.get(Dialog)).sayById("step_inside");
         tailor.remove(Proximity);
      }
      
      private function setupDJ() : void
      {
         var dj:Entity = null;
         var proximity:Proximity = null;
         if(!this.shellApi.checkEvent("talked_to_dj"))
         {
            dj = this.getEntityById("dj");
            proximity = new Proximity(300,this.player.get(Spatial));
            proximity.entered.add(this.arcadeNPCTalkToPlayer);
            dj.add(proximity);
         }
         this.setDJDefaultDialog();
      }
      
      private function setDJDefaultDialog() : void
      {
         var dj:Entity = this.getEntityById("dj");
         if(this.shellApi.checkEvent("talked_to_dj"))
         {
            CharUtils.setDialogCurrent(dj,"dj_questions");
         }
      }
      
      private function arcadeNPCTalkToPlayer(dj:Entity) : void
      {
         this.shellApi.completeEvent("talked_to_dj");
         Dialog(dj.get(Dialog)).sayById("join");
         dj.remove(Proximity);
      }
      
      private function setupForTutorial() : void
      {
         var dialog:Dialog = null;
         _pilot = super.getEntityById("amelia");
         _pilot.get(Dialog).replaceKeyword("[Player Name]",shellApi.profileManager.active.avatarName);
         if(super.shellApi.checkEvent("ftue_tutorial_completed"))
         {
            removeAirplane();
            return;
         }
         if(shellApi.profileManager.active.isGuest && !shellApi.checkEvent("tutorial_started"))
         {
            shellApi.triggerEvent("new_user");
         }
         if(shellApi.profileManager.active.isGuest)
         {
            if(!super.shellApi.checkEvent("ftue_tutorial_completed"))
            {
               removeBlimp(true);
               if(!shellApi.checkEvent("tutorial_started") && !shellApi.checkEvent("spoke_to_amelia"))
               {
                  EntityUtils.position(player,1650,780);
                  CharUtils.lockControls(player);
                  SceneUtil.delay(this,0.5,_pilot.get(Dialog).sayCurrent);
               }
               dialog = player.get(Dialog);
               dialog.start.add(Command.create(onWelcomeResponse,dialog));
            }
         }
      }
      
      private function startFTUE() : void
      {
         var profileManager:ProfileManager = null;
         var sceneName:String = null;
         var loc:PlayerLocation = null;
         var sceneClass:Class = null;
         SceneUtil.lockInput(this);
         if(!shellApi.checkEvent("tutorial_started"))
         {
            shellApi.completeEvent("tutorial_started");
            shellApi.loadScene(Intro);
         }
         else
         {
            profileManager = shellApi.profileManager;
            loc = profileManager.active.lastScene["ftue"];
            if(loc)
            {
               sceneName = loc.scene;
            }
            if(sceneName)
            {
               sceneClass = ClassUtils.getClassByName(sceneName);
               if(sceneClass)
               {
                  this.shellApi.loadScene(sceneClass);
                  return;
               }
            }
            shellApi.loadScene(Intro);
         }
      }
      
      private function removeAirplane() : void
      {
         var clip:MovieClip = _hitContainer["airplane_p"];
         if(clip && clip.parent == _hitContainer)
         {
            _hitContainer.removeChild(clip);
         }
      }
      
      private function removeBlimp(hard:Boolean) : void
      {
         if(_blimp)
         {
            if(hard)
            {
               removeEntity(_blimp);
               _blimp = null;
            }
            EntityUtils.lockSceneInteraction(getEntityById("doorMap"));
            getEntityById("climb").remove(Climb);
            getEntityById("blimpPlatform").remove(Platform);
         }
      }
      
      private function sayPopIs() : void
      {
         if(super.shellApi.checkEvent("tutorial_started"))
         {
            CharUtils.sayDialog(_pilot,"poptropica_is");
         }
         else
         {
            CharUtils.sayDialog(_pilot,"poptropica_is_new");
         }
      }
      
      private function onWelcomeResponse(data:DialogData, dialog:Dialog) : void
      {
         var labelValue:String = null;
         switch(data.id)
         {
            case "welcomeYes":
               labelValue = "Yes";
               break;
            case "welcomeNo":
               labelValue = "No";
         }
         if(labelValue)
         {
            dialog.start.remove(onWelcomeResponse);
            sendTrackingEvent("Welcome Dialogue","Tutorial1",labelValue);
         }
      }
      
      private function setupBlimp() : void
      {
         var door:Door = getEntityById("doorMap").get(Door) as Door;
         door.opening.addOnce(onGondolaEntered);
         _blimp = EntityUtils.createSpatialEntity(this,convertToBitmapSprite(_hitContainer["blimp"]).sprite);
         DisplayUtils.moveToTop(EntityUtils.getDisplayObject(_blimp));
      }
      
      private function onGondolaEntered(e:Entity) : void
      {
         sendTrackingEvent("uiEvent","Tutorial1","Click Blimp");
      }
      
      private function onEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var arcadeDoor:Entity = null;
         var actionChainArcade:ActionChain = null;
         var shopDoor:Entity = null;
         var actionChainShop:ActionChain = null;
         var hud:Hud = null;
         var adManager:AdManager = null;
         var dialogId:String = null;
         var adventurerDialog:Dialog = null;
         var scene:Class = null;
         var racer:Entity = null;
         if(event == "no_has_questions")
         {
            CharUtils.lockControls(player,false,false);
            shellApi.completeEvent("spoke_to_amelia");
         }
         if(event == "say_pop_is")
         {
            sayPopIs();
         }
         else if(event == "show_arcade")
         {
            arcadeDoor = this.getEntityById("doorArcade");
            actionChainArcade = new ActionChain(this);
            actionChainArcade.lockInput = true;
            actionChainArcade.addAction(new PanAction(arcadeDoor,0.03));
            actionChainArcade.addAction(new WaitAction(1));
            actionChainArcade.addAction(new PanAction(shellApi.player,0.07));
            actionChainArcade.lockInput = false;
            actionChainArcade.addAction(new TalkAction(_pilot,"arcade_shown"));
            actionChainArcade.execute();
         }
         else if(event == "show_shop")
         {
            shopDoor = this.getEntityById("doorShop");
            actionChainShop = new ActionChain(this);
            actionChainShop.lockInput = true;
            actionChainShop.addAction(new PanAction(shopDoor,0.04));
            actionChainShop.addAction(new WaitAction(1));
            actionChainShop.addAction(new PanAction(shellApi.player,0.07));
            actionChainShop.lockInput = false;
            actionChainShop.addAction(new TalkAction(_pilot,"shop_shown"));
            actionChainShop.execute();
         }
         else if(event == "open_realms")
         {
            hud = this.getGroupById("hud") as Hud;
            if(hud is HudPopBrowser)
            {
               hud.openHud();
               HudPopBrowser(hud).openRealms();
            }
         }
         else if(event == "talked_to_dj")
         {
            this.setDJDefaultDialog();
         }
         else if(event == "start_race" && !shellApi.checkEvent("show_ftue_ending") && !shellApi.checkEvent("ftue_tutorial_completed"))
         {
            shellApi.completeEvent("spoke_to_amelia");
            startFTUE();
         }
         else if(event == "play_save_tutorial")
         {
            showHowToSave();
         }
         else if(event == "said_more_to_adventure")
         {
            shellApi.completeEvent("more_adventure");
            shellApi.track("more_adventure");
            adManager = shellApi.getManager(IAdManager) as AdManager;
            dialogId = adManager.getCustomString(1);
            adventurerDialog = getEntityById("adventurer").get(Dialog);
            adventurerDialog.sayById(dialogId);
            adventurerDialog.replaceKeyword("[Island Name]",adManager.getCustomString(2));
         }
         else if(event == "show_blimp_tutorial")
         {
            SceneUtil.setCameraTarget(this,_blimp,true);
            SceneUtil.delay(this,0.5,showHowToMap);
            if(!shellApi.checkEvent("spoke_with_adventurer"))
            {
               shellApi.completeEvent("spoke_with_adventurer");
               shellApi.track("spoke_with_adventurer");
            }
         }
         else if(event == "said_yes_to_island")
         {
            if(!shellApi.checkEvent("spoke_with_adventurer"))
            {
               shellApi.completeEvent("spoke_with_adventurer");
               shellApi.track("spoke_with_adventurer");
            }
            scene = ClassUtils.getClassByName(AdManager(shellApi.adManager).getCustomString(3));
            shellApi.loadScene(scene);
         }
         else if(event == "agreed_race" || event == "agreed_record_race" || event == "agreed_more_race")
         {
            shellApi.loadScene(Race);
         }
         else if(event.indexOf("racer_next") != -1)
         {
            racer = getEntityById("racer");
            if(racer)
            {
               removeEntity(SkinUtils.getSkinPartEntity(racer,"item2"));
               CharUtils.setAnim(racer,Stand);
            }
         }
         if(event == "open_wheel")
         {
            addChildGroup(new WheelPopup(overlayContainer)).removed.addOnce(receivePrize);
            shellApi.track(event,daysSinceLastSpin);
         }
         if(event == "decline_wheel")
         {
            shellApi.track(event);
         }
      }
      
      private function receivePrize(wheelPopup:WheelPopup) : void
      {
         if(wheelPopup.prize == null)
         {
            trace("something ain\'t right");
            return;
         }
         shellApi.setUserField("lastSpinDate",getDay(),null,true);
         if(!testingWheel)
         {
            Dialog(getEntityById("wheelGuy").get(Dialog)).setCurrentById("nospin");
         }
         if(wheelPopup.prize.id == "grandPrize")
         {
            AudioUtils.play(this,"effects/mini_game_win.mp3");
            AudioUtils.play(this,"effects/CrowdCheer_01.mp3");
            CharUtils.setAnim(player,Proud);
            if(wheelPopup.prize.unique)
            {
               Timeline(player.get(Timeline)).handleLabel("ending",Command.create(shellApi.showItem,wheelPopup.prize.prize,"store"));
            }
            else
            {
               SceneUtil.getCoins(this,int(wheelPopup.prize.prize) / 5,player);
            }
         }
         else if(wheelPopup.prize.unique)
         {
            shellApi.showItem(wheelPopup.prize.prize,"store");
         }
         else
         {
            SceneUtil.getCoins(this,int(wheelPopup.prize.prize) / 5,player);
         }
      }
      
      public function showFinalPopup(response:PopResponse = null) : void
      {
         SceneUtil.lockInput(this,false);
         var popup:IslandEndingPopup = new IslandEndingPopup(this.overlayContainer);
         popup.hasContinueButton = true;
         this.addChildGroup(popup);
         popup.ready.addOnce(onEndingPopupReady);
      }
      
      private function onEndingPopupReady(group:Group) : void
      {
         var popup:IslandEndingPopup = null;
         if(group is IslandEndingPopup)
         {
            popup = group as IslandEndingPopup;
            popup.closeButtonInclude = true;
            popup.clicked.addOnce(onPopupButtonClicked);
            popup.removed.addOnce(onIslandCompletePopupClosed);
         }
      }
      
      private function onPopupButtonClicked(btn:Entity) : void
      {
         var choiceAKALabelName:String = null;
         var btnID:String = (btn.get(Id) as Id).id;
         var eventAKAActionName:String = "Collected Medallion";
         var clusterAKACategoryName:String = "Tutorial1";
         switch(btnID)
         {
            case "islandButton":
               choiceAKALabelName = "Explore More Islands";
               break;
            case "storeButton":
               choiceAKALabelName = "Visit the Store";
               break;
            case "continueButton":
               choiceAKALabelName = "Continue Playing";
         }
         if(choiceAKALabelName)
         {
            sendTrackingEvent(eventAKAActionName,clusterAKACategoryName,choiceAKALabelName);
         }
      }
      
      private function onIslandCompletePopupClosed(... args) : void
      {
         CharUtils.sayDialog(_pilot,"island_popup_closed");
      }
      
      private function setupStore() : void
      {
         var doorShop:Entity = null;
         if(PlatformUtils.inBrowser)
         {
            doorShop = this.getEntityById("doorShop");
            SceneInteraction(doorShop.get(SceneInteraction)).reached = new Signal();
            SceneInteraction(doorShop.get(SceneInteraction)).reached.add(reachedDoorShop);
         }
      }
      
      private function reachedDoorShop(... p) : void
      {
         var text:String = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.hud.store","Are you sure you want to go to the Store?");
         var dialogBox:ConfirmationDialogBox = super.addChildGroup(new ConfirmationDialogBox(1,"\r" + text,openStore,null,true)) as ConfirmationDialogBox;
         dialogBox.darkenBackground = true;
         dialogBox.init(super.overlayContainer);
      }
      
      private function openStore(... p) : void
      {
         (shellApi.siteProxy as DataStoreProxyPopBrowser).loadAS2Section("stats","");
      }
      
      private function setupArcade() : void
      {
         var door:Door = null;
         var arcadeDoor:Entity = this.getEntityById("doorArcade");
         if(arcadeDoor && !PlatformUtils.inBrowser)
         {
            door = arcadeDoor.get(Door);
            door.data.label.text = "Arcade";
            door.data.destinationScene = "game.scenes.hub.arcade.Arcade";
            SceneInteraction(arcadeDoor.get(SceneInteraction)).reached = new Signal();
            SceneInteraction(arcadeDoor.get(SceneInteraction)).reached.add(tryEnterArcade);
         }
      }
      
      public function tryEnterArcade(... p) : void
      {
         shellApi.sceneManager.gotoMultiplayerScene(Arcade);
      }
      
      private function setupReporter() : void
      {
         var entity:Entity = this.getEntityById("reporter");
         var dialog:Dialog = entity.get(Dialog);
         dialog.replaceKeyword("[PlayerName]",this.shellApi.profileManager.active.avatarName);
         var sceneInteraction:SceneInteraction = entity.get(SceneInteraction);
         sceneInteraction.reached.removeAll();
         sceneInteraction.reached.add(this.sayNewsDialog);
         var proximity:Proximity = new Proximity(600,this.player.get(Spatial));
         proximity.entered.add(this.sayProximityDialog);
         entity.add(proximity);
      }
      
      private function sayProximityDialog(reporter:Entity) : void
      {
         var dialog:Dialog = reporter.get(Dialog);
         var skinPart:SkinPart = SkinUtils.getSkinPart(this.player,"overshirt");
         if(skinPart)
         {
            if(String(skinPart.value).indexOf("medal") != -1)
            {
               dialog.sayById("medallion");
            }
            else
            {
               dialog.sayById("secrets");
            }
         }
         else
         {
            dialog.sayById("secrets");
         }
      }
      
      private function sayNewsDialog(player:Entity, reporter:Entity) : void
      {
         var dialog:Dialog = reporter.get(Dialog);
         dialog.sayById("random" + Utils.randInRange(1,4));
      }
      
      private function setupDailyPop() : void
      {
         var entity:Entity = this.getEntityById("dailyPopInteraction");
         var sceneInteraction:SceneInteraction = entity.get(SceneInteraction);
         sceneInteraction.reached.add(this.showDailyPop);
      }
      
      private function showDailyPop(player:Entity, viewfinder:Entity) : void
      {
      }
      
      private function setupIsland() : void
      {
         var loc:PlayerLocation = null;
         var urlData:Object = null;
         var previousScene:String = null;
         var _loc3_:String = null;
         var mapIslandLoader:MapIslandLoader = null;
         var islandBanner:DisplayObject = this._hitContainer["islandBanner"];
         islandBanner.visible = false;
         var profile:ProfileData = shellApi.profileManager.active;
         var previousIsland:String = profile.previousIsland;
         if(DataUtils.validString(previousIsland))
         {
            if(previousIsland.indexOf("pop://") == 0)
            {
               loc = PlayerLocation.instanceFromPopURL(previousIsland);
               urlData = ProxyUtils.parsePopURL(previousIsland);
               previousIsland = ProxyUtils.AS3IslandNameFromAS2IslandName(urlData.island);
               profile.lastScene[previousIsland] = loc;
            }
            if(!(previousIsland == "hub" || previousIsland == "map" && previousIsland == "start"))
            {
               previousScene = profile.lastScene[previousIsland];
               if(!previousScene)
               {
                  return;
               }
               previousIsland = previousIsland.replace(/[0-9]+$/,"Episodic");
               _loc3_ = this.shellApi.assetPrefix + "scenes/map/map/islands/";
               mapIslandLoader = new MapIslandLoader(this,previousIsland);
               mapIslandLoader.loaded.add(islandLoaded);
               mapIslandLoader.load();
            }
         }
      }
      
      private function islandLoadedOld(clip:MovieClip) : void
      {
         var scale:Number = NaN;
         var container:DisplayObjectContainer = null;
         var entity:Entity = null;
         var wave:WaveMotion = null;
         var islandBanner:DisplayObject = this._hitContainer["islandBanner"];
         if(clip)
         {
            islandBanner.visible = true;
            scale = 1;
            if(PerformanceUtils.qualityLevel >= 50)
            {
               container = this.getEntityById("backdrop").get(Display).displayObject;
               container.mouseChildren = true;
               scale = 1.2;
               clip.x = 1450;
               clip.y = 1050;
               clip.scaleX = clip.scaleY = scale;
               container.addChild(clip);
               islandBanner.x = 1450;
               islandBanner.y = 880;
               container.addChild(islandBanner);
            }
            else
            {
               clip.x = 1575;
               clip.y = 1050;
               this._hitContainer.addChild(clip);
               this._hitContainer.addChild(islandBanner);
            }
            ButtonCreator.createButtonEntity(clip,this,this.islandClicked,null,null,null,true,true,scale);
            entity = EntityUtils.createSpatialEntity(this,islandBanner);
            entity.add(new SpatialAddition());
            wave = new WaveMotion();
            wave.add(new WaveMotionData("y",7,1.6,"sin",0,true));
            entity.add(wave);
         }
         else
         {
            islandBanner.parent.removeChild(islandBanner);
         }
      }
      
      private function islandLoaded(mapIslandLoader:MapIslandLoader) : void
      {
         var entity:Entity = null;
         var display:DisplayObject = null;
         var spatial:Spatial = null;
         var scale:Number = NaN;
         var container:DisplayObjectContainer = null;
         var island:Entity = null;
         var button:Button = null;
         var interaction:Interaction = null;
         var banner:Entity = null;
         var wave:WaveMotion = null;
         var islandBanner:DisplayObject = this._hitContainer["islandBanner"];
         if(mapIslandLoader.entity)
         {
            entity = mapIslandLoader.entity;
            display = Display(entity.get(Display)).displayObject;
            spatial = entity.get(Spatial);
            islandBanner.visible = true;
            scale = 1;
            if(PerformanceUtils.qualityLevel >= 50)
            {
               container = this.getEntityById("backdrop").get(Display).displayObject;
               container.mouseChildren = true;
               scale = 1.2;
               spatial.x = 1450;
               spatial.y = 1050;
               spatial.scaleX = spatial.scaleY = scale;
               container.addChild(display);
               islandBanner.x = 1450;
               islandBanner.y = 880;
               container.addChild(islandBanner);
            }
            else
            {
               spatial.x = 1575;
               spatial.y = 1030;
               this._hitContainer.addChild(display);
               this._hitContainer.addChild(islandBanner);
            }
            island = EntityUtils.getChildById(entity,"island");
            button = island.get(Button);
            button.value = mapIslandLoader.islandXML;
            interaction = island.get(Interaction);
            interaction.click.add(islandClicked);
            banner = EntityUtils.createSpatialEntity(this,islandBanner);
            banner.add(new SpatialAddition());
            wave = new WaveMotion();
            wave.add(new WaveMotionData("y",7,1.6,"sin",0,true));
            banner.add(wave);
         }
         else
         {
            islandBanner.parent.removeChild(islandBanner);
         }
      }
      
      private function islandClicked(entity:Entity) : void
      {
         var URLData:Object = null;
         var proxy:IDataStore2 = null;
         var profile:ProfileData = shellApi.profileManager.active;
         var destination:String = profile.previousIsland;
         if(destination.indexOf("pop://") == 0)
         {
            URLData = ProxyUtils.parsePopURL(destination);
            proxy = shellApi.siteProxy;
            if((proxy as Object).hasOwnProperty("loadAS2Section"))
            {
               proxy["loadAS2Section"]("gameplay",URLData.island,URLData.room,URLData.playerX,URLData.playerY);
            }
         }
         else
         {
            AS3IslandClicked(entity);
         }
      }
      
      private function AS3IslandClicked(entity:Entity) : void
      {
         var previousScene:String = null;
         var sceneClass:Class = null;
         var profile:ProfileData = shellApi.profileManager.active;
         try
         {
            previousScene = (profile.lastScene[profile.previousIsland] as PlayerLocation).scene;
            trace("We\'re going to try to make something of",previousScene);
            if(DataUtils.validString(previousScene))
            {
               sceneClass = ClassUtils.getClassByName(previousScene);
               this.shellApi.loadScene(sceneClass,NaN,NaN,null,NaN,NaN,onIslandLoadFailure);
            }
            else
            {
               onIslandLoadFailure();
            }
         }
         catch(error:Error)
         {
            onIslandLoadFailure();
         }
      }
      
      private function onIslandLoadFailure() : void
      {
         trace(this,":: ERROR :: onIslandLoadFailure : was an error trying to redirect to last scene, redirecting to map.");
         var mapClass:Class = shellApi.islandManager.gameData.mapClass;
         this.shellApi.loadScene(mapClass);
      }
      
      private function setupRocks() : void
      {
         var entity:Entity = null;
         var wave:WaveMotion = null;
         var index:int = 0;
         var display:DisplayObject = null;
         for(index = 1; index <= 12; )
         {
            display = this._hitContainer.getChildByName("rock" + index);
            if(display)
            {
               if(PlatformUtils.isMobileOS)
               {
                  display = this.convertToBitmapSprite(display,null,true,PerformanceUtils.defaultBitmapQuality).sprite;
               }
               entity = EntityUtils.createSpatialEntity(this,display);
               entity.add(new SpatialAddition());
               wave = new WaveMotion();
               wave.data.push(new WaveMotionData("y",5,Utils.randNumInRange(0.01,0.025),"sin",Utils.randNumInRange(0,1)));
               wave.data.push(new WaveMotionData("rotation",10,Utils.randNumInRange(0.01,0.025),"sin",Utils.randNumInRange(0,1)));
               entity.add(wave);
            }
            index++;
         }
      }
      
      private function setupBarberPole() : void
      {
         var entity:Entity = EntityUtils.createSpatialEntity(this,this._hitContainer["barberPole"]);
         BitmapTimelineCreator.convertToBitmapTimeline(entity);
         entity.get(Timeline).play();
      }
      
      private function setupChimney() : void
      {
         var emitter2D:Emitter2D = new Emitter2D();
         emitter2D.counter = new Random(4,8);
         emitter2D.addInitializer(new ImageClass(Blob,[20]));
         emitter2D.addInitializer(new ScaleImageInit(0.7,1.5));
         emitter2D.addInitializer(new Position(new LineZone(new Point(-20,0),new Point(20,0))));
         emitter2D.addInitializer(new Velocity(new LineZone(new Point(0,-40),new Point(0,-80))));
         emitter2D.addInitializer(new Lifetime(2,3));
         emitter2D.addInitializer(new ColorsInit([4473924,5592405,6710886,7829367]));
         emitter2D.addAction(new Age());
         emitter2D.addAction(new Move());
         emitter2D.addAction(new RandomDrift(50,50));
         emitter2D.addAction(new ScaleImage(0.5,1.5));
         emitter2D.addAction(new Fade(1,0));
         emitter2D.addAction(new Accelerate(80,-40));
         var entity:Entity = EmitterCreator.create(this,this._hitContainer,emitter2D,0,0,null,"chimney");
         var spatial:Spatial = entity.get(Spatial);
         spatial.x = 2790;
         spatial.y = 165;
         entity.add(new Sleep());
      }
      
      private function sendTrackingEvent(eventAKAActionName:String, clusterAKACategoryName:String, choiceAKALabelName:String) : void
      {
         var trackingManager:TrackingManager = shellApi.getManager(ITrackingManager) as TrackingManager;
         if(trackingManager)
         {
            trackingManager.trackEvent(eventAKAActionName,{
               "cluster":clusterAKACategoryName,
               "choice":choiceAKALabelName
            });
         }
      }
      
      private function setupCarousel() : void
      {
         var i:int = 0;
         var adData:AdData = null;
         var path:String = null;
         var carouselContainer:DisplayObjectContainer = this._hitContainer["carousel"];
         carouselContainer.mouseChildren = false;
         carouselContainer.mouseEnabled = true;
         var hasSlots:Boolean = false;
         for(i = 1; i != 6; )
         {
            if(shellApi.adManager)
            {
               adData = AdManager(shellApi.adManager).getCarouselSlot(i);
               if(adData && adData.campaign_file2)
               {
                  hasSlots = true;
                  path = super.shellApi.assetPrefix + this.groupPrefix + "carousel/" + adData.campaign_file2;
                  shellApi.loadFileWithServerFallback(path,carouselImageLoaded,i,adData);
                  _carouselLoadCounter++;
               }
            }
            i++;
         }
         if(hasSlots)
         {
            this._hitContainer["defaultBillboard"].visible = false;
         }
      }
      
      private function carouselImageLoaded(asset:DisplayObject, numSlot:int, adData:AdData) : void
      {
         var clip:MovieClip = null;
         var slot:MovieClip = null;
         _carouselLoadCounter--;
         if(asset == null)
         {
            trace("Town carousel image is null for slot " + numSlot);
         }
         else
         {
            _hasBillboard = true;
            _slots[numSlot] = true;
            trace("Town carousel image loaded in slot " + numSlot);
            clip = new MovieClip();
            clip.addChild(asset);
            clip.campaign_name = adData.campaign_name;
            clip.clickURL = adData.clickURL;
            slot = MovieClip(this._hitContainer["carousel"].addChild(clip));
            this._hitContainer["carousel"]["slot" + numSlot] = slot;
            slot.x = 9;
            slot.y = 9;
            slot.visible = false;
         }
         if(_carouselLoadCounter == 0)
         {
            carouselDoneLoading();
         }
      }
      
      private function carouselDoneLoading() : void
      {
         var carousel:Entity = null;
         var offset:Point = null;
         var interaction:Interaction = null;
         var count:int = 0;
         var i:int = 0;
         var carouselContainer:DisplayObjectContainer = this._hitContainer["carousel"];
         if(_hasBillboard)
         {
            carousel = EntityUtils.createSpatialEntity(this,carouselContainer,this._hitContainer);
            offset = new Point(250,131);
            ToolTipCreator.addToEntity(carousel,"click",null,offset);
            interaction = InteractionCreator.addToEntity(carousel,["click"],carouselContainer);
            interaction.click.add(carouselClick);
            _slots[0] = false;
            getNextSlot(true);
            count = 0;
            for(i = _slots.length - 1; i != 0; )
            {
               if(_slots[i])
               {
                  count++;
               }
               i--;
            }
            trace("Town carousel count: " + count);
            if(count > 1)
            {
               SceneUtil.addTimedEvent(this,new TimedEvent(AdManager(shellApi.adManager).carouselDelay,0,getNextSlot),"carouselTimer");
               setupDots(count);
            }
         }
         else
         {
            this._hitContainer["defaultBillboard"].visible = true;
         }
      }
      
      private function setupDots(count:int) : void
      {
         var slot:int = 0;
         var path:String = super.shellApi.assetPrefix + this.groupPrefix + "carousel/buttonSlide.swf";
         var pos:int = 0;
         for(slot = 0; slot != _slots.length; )
         {
            if(_slots[slot])
            {
               shellApi.loadFile(path,dotLoaded,pos,slot,count);
               pos++;
            }
            slot++;
         }
      }
      
      private function dotLoaded(clip:MovieClip, pos:int, slot:int, count:int) : void
      {
         var spacing:int = 50;
         var dot:MovieClip = MovieClip(this._hitContainer.addChild(clip));
         var carousel:MovieClip = this._hitContainer["carousel"];
         dot.y = carousel.y + 263 + 24;
         dot.x = carousel.x + (501 - (count - 1) * spacing) / 2 + pos * spacing;
         dot.scaleX = dot.scaleY = 0.5;
         var entity:Entity = ButtonCreator.createButtonEntity(clip,this,dotClicked,null,null,null,true,true);
         entity.add(new Id("dot" + slot));
         var button:Button = entity.get(Button);
         button.value = slot;
         if(pos == 0)
         {
            button.isSelected = true;
         }
      }
      
      private function dotClicked(entity:Entity) : void
      {
         var button:Button = entity.get(Button);
         if(_currentSlot != 0)
         {
            this._hitContainer["carousel"]["slot" + _currentSlot].visible = false;
            this.getEntityById("dot" + _currentSlot).get(Button).isSelected = false;
         }
         _currentSlot = button.value;
         this._hitContainer["carousel"]["slot" + _currentSlot].visible = true;
         button.isSelected = true;
         SceneUtil.getTimer(this,"carouselTimer").timedEvents[0].start();
      }
      
      private function getNextSlot(firstTime:Boolean = false) : void
      {
         if(_currentSlot != 0)
         {
            this._hitContainer["carousel"]["slot" + _currentSlot].visible = false;
            this.getEntityById("dot" + _currentSlot).get(Button).isSelected = false;
         }
         do
         {
            _currentSlot++;
            if(_currentSlot == _slots.length)
            {
               _currentSlot = 1;
            }
         }
         while(!_slots[_currentSlot]);
         this._hitContainer["carousel"]["slot" + _currentSlot].visible = true;
         if(!firstTime)
         {
            this.getEntityById("dot" + _currentSlot).get(Button).isSelected = true;
         }
      }
      
      private function carouselClick(entity:Entity) : void
      {
         var clip:MovieClip = this._hitContainer["carousel"]["slot" + _currentSlot];
         if(clip.clickURL && clip.clickURL != "")
         {
            if(clip.clickURL.substr(0,3) == "pop")
            {
               triggerSponsorSite();
            }
            else
            {
               AdManager.visitSponsorSite(shellApi,clip.campaign_name,triggerSponsorSite);
            }
         }
      }
      
      private function triggerSponsorSite() : void
      {
         var clip:MovieClip = this._hitContainer["carousel"]["slot" + _currentSlot];
         AdManager(shellApi.adManager.track(clip.campaign_name,"ClickCarousel","slot " + _currentSlot));
         AdUtils.openSponsorURL(shellApi,clip.clickURL);
      }
      
      private function showHowToMap() : void
      {
         tutorial = new TutorialGroup(overlayContainer);
         this.addChildGroup(tutorial);
         tutorial.createGesture(null);
         Cursor(super.shellApi.inputEntity.get(Cursor)).defaultType = "arrow";
         var stepDatas:Vector.<StepData> = new Vector.<StepData>();
         var shapes:Vector.<ShapeData> = new Vector.<ShapeData>();
         var texts:Vector.<TextData> = new Vector.<TextData>();
         var gestures:Vector.<GestureData> = new Vector.<GestureData>();
         var blimpLocation:Point = DisplayUtils.localToLocal(EntityUtils.getDisplayObject(_blimp),overlayContainer);
         shapes.push(new ShapeData("rectangle",new Point(blimpLocation.x - 100,blimpLocation.y - 25),200,100));
         texts.push(new TextData("Visit the islands of Poptropica. Each one has a unique adventure!","tutorialwhite",new Point(blimpLocation.x - 400,blimpLocation.y - 200),500));
         gestures.push(new GestureData("moveThenClick",blimpLocation,null,-1,1.5));
         var clickBlimp:StepData = new StepData("blimpClick",0.65,0,0,true,shapes,texts);
         tutorial.addStep(clickBlimp);
         tutorial.complete.addOnce(mapTutorialDone);
         tutorial.start();
      }
      
      private function mapTutorialDone(group:DisplayGroup) : void
      {
         SceneUtil.setCameraTarget(this,player,true);
         SceneUtil.lockInput(this,true);
         var blimpSpatial:Spatial = _blimp.get(Spatial);
         CharUtils.followPath(player,new <Point>[new Point(blimpSpatial.x,blimpSpatial.y + blimpSpatial.height / 2),new Point(blimpSpatial.x,blimpSpatial.y)],playerReachedTopBlimp);
      }
      
      private function playerReachedTopBlimp(... args) : void
      {
         getEntityById("doorMap").get(SceneInteraction).activated = true;
      }
      
      private function showFtueEnding() : void
      {
         removeBlimp(false);
         removeAirplane();
         setupConfetti();
         setupEntities();
         initAnimations();
         intro();
      }
      
      private function setupEntities() : void
      {
         characterInPlane(this.player,_blimp,"player","right",new Spatial(40,0));
         _pilot = characterInPlane(this.getEntityById("amelia"),_blimp,"amelia","right",new Spatial(-30,0));
         _officiate = this.getEntityById("officiate");
         EntityUtils.position(_blimp,1360,360);
         var tailor:Entity = getEntityById("tailor");
         EntityUtils.position(tailor,1200,925);
         tailor.remove(CharacterWander);
         MotionUtils.zeroMotion(tailor);
         CharUtils.setAnim(tailor,Stand);
         var dj:Entity = getEntityById("dj");
         EntityUtils.position(dj,2016,885);
         dj.remove(CharacterWander);
         MotionUtils.zeroMotion(dj);
         CharUtils.setAnim(dj,Stand);
         EntityUtils.position(getEntityById("bundleNpc"),1917,885);
         CharUtils.setDirection(player,true);
         Dialog(_pilot.get(Dialog)).replaceKeyword("[Player Name]",shellApi.profileManager.active.avatarName);
      }
      
      private function setupConfetti() : void
      {
         _confetti = new ConfettiScene();
         _confettiEmitter = EmitterCreator.create(this,this.overlayContainer,_confetti);
         _confetti.init(this.shellApi.camera.viewportWidth);
      }
      
      private function intro() : void
      {
         var itemGroup:ItemGroup = null;
         SkinUtils.setSkinPart(player,"overshirt","empty");
         if(shellApi.checkHasItem("medalHub"))
         {
            itemGroup = super.getGroupById("itemGroup") as ItemGroup;
            shellApi.removeItem("medalHub");
         }
         _officiate.get(Dialog).replaceKeyword("[Player Name]",shellApi.profileManager.active.avatarName);
         SceneUtil.lockInput(this);
         var actChain:ActionChain = new ActionChain(this);
         actChain.addAction(new CallFunctionAction(enter_blimp));
         actChain.addAction(new WaitAction(3));
         actChain.addAction(new CallFunctionAction(jumpOut_blimp));
         actChain.addAction(new WaitAction(2));
         actChain.addAction(new TalkAction(_officiate,"welcome1"));
         actChain.addAction(new CallFunctionAction(approachPlayer));
         actChain.addAction(new WaitAction(0.5));
         actChain.addAction(new TalkAction(_officiate,"award"));
         actChain.addAction(new CallFunctionAction(placeMedallion));
         actChain.addAction(new WaitAction(0.25));
         actChain.addAction(new CallFunctionAction(receiveMedallion));
         actChain.addAction(new TalkAction(_officiate,"award2"));
         actChain.addAction(new CallFunctionAction(awardMedallion));
         actChain.execute();
      }
      
      private function enter_blimp() : void
      {
         TweenUtils.entityTo(_blimp,Spatial,3,{
            "x":1775,
            "y":650,
            "ease":Cubic.easeOut
         });
      }
      
      private function reposition_blimp() : void
      {
         TweenUtils.entityTo(_blimp,Spatial,1,{
            "x":1837,
            "y":535,
            "ease":Cubic.easeIn
         });
      }
      
      private function jumpOut_blimp() : void
      {
         player.remove(FollowTarget);
         _pilot.remove(FollowTarget);
         _charGroup.addFSM(player);
         _charGroup.addFSM(_pilot);
         CharUtils.moveToTarget(player,1600,818);
         CharUtils.moveToTarget(_pilot,1710,818);
         reposition_blimp();
      }
      
      private function approachPlayer() : void
      {
         CharUtils.moveToTarget(_officiate,1550,818,false,null,new Point(30,30));
      }
      
      private function placeMedallion() : void
      {
         CharUtils.setDirection(_officiate,true);
         CharUtils.setAnim(_officiate,Throw);
      }
      
      private function receiveMedallion() : void
      {
         SkinUtils.setSkinPart(player,"overshirt","medal_ftue");
      }
      
      private function awardMedallion() : void
      {
         shellApi.removeItem("medalHub");
         shellApi.removeEvent("gotItem_" + "medalHub");
         var itemGroup:ItemGroup = super.getGroupById("itemGroup") as ItemGroup;
         itemGroup.showAndGetItem("medalHub",null,awarded);
      }
      
      private function awarded() : void
      {
         shellApi.removeEvent("show_ftue_ending");
         var actChain:ActionChain = new ActionChain(this);
         actChain.addAction(new CallFunctionAction(celebrate));
         actChain.addAction(new WaitAction(1));
         actChain.addAction(new CallFunctionAction(Command.create(CharUtils.setDirection,player,true)));
         actChain.addAction(new TalkAction(player,"thanks1"));
         actChain.addAction(new TalkAction(player,"thanks2"));
         actChain.addAction(new TalkAction(_pilot,"thanks3"));
         actChain.addAction(new AnimationAction(player,Proud));
         actChain.addAction(new WaitAction(1));
         actChain.addAction(new CallFunctionAction(endScene));
         actChain.execute();
      }
      
      private function endScene() : void
      {
         shellApi.triggerEvent("ftue_tutorial_completed",true);
         shellApi.track("ftue_tutorial_completed");
         SceneUtil.lockInput(this,false);
         var endingPopup:FirstIslandEndingPopup = new FirstIslandEndingPopup(overlayContainer);
         endingPopup.hasContinueButton = true;
         endingPopup.removed.addOnce(closedPopup);
         addChildGroup(endingPopup);
      }
      
      private function changeAdventurerSex() : void
      {
         var adventurer:Entity = getEntityById("adventurer");
         if(adventurer && adventurer.has(Skin))
         {
            if(shellApi.profileManager.active.gender == null)
            {
               shellApi.profileManager.active.gender = "male";
            }
            SkinUtils.setSkinPart(adventurer,"gender",shellApi.profileManager.active.gender);
         }
      }
      
      private function closedPopup(popup:FirstIslandEndingPopup) : void
      {
         var dj:Entity = null;
         if(popup.explore)
         {
            changeAdventurerSex();
            _confetti.counter.stop();
            dj = getEntityById("dj");
            CharUtils.moveToTarget(dj,4880,886).setDirectionOnReached("left");
            if(!dj.get(Proximity))
            {
               setupDJ();
            }
            CharUtils.moveToTarget(getEntityById("tailor"),580,910).setDirectionOnReached("right");
            CharUtils.moveToTarget(this.getEntityById("bundleNpc"),2300,900).setDirectionOnReached("left");
            CharUtils.moveToTarget(this.getEntityById("amelia"),1450,825).setDirectionOnReached("right");
            EntityUtils.lockSceneInteraction(getEntityById("doorMap"),false);
            getEntityById("climb").add(new Climb());
            getEntityById("blimpPlatform").add(new Platform());
            Sleep(_officiate.get(Sleep)).ignoreOffscreenSleep = true;
            _officiate.managedSleep = true;
            CharUtils.moveToTarget(_officiate,500,900,true,exitOfficiate);
            FSMControl(player.get(FSMControl)).active = true;
         }
      }
      
      private function exitOfficiate(entity:Entity) : void
      {
         removeEntity(entity);
      }
      
      private function gotoMap(confirm:Boolean) : void
      {
         SceneUtil.lockInput(this);
         if(confirm)
         {
            shellApi.completeEvent("explore_map");
            shellApi.track("explore_map");
            shellApi.loadScene(Map);
         }
         else
         {
            shellApi.completeEvent("explore_home_island");
            shellApi.track("explore_home_island");
            shellApi.loadScene(Town);
         }
      }
      
      private function characterInPlane(char:Entity, plane:Entity, name:String, direction:String = "right", offset:Spatial = null, stand:Boolean = true, underPlane:Boolean = true) : Entity
      {
         _charGroup.removeFSM(char);
         _charGroup.removeCollliders(char);
         char.add(new Motion());
         if(stand)
         {
            CharUtils.setAnim(char,Stand);
         }
         Spatial(char.get(Spatial)).rotation = 0;
         var followTarget:FollowTarget = new FollowTarget(plane.get(Spatial));
         if(offset)
         {
            followTarget.offset = new Point(offset.x,offset.y);
         }
         char.add(followTarget);
         Sleep(char.get(Sleep)).sleeping = false;
         Sleep(char.get(Sleep)).ignoreOffscreenSleep = true;
         Edge(char.get(Edge)).rectangle.height = 92;
         if(underPlane)
         {
            DisplayUtils.moveToOverUnder(Display(char.get(Display)).displayObject,Display(plane.get(Display)).displayObject,false);
         }
         return char;
      }
      
      private function celebrate() : void
      {
         _confetti.stream();
         CharUtils.setAnimSequence(this.getEntityById("dj"),new <Class>[Score,Disco]);
         CharUtils.setAnimSequence(getEntityById("tailor"),new <Class>[Score,Disco]);
         CharUtils.setAnimSequence(this.getEntityById("bundleNpc"),new <Class>[Score,Disco]);
      }
      
      private function initAnimations() : void
      {
         _charGroup.preloadAnimations(new <Class>[Proud,Disco,Score,Stand,Throw],this);
      }
      
      private function showHowToSave() : void
      {
         tutorial = new TutorialGroup(overlayContainer);
         tutorial.complete.addOnce(tutorialFinished);
         this.addChildGroup(tutorial);
         var saveBtn:Entity = (super.getGroupById("hud") as Hud).getButtonById("Save");
         var stepDatas:Vector.<StepData> = new Vector.<StepData>();
         var shapes:Vector.<ShapeData> = new Vector.<ShapeData>();
         var texts:Vector.<TextData> = new Vector.<TextData>();
         var saveBtnSpatial:Spatial = saveBtn.get(Spatial);
         shapes.push(new ShapeData("circle",new Point(saveBtnSpatial.x,saveBtnSpatial.y + super.shellApi.viewportHeight),60,60,null,null,null,saveBtn.get(Interaction)));
         texts.push(new TextData("Click the save button to create a username and password.","tutorialwhite",new Point(shellApi.viewportWidth - 450,saveBtnSpatial.y + super.shellApi.viewportHeight - 80),350));
         var clickHud:StepData = new StepData("save",0.65,0,1.5,true,shapes,texts,null,null);
         tutorial.addStep(clickHud);
         tutorial.start();
      }
      
      private function tutorialFinished(... args) : void
      {
         trace("Save Tutorial Finished");
      }
   }
}

