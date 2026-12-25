package game.scenes.photoBoothIsland.startScreen
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.systems.RenderSystem;
   import engine.systems.TweenSystem;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.entity.Sleep;
   import game.components.entity.collider.PlatformCollider;
   import game.components.motion.Edge;
   import game.components.motion.Threshold;
   import game.components.motion.WaveMotion;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.animation.entity.character.Run;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.character.PartDefaults;
   import game.data.display.BitmapWrapper;
   import game.data.profile.ProfileData;
   import game.scene.template.CharacterGroup;
   import game.scenes.photoBoothIsland.photoBoothScene.PhotoBoothScene;
   import game.scenes.photoBoothIsland.startScreen.components.Cloud;
   import game.scenes.photoBoothIsland.startScreen.components.Notification;
   import game.scenes.photoBoothIsland.startScreen.components.Outline;
   import game.scenes.photoBoothIsland.startScreen.groups.AgeGroup;
   import game.scenes.photoBoothIsland.startScreen.groups.CustomizerGroup;
   import game.scenes.photoBoothIsland.startScreen.groups.DialGroup;
   import game.scenes.photoBoothIsland.startScreen.groups.GenderGroup;
   import game.scenes.photoBoothIsland.startScreen.groups.LoginGroup;
   import game.scenes.photoBoothIsland.startScreen.groups.ProfileGroup;
   import game.scenes.photoBoothIsland.startScreen.groups.UserGroup;
   import game.scenes.photoBoothIsland.startScreen.systems.CloudSystem;
   import game.scenes.photoBoothIsland.startScreen.systems.NotificationSystem;
   import game.scenes.photoBoothIsland.startScreen.systems.OutlineSystem;
   import game.systems.input.InteractionSystem;
   import game.systems.motion.EdgeSystem;
   import game.systems.motion.ThresholdSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.systems.timeline.TimelineClipSystem;
   import game.systems.timeline.TimelineControlSystem;
   import game.systems.timeline.TimelineRigSystem;
   import game.systems.ui.ButtonSystem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.Utils;
   
   public class StartScreen extends Scene
   {
      
      private const NO_STATE:int = 0;
      
      private const USER_STATE:int = 1;
      
      private const LOGIN_STATE:int = 2;
      
      private const PROFILE_STATE:int = 3;
      
      private const GENDER_STATE:int = 4;
      
      private const AGE_STATE:int = 5;
      
      private const AGE_DIAL_STATE:int = 6;
      
      private const CUSTOMIZER_STATE:int = 7;
      
      private var state:int = 0;
      
      private var userGroup:UserGroup;
      
      private var loginGroup:LoginGroup;
      
      private var profileGroup:ProfileGroup;
      
      private var genderGroup:GenderGroup;
      
      private var ageGroup:AgeGroup;
      
      private var dialGroup:DialGroup;
      
      private var customizerGroup:CustomizerGroup;
      
      private var usetState:String;
      
      private var deleteProfileOnBack:Boolean = false;
      
      private var overwriteProfile:Boolean = false;
      
      private var inSky:Boolean = false;
      
      private var cloudOverlay:DisplayObject;
      
      private var notification:Entity;
      
      private var logo:Entity;
      
      private var background:Entity;
      
      private var backButton:Entity;
      
      private var clouds:Entity;
      
      private var cloud:Cloud;
      
      private var tween:Tween;
      
      private var partDefaults:PartDefaults = new PartDefaults();
      
      private var characterGroup:CharacterGroup;
      
      private var numCharacters:int = 0;
      
      private var TOTAL_CHARACTERS:Number = 10;
      
      private const MAX_PROFILES:int = 6;
      
      private var screen:MovieClip;
      
      private const NEW:String = "new";
      
      public function StartScreen()
      {
         super();
      }
      
      override public function destroy() : void
      {
         this.userGroup = null;
         this.loginGroup = null;
         this.profileGroup = null;
         this.genderGroup = null;
         this.ageGroup = null;
         this.dialGroup = null;
         this.customizerGroup = null;
         this.logo = null;
         this.background = null;
         this.clouds = null;
         this.cloud = null;
         this.tween = null;
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         this.groupPrefix = "scenes/start/startScreen/";
         super.loadFiles(["sounds.xml","startScreen.swf"],false,true,this.loaded);
      }
      
      override public function loaded() : void
      {
         this.screen = this.getAsset("startScreen.swf",true);
         this.groupContainer.addChild(this.screen);
         this.screen.content.background.art.width = this.shellApi.viewportWidth;
         this.screen.content.background.art.height = this.shellApi.viewportHeight * 2;
         this.convertToBitmap(this.screen.content.background.art);
         this.cloudOverlay = this.screen.content.cloudOverlay;
         this.cloudOverlay.width = this.shellApi.viewportWidth;
         this.cloudOverlay.height = this.shellApi.viewportHeight;
         this.cloudOverlay = this.convertToBitmap(this.cloudOverlay).bitmap;
         this.cloudOverlay.visible = false;
         this.screen.content.group.x = this.shellApi.viewportWidth / 2;
         this.screen.content.group.y = this.shellApi.viewportHeight / 2;
         this.screen.content.logo.x = this.shellApi.viewportWidth / 2;
         this.tween = this.getGroupEntityComponent(Tween);
         this.characterGroup = this.getGroupById("characterGroup") as CharacterGroup;
         if(!characterGroup)
         {
            characterGroup = new CharacterGroup();
            characterGroup.setupGroup(this,this.screen.content.background);
         }
         this.addSystem(new RenderSystem());
         this.addSystem(new TweenSystem());
         this.addSystem(new InteractionSystem());
         this.addSystem(new ButtonSystem());
         this.addSystem(new TimelineControlSystem());
         this.addSystem(new TimelineRigSystem());
         this.addSystem(new TimelineClipSystem());
         this.addSystem(new WaveMotionSystem());
         this.addSystem(new ThresholdSystem());
         this.addSystem(new CloudSystem());
         this.addSystem(new NotificationSystem());
         this.addSystem(new EdgeSystem());
         this.setupBackButton();
         this.setupBackground();
         this.setupUpdates();
         this.setupTermsAndPolicies();
         this.createForegroundClouds();
         this.setupCharacters();
         this.setupLogo();
         this.setupDebugButton();
         this.setNewState();
      }
      
      private function setupDebugButton() : void
      {
         var yPosition:int = 0;
         var clip:MovieClip = this.screen.content.debug;
         if(AppConfig.debug)
         {
            yPosition = this.shellApi.viewportHeight - 60;
            clip.x = 60;
            clip.y = yPosition;
            ButtonCreator.createButtonEntity(clip,this,toggleConsole,null,null,null,true,true);
         }
         else
         {
            clip.parent.removeChild(clip);
         }
      }
      
      private function toggleConsole(entity:Entity) : void
      {
         this.shellApi.toggleConsole();
      }
      
      private function setupUpdates() : void
      {
         var clip:MovieClip = null;
         var sprite:Sprite = null;
         var interaction:* = null;
         clip = this.screen.content.updateBar;
         clip.width = this.shellApi.viewportWidth;
         clip.y = this.shellApi.viewportHeight - 60;
         sprite = this.convertToBitmapSprite(clip).sprite;
         var format:TextFormat = new TextFormat();
         format.font = "CreativeBlock BB";
         format.size = 20;
         format.color = 16777215;
         var textField:TextField = new TextField();
         textField.setTextFormat(format);
         textField.defaultTextFormat = format;
         textField.mouseEnabled = false;
         textField.autoSize = "center";
         textField.embedFonts = true;
         textField.antiAliasType = "normal";
         textField.x = 0;
         textField.y = sprite.y + 10 - textField.height * 0.5;
         textField.width = this.shellApi.viewportWidth;
         textField.height = 50;
         sprite.parent.addChild(textField);
         this.notification = new Entity();
         this.addEntity(this.notification);
         var display:Display = new Display();
         display.displayObject = textField;
         display.container = sprite;
         this.notification.add(display);
         this.shellApi.loadFile(this.shellApi.dataPrefix + "scenes/start/startScreen/news.xml",this.newsXMLLoaded);
      }
      
      private function newsXMLLoaded(xml:XML) : void
      {
         var notification:Notification = null;
         var itemsXML:XMLList = null;
         if(xml)
         {
            notification = new Notification();
            itemsXML = xml.children();
            for each(var itemXML:XML in itemsXML)
            {
               trace(itemXML);
               notification.strings.push(itemXML);
            }
            this.notification.add(notification);
         }
      }
      
      private function setupTermsAndPolicies() : void
      {
         var clip:MovieClip = null;
         var sprite:Sprite = null;
         var entity:Entity = null;
         var interaction:Interaction = null;
         clip = this.screen.content.policies;
         clip.x = this.shellApi.viewportWidth * 0.5;
         clip.y = this.shellApi.viewportHeight - 12;
         sprite = this.convertToBitmapSprite(clip.privacyPolicy).sprite;
         entity = EntityUtils.createSpatialEntity(this,sprite);
         interaction = InteractionCreator.addToEntity(entity,["click"]);
         interaction.click.add(this.onPrivacyPolicyClicked);
         ToolTipCreator.addToEntity(entity);
         sprite = this.convertToBitmapSprite(clip.termsOfUse).sprite;
         entity = EntityUtils.createSpatialEntity(this,sprite);
         interaction = InteractionCreator.addToEntity(entity,["click"]);
         interaction.click.add(this.onTermsOfUseClicked);
         ToolTipCreator.addToEntity(entity);
      }
      
      private function onPrivacyPolicyClicked(entity:Entity) : void
      {
         navigateToURL(new URLRequest("http://www.fen.com/resources/privacy-policy-mobile.html"),"_blank");
      }
      
      private function onTermsOfUseClicked(entity:Entity) : void
      {
         navigateToURL(new URLRequest("http://fen.com/resources/terms-of-use-mobile.html"),"_blank");
      }
      
      private function setupCharacters() : void
      {
         var lookData:LookData = null;
         var entity:Entity = null;
         var n:int = 0;
         if(PerformanceUtils.qualityLevel >= 60)
         {
            TOTAL_CHARACTERS = 8;
         }
         else if(PerformanceUtils.qualityLevel >= 50)
         {
            TOTAL_CHARACTERS = 6;
         }
         else
         {
            TOTAL_CHARACTERS = 4;
         }
         this.numCharacters = TOTAL_CHARACTERS;
         for(n = 0; n < TOTAL_CHARACTERS; )
         {
            lookData = this.partDefaults.randomLookData();
            entity = characterGroup.createDummy("dummy" + n,lookData,"right","",this.screen.content.background,this,characterLoaded);
            entity.get(Display).alpha = 0;
            n++;
         }
      }
      
      private function characterLoaded(character:Entity) : void
      {
         var npcNode:* = null;
         var depths:Array = null;
         var nextDisplay:Display = null;
         var depthObject:Object = null;
         var nextCharacter:Entity = null;
         var n:int = 0;
         var m:int = 0;
         var shadow:Shape = new Shape();
         shadow.graphics.beginFill(0,0.15);
         shadow.graphics.drawEllipse(-90,-15,180,30);
         shadow.graphics.endFill();
         shadow.y = Edge(character.get(Edge)).unscaled.bottom;
         var display:Display = character.get(Display);
         display.alpha = 1;
         display.displayObject.addChildAt(shadow,0);
         var spatial:Spatial = character.get(Spatial);
         spatial.x = -Utils.randNumInRange(150,450);
         display.displayObject.x = spatial.x;
         var y:Number = this.shellApi.viewportHeight * 0.75;
         spatial.y = Utils.randNumInRange(y - 25,y + 25);
         display.displayObject.y = spatial.y;
         CharUtils.setAnim(character,Run);
         var collider:PlatformCollider = new PlatformCollider();
         collider.isHit = true;
         character.add(collider);
         var sleep:Sleep = character.get(Sleep);
         sleep.sleeping = false;
         sleep.ignoreOffscreenSleep = true;
         var motion:Motion = new Motion();
         motion.velocity.x = 0;
         character.add(motion);
         var threshold:Threshold = new Threshold("x",">=");
         threshold.threshold = this.shellApi.viewportWidth + 50;
         threshold.entered.add(Command.create(this.removeEntity,character));
         character.add(threshold);
         this.numCharacters--;
         if(this.numCharacters < 1)
         {
            depths = [];
            for(n = 0; n < TOTAL_CHARACTERS; )
            {
               nextCharacter = super.getEntityById("dummy" + n);
               depths.push({
                  "id":nextCharacter.get(Id).id,
                  "y":nextCharacter.get(Spatial).y
               });
               n++;
            }
            depths.sortOn("y",16);
            depths.reverse();
            for(m = 0; m < depths.length; )
            {
               depthObject = depths[m];
               nextCharacter = super.getEntityById(depthObject.id);
               nextDisplay = nextCharacter.get(Display);
               nextDisplay.container.setChildIndex(nextDisplay.displayObject,nextDisplay.container.numChildren - (m + 1));
               m++;
            }
            super.groupReady();
            SceneUtil.addTimedEvent(this,new TimedEvent(1,1,startCharacterMotion));
         }
      }
      
      private function setupLogo() : void
      {
         var i:int = 0;
         var letter:String = null;
         var entity:Entity = null;
         var wave:WaveMotion = null;
         var data:WaveMotionData = null;
         this.addSystem(new OutlineSystem());
         var container:DisplayObjectContainer = this.screen.content.logo;
         this.logo = EntityUtils.createSpatialEntity(this,container);
         this.logo.add(new Id("logo"));
         for(i = 1; i <= 11; )
         {
            letter = "l" + i;
            entity = EntityUtils.createSpatialEntity(this,container[letter]);
            EntityUtils.addParentChild(entity,this.logo);
            entity.add(new SpatialAddition());
            if(i != 11)
            {
               entity.add(new Outline(new <DisplayObject>[container[letter + "Extrusion"],container[letter + "Outline"]]));
            }
            wave = new WaveMotion();
            entity.add(wave);
            data = new WaveMotionData("x",2.5,0.05,"cos",i * 0.6);
            wave.data.push(data);
            data = new WaveMotionData("y",5,0.05,"sin",i * 0.6);
            wave.data.push(data);
            i++;
         }
      }
      
      private function setupBackButton() : void
      {
         this.backButton = ButtonCreator.createButtonEntity(this.screen.content.backButton,this,onBackClick,null,null,null,false,true,4);
         this.addWaveMotion(this.backButton,0);
         var interaction:Interaction = this.backButton.get(Interaction);
         interaction.over.add(onBackOver);
         this.backButton.get(Display).visible = false;
      }
      
      private function addWaveMotion(entity:Entity, i:int) : void
      {
         entity.add(new SpatialAddition());
         var wave:WaveMotion = new WaveMotion();
         entity.add(wave);
         wave.data.push(new WaveMotionData("y",5,0.05,"sin",i * 0.6));
      }
      
      private function setupBackground() : void
      {
         var container:DisplayObjectContainer = this.screen.content.background;
         this.background = EntityUtils.createSpatialEntity(this,container);
         this.setupSkyClouds(container["skyClouds"]);
         this.setupMovingClouds(container["movingClouds"]);
      }
      
      private function setupSkyClouds(parent:DisplayObjectContainer) : void
      {
         var i:int = 0;
         var sprite:Sprite = null;
         var back:Sprite = null;
         var front:Sprite = null;
         var entity:Entity = null;
         var spatial:Spatial = null;
         var cloud:Cloud = null;
         var backColors:Array = [9163003,11262706,13954807];
         var frontColors:Array = [9490163,11261674,13297909];
         for(i = 0; i < 3; )
         {
            sprite = new Sprite();
            sprite.mouseChildren = false;
            sprite.mouseEnabled = false;
            back = new Sprite();
            back.mouseChildren = false;
            back.mouseEnabled = false;
            sprite.addChild(back);
            front = new Sprite();
            front.mouseChildren = false;
            front.mouseEnabled = false;
            sprite.addChild(front);
            entity = EntityUtils.createSpatialEntity(this,sprite,parent);
            spatial = entity.get(Spatial);
            spatial.y = 420 + i * 50;
            cloud = new Cloud(front,back,0);
            cloud.cloudHeight = 50;
            cloud.backColor = backColors[i];
            cloud.frontColor = frontColors[i];
            entity.add(cloud);
            i++;
         }
      }
      
      private function setupMovingClouds(parent:DisplayObjectContainer) : void
      {
         var i:int = 0;
         var name:String = null;
         var wrapper:BitmapWrapper = null;
         var cloud:Entity = null;
         var motion:Motion = null;
         var spatial:Spatial = null;
         var threshold:Threshold = null;
         for(i = 1; i <= 4; )
         {
            name = "cloud" + i;
            wrapper = this.convertToBitmapSprite(parent[name]);
            cloud = EntityUtils.createMovingEntity(this,wrapper.sprite);
            cloud.add(new Id(name));
            cloud.get(Display).alpha = 0.35;
            motion = cloud.get(Motion);
            motion.velocity.x = Utils.randNumInRange(-30,-10);
            spatial = cloud.get(Spatial);
            spatial.x = Utils.randNumInRange(0,this.shellApi.viewportWidth);
            spatial.y = Utils.randNumInRange(50,200);
            spatial.scale = Utils.randNumInRange(0.3,0.7);
            threshold = new Threshold("x","<=");
            threshold.threshold = -200;
            threshold.entered.add(Command.create(resetCloud,cloud));
            cloud.add(threshold);
            i++;
         }
      }
      
      private function resetCloud(cloud:Entity) : void
      {
         var motion:Motion = cloud.get(Motion);
         motion.velocity.x = Utils.randNumInRange(-30,-10);
         var spatial:Spatial = cloud.get(Spatial);
         spatial.x = this.shellApi.viewportWidth + 300;
         spatial.y = Utils.randNumInRange(50,280);
         spatial.scale = Utils.randNumInRange(0.3,0.7);
      }
      
      private function createForegroundClouds() : void
      {
         var container:Sprite = new Sprite();
         container.mouseChildren = false;
         container.mouseEnabled = false;
         var back:Sprite = new Sprite();
         container.addChild(back);
         var front:Sprite = new Sprite();
         container.addChild(front);
         this.clouds = EntityUtils.createSpatialEntity(this,container,this.screen.content);
         var spatial:Spatial = this.clouds.get(Spatial);
         spatial.y = -710;
         this.cloud = new Cloud(front,back,50);
         this.clouds.add(this.cloud);
      }
      
      private function onBackOver(entity:Entity) : void
      {
         if(this.backButton.get(Display).visible)
         {
            AudioUtils.play(this,"effects/ui_roll_over.mp3",1,false,"effects");
         }
      }
      
      private function onBackClick(entity:Entity) : void
      {
         if(this.backButton.get(Interaction).lock)
         {
            return;
         }
         this.lockBackButton(null,true);
         if(this.backButton.get(Display).visible)
         {
            AudioUtils.play(this,"effects/ui_button_click.mp3",1,false,"effects");
         }
         switch(this.state - 1)
         {
            case 0:
               break;
            case 2:
               this.deleteProfileOnBack = false;
               this.profileGroup.close(null);
               this.profileGroup.removed.addOnce(this.setupUserState);
               break;
            case 3:
               this.deleteProfileOnBack = true;
               this.genderGroup.close();
               this.genderGroup.removed.addOnce(this.setupUserState);
               break;
            case 4:
               this.ageGroup.close();
               this.ageGroup.removed.addOnce(this.setupGenderState);
               break;
            case 5:
               this.dialGroup.close();
               this.dialGroup.removed.addOnce(this.setupAgeState);
               break;
            case 6:
               this.customizerGroup.close();
               this.customizerGroup.removed.addOnce(this.setupAgeState);
         }
      }
      
      private function setNewState(group:Group = null) : void
      {
         switch(this.state)
         {
            case 0:
               this.setupUserState();
               break;
            case 1:
               this.userGroup = null;
               this.checkUser();
               break;
            case 2:
               break;
            case 3:
               this.profileGroup = null;
               this.checkProfile();
               break;
            case 4:
               this.genderGroup = null;
               this.setupAgeState();
               break;
            case 5:
               this.ageGroup = null;
               this.checkAge();
               break;
            case 6:
               this.dialGroup = null;
               this.setupCustomizerState();
               break;
            case 7:
               this.customizerGroup = null;
         }
      }
      
      private function setupUserState(group:Group = null) : void
      {
         if(this.usetState == "new" && this.deleteProfileOnBack)
         {
            this.shellApi.profileManager.remove(this.shellApi.profileManager.active);
         }
         this.state = 1;
         this.userGroup = this.addChildGroup(new UserGroup(this.screen.content.group)) as UserGroup;
         this.userGroup.ready.addOnce(this.lockBackButton);
         this.userGroup.clicked.addOnce(getUser);
         if(this.inSky)
         {
            this.userGroup.ready.addOnce(this.burst);
         }
         this.backButton.get(Display).visible = false;
      }
      
      private function setupGenderState(group:Group = null) : void
      {
         if(!this.inSky)
         {
            this.inSky = true;
            this.moveLogo(true);
         }
         else
         {
            removeCharacters();
            this.state = 4;
            this.genderGroup = this.addChildGroup(new GenderGroup(this.screen.content.group)) as GenderGroup;
            this.genderGroup.ready.addOnce(this.lockBackButton);
            this.genderGroup.ready.addOnce(this.burst);
            this.genderGroup.clicked.addOnce(getGender);
         }
      }
      
      private function startCharacterMotion() : void
      {
         var nextCharacter:Entity = null;
         var n:int = 0;
         for(n = 0; n < TOTAL_CHARACTERS; )
         {
            nextCharacter = super.getEntityById("dummy" + n);
            nextCharacter.get(Motion).velocity.x = Utils.randNumInRange(150,400);
            n++;
         }
      }
      
      private function removeCharacters() : void
      {
         var nextCharacter:Entity = null;
         var n:int = 0;
         for(n = 0; n < TOTAL_CHARACTERS; )
         {
            nextCharacter = super.getEntityById("dummy" + n);
            super.removeEntity(nextCharacter);
            n++;
         }
      }
      
      private function setupProfileState(group:Group = null) : void
      {
         this.state = 3;
         this.profileGroup = this.addChildGroup(new ProfileGroup(this.screen.content.group,this.overwriteProfile)) as ProfileGroup;
         this.profileGroup.ready.addOnce(this.lockBackButton);
         if(this.inSky)
         {
            this.profileGroup.ready.addOnce(this.burst);
         }
         this.profileGroup.clicked.addOnce(this.getProfile);
      }
      
      private function setupAgeState(group:Group = null) : void
      {
         this.state = 5;
         this.ageGroup = this.addChildGroup(new AgeGroup(this.screen.content.group)) as AgeGroup;
         this.ageGroup.ready.addOnce(this.lockBackButton);
         this.ageGroup.ready.addOnce(this.burst);
         this.ageGroup.clicked.addOnce(this.getAge);
      }
      
      private function setupAgeDialState(group:Group = null) : void
      {
         this.state = 6;
         this.dialGroup = this.addChildGroup(new DialGroup(this.screen.content.group)) as DialGroup;
         this.dialGroup.ready.addOnce(this.lockBackButton);
         this.dialGroup.ready.addOnce(this.burst);
         this.dialGroup.clicked.addOnce(getDialAge);
      }
      
      private function setupCustomizerState(group:Group = null) : void
      {
         this.state = 7;
         this.customizerGroup = this.addChildGroup(new CustomizerGroup(this.screen.content.group,this.shellApi.profileManager.active.gender)) as CustomizerGroup;
         this.customizerGroup.ready.addOnce(this.lockBackButton);
         this.customizerGroup.ready.addOnce(this.burst);
         this.customizerGroup.clicked.addOnce(getLookAndName);
      }
      
      private function checkUser() : void
      {
         var login:String = null;
         var profileData:ProfileData = null;
         this.backButton.get(Display).visible = true;
         var numProfiles:int = this.getNumProfiles();
         if(this.usetState == "new")
         {
            if(numProfiles >= 6)
            {
               this.overwriteProfile = true;
               this.setupProfileState(null);
            }
            else
            {
               this.overwriteProfile = false;
               login = this.getNextDefaultProfileLoginName();
               profileData = new ProfileData(login);
               this.shellApi.profileManager.add(profileData,true);
               this.setupGenderState();
            }
         }
         else if(this.usetState == "none")
         {
            shellApi.profileManager.create("default1",true);
            shellApi.loadScene(PhotoBoothScene);
         }
         else
         {
            this.overwriteProfile = false;
            this.setupProfileState(null);
         }
      }
      
      private function getNextDefaultProfileLoginName() : String
      {
         var index:uint = 0;
         var login:String = "default" + index;
         while(this.shellApi.profileManager.getProfile(login))
         {
            login = "default" + ++index;
         }
         return login;
      }
      
      private function checkProfile() : void
      {
         if(this.usetState == "new")
         {
            this.setupGenderState();
         }
         else
         {
            this.shellApi.island = null;
            this.shellApi.itemManager.reset(null,false);
            this.shellApi.gameEventManager.reset(null,false);
            this.shellApi.loadScene(PhotoBoothScene);
         }
      }
      
      private function checkAge() : void
      {
         if(this.shellApi.profileManager.active.age == -1)
         {
            this.setupAgeDialState();
         }
         else
         {
            this.setupCustomizerState();
         }
      }
      
      private function lockBackButton(group:Group = null, lock:Boolean = false) : void
      {
         this.backButton.get(Interaction).lock = lock;
      }
      
      public function burst(group:Group = null) : void
      {
         this.cloud.burst = true;
         var sound:String = "cloud_poof_0" + Utils.randInRange(1,4) + ".mp3";
         AudioUtils.play(this,"effects/" + sound,1,false,"effects");
      }
      
      private function getUser(user:String) : void
      {
         this.usetState = user;
         switch(usetState)
         {
            case "new":
               this.shellApi.track("NewUserClicked");
               break;
            case "returning":
               this.shellApi.track("ReturnUserClicked");
               break;
            default:
               this.shellApi.track("playWithOutLoggingIn");
         }
         this.userGroup.removed.addOnce(this.setNewState);
         this.lockBackButton(null,true);
      }
      
      private function getProfile(profileData:ProfileData) : void
      {
         var login:String = null;
         if(this.overwriteProfile)
         {
            this.shellApi.profileManager.remove(profileData);
            login = this.getNextDefaultProfileLoginName();
            profileData = new ProfileData(login);
            this.shellApi.profileManager.add(profileData,true);
         }
         else
         {
            this.shellApi.profileManager.activeLogin = profileData.login;
         }
         this.profileGroup.removed.addOnce(this.setNewState);
         this.lockBackButton(null,true);
      }
      
      private function getGender(gender:String) : void
      {
         this.shellApi.profileManager.active.gender = gender;
         this.genderGroup.removed.addOnce(this.setNewState);
         this.lockBackButton(null,true);
      }
      
      private function getAge(age:int) : void
      {
         this.shellApi.profileManager.active.age = age;
         this.setDialogSpeed();
         this.ageGroup.removed.addOnce(this.setNewState);
         this.lockBackButton(null,true);
      }
      
      private function getDialAge(age:int) : void
      {
         this.shellApi.profileManager.active.age = age;
         this.setDialogSpeed();
         this.dialGroup.removed.addOnce(this.setNewState);
         this.lockBackButton(null,true);
      }
      
      private function setDialogSpeed() : void
      {
         var age:int = this.shellApi.profileManager.active.age;
         if(age <= 9)
         {
            this.shellApi.profileManager.active.dialogSpeed = 3;
         }
         else if(age >= 10 && age <= 12)
         {
            this.shellApi.profileManager.active.dialogSpeed = Utils.fromDecimal(0.5,0.5,3);
         }
         else
         {
            this.shellApi.profileManager.active.dialogSpeed = Utils.fromDecimal(0.25,0.5,3);
         }
      }
      
      private function getLookAndName(lookData:LookData, firstName:String, lastName:String) : void
      {
         var converter:LookConverter = new LookConverter();
         this.shellApi.profileManager.active.look = converter.playerLookFromLookData(lookData);
         this.shellApi.profileManager.active.avatarFirstName = firstName;
         this.shellApi.profileManager.active.avatarLastName = lastName;
         profileComplete();
         this.moveClouds(false);
         this.lockBackButton(null,true);
      }
      
      private function getNumProfiles() : int
      {
         var numProfiles:int = 0;
         for each(var profileData:ProfileData in this.shellApi.profileManager.profiles)
         {
            if(profileData.profileComplete)
            {
               numProfiles++;
            }
         }
         return numProfiles;
      }
      
      private function moveLogo(down:Boolean = true) : void
      {
         var spatial:Spatial = this.logo.get(Spatial);
         var duration:Number = 2;
         var object:Object = {"ease":Quad.easeInOut};
         if(down)
         {
            duration = 1.5;
            object.y = 400;
            object.onComplete = this.moveLogo;
            object.onCompleteParams = [false];
            this.moveClouds(true);
         }
         else
         {
            spatial.scale = 2;
            duration = 1.5;
            object.y = 80;
            object.onComplete = this.setupGenderState;
         }
         this.tween.to(spatial,duration,object);
      }
      
      private function moveClouds(down:Boolean = true) : void
      {
         var object:Object = {"ease":Quad.easeInOut};
         if(down)
         {
            object.y = this.shellApi.viewportHeight - 27;
            if(this.tween)
            {
               this.tween.to(this.background.get(Spatial),3.2,{
                  "y":this.shellApi.viewportHeight,
                  "ease":Quad.easeInOut
               });
            }
         }
         else
         {
            object.y = -740;
            SceneUtil.addTimedEvent(this,new TimedEvent(1.4,1,closeTransition));
         }
         if(this.tween && this.clouds)
         {
            this.tween.to(this.clouds.get(Spatial),3,object);
         }
      }
      
      private function closeTransition() : void
      {
         if(this.cloudOverlay != null)
         {
            this.cloudOverlay.visible = true;
         }
         super.shellApi.sceneManager.fadeOutScene(false);
         SceneUtil.lockInput(this,true,true);
         super.shellApi.island = null;
         super.shellApi.itemManager.reset(null,false);
         super.shellApi.gameEventManager.reset(null,false);
         super.shellApi.loadScene(PhotoBoothScene);
         super.shellApi.track("NewUserSetupCompleted");
      }
      
      private function profileComplete() : void
      {
         trace(this,":: profileComplete");
         this.shellApi.profileManager.active.profileComplete = true;
         super.shellApi.saveGame();
      }
   }
}

